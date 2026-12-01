<?php

namespace App\Console\Commands;

use App\Models\Project;
use Illuminate\Console\Command;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Str;
use RuntimeException;

class ImportPortfolio extends Command
{
    protected $signature = 'portfolio:import {--source= : Path HTML detail proyek}';

    protected $description = 'Impor portofolio dari HTML asli tanpa menimpa proyek yang sudah ada';

    public function handle(): int
    {
        $path = $this->option('source') ?: public_path('original-design/project-standalone.html');

        try {
            $projects = $this->readProjects($path);
        } catch (RuntimeException $exception) {
            $this->error($exception->getMessage());

            return self::FAILURE;
        }

        $created = DB::transaction(function () use ($projects) {
            $created = 0;

            // API menampilkan ID terbaru terlebih dahulu; pertahankan urutan HTML.
            foreach (array_reverse($projects) as $data) {
                $name = $data['name'].' '.$data['num'];
                $description = $name.' di '.$data['loc'].' adalah '.Str::lcfirst(rtrim($data['desc'], '.'))
                    .'. Dibangun oleh tim Amanah Jaya Land dari perencanaan desain hingga serah terima kunci, dengan struktur yang kokoh, tata ruang yang efisien, dan pencahayaan alami di setiap ruangan.';

                $specifications = [
                    'Tipe rumah' => $data['type'],
                    'Luas tanah' => $data['lt'],
                    'Luas bangunan' => $data['lb'],
                    'Kamar tidur' => $data['kt'],
                    'Kamar mandi' => $data['km'],
                    'Selesai dibangun' => $data['yr'],
                ];

                foreach ($specifications as $label => $value) {
                    $description .= "\n".$label.': '.$value;
                }

                $project = Project::firstOrCreate(['slug' => Str::slug($name)], [
                    'name' => $name,
                    'summary' => $data['desc'],
                    'description' => $description,
                    'location' => $data['loc'],
                    // Foto sumber tidak terkemas; frontend sudah menyediakan placeholder.
                    'cover_image' => null,
                    'is_published' => true,
                ]);

                $created += (int) $project->wasRecentlyCreated;
            }

            return $created;
        });

        $this->info($created.' proyek diimpor; '.(count($projects) - $created).' proyek sudah ada (dilewati).');

        return self::SUCCESS;
    }

    private function readProjects(string $path): array
    {
        if (! is_file($path) || ! is_readable($path)) {
            throw new RuntimeException('HTML sumber tidak dapat dibaca: '.$path);
        }

        $html = file_get_contents($path);
        if (! preg_match('/\bvar\s+PROJECTS\s*=\s*\[(.*?)\];/s', $html, $array)) {
            throw new RuntimeException('Daftar PROJECTS tidak ditemukan dalam HTML sumber.');
        }

        // Baca literal data saja, tanpa menjalankan JavaScript dari HTML.
        $string = "'((?:\\\\.|[^'\\\\])*)'";
        $field = '~\G\s*([a-zA-Z_]\w*)\s*:\s*'.$string.'\s*(?:,\s*|$)~s';
        $row = '~\G\s*\{((?:'.$string.'|[^\'}])*)\}\s*(?:,\s*|$)~s';
        $required = ['name', 'num', 'loc', 'desc', 'type', 'lt', 'lb', 'kt', 'km', 'yr'];
        $projects = [];
        $slugs = [];
        $offset = 0;
        $source = trim($array[1]);

        while ($offset < strlen($source) && preg_match($row, $source, $match, 0, $offset)) {
            $offset += strlen($match[0]);
            $fields = trim($match[1]);
            $fieldOffset = 0;
            $data = [];

            while ($fieldOffset < strlen($fields) && preg_match($field, $fields, $value, 0, $fieldOffset)) {
                if (preg_match('~\\\\(?![\\\\\'"nrt])~', $value[2])) {
                    throw new RuntimeException('Escape string pada HTML sumber belum didukung.');
                }
                $data[$value[1]] = stripcslashes($value[2]);
                $fieldOffset += strlen($value[0]);
            }

            if ($fieldOffset !== strlen($fields) || array_diff($required, array_keys($data))) {
                throw new RuntimeException('Data proyek dalam HTML tidak lengkap atau formatnya tidak didukung.');
            }

            $slug = Str::slug($data['name'].' '.$data['num']);
            if (in_array('', array_intersect_key($data, array_flip($required)), true) || isset($slugs[$slug])) {
                throw new RuntimeException('Data proyek kosong atau duplikat dalam HTML sumber.');
            }

            $slugs[$slug] = true;
            $projects[] = $data;
        }

        if (! $projects || $offset !== strlen($source)) {
            throw new RuntimeException('Format daftar PROJECTS tidak didukung atau daftar kosong.');
        }

        return $projects;
    }
}
