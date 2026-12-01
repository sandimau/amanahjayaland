<?php

namespace Tests\Feature;

use App\Models\Project;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Tests\TestCase;

class ImportPortfolioTest extends TestCase
{
    use RefreshDatabase;

    public function test_html_portfolio_is_imported_and_available_through_the_api(): void
    {
        $this->artisan('portfolio:import')->assertSuccessful();

        $this->assertDatabaseCount('projects', 8);
        $this->assertDatabaseHas('projects', [
            'name' => 'Amanah Residence 1',
            'slug' => 'amanah-residence-1',
            'summary' => 'Hunian modern elegan untuk keluarga muda.',
            'location' => 'Bandung',
            'cover_image' => null,
            'is_published' => true,
        ]);
        $this->getJson('/api/projects')->assertOk()->assertJsonPath('total', 8)
            ->assertJsonPath('data.0.name', 'Amanah Residence 1');
        $detail = $this->getJson('/api/projects/amanah-residence-8')->assertOk()
            ->assertJsonPath('location', 'Garut');
        $this->assertStringContainsString('Luas tanah: 110 m²', $detail->json('description'));
        $this->assertStringContainsString('Selesai dibangun: 2026', $detail->json('description'));
    }

    public function test_repeated_import_preserves_existing_projects_and_admin_edits(): void
    {
        Project::create(['name' => 'Proyek milik pengguna', 'slug' => 'proyek-pengguna']);
        $this->artisan('portfolio:import')->assertSuccessful();
        $project = Project::where('slug', 'amanah-residence-1')->firstOrFail();
        $project->update(['summary' => 'Sudah diedit admin', 'is_published' => false]);

        $this->artisan('portfolio:import')->assertSuccessful();

        $this->assertDatabaseCount('projects', 9);
        $this->assertDatabaseHas('projects', ['slug' => 'proyek-pengguna']);
        $this->assertSame('Sudah diedit admin', $project->fresh()->summary);
        $this->assertFalse($project->fresh()->is_published);
    }

    public function test_invalid_source_does_not_partially_import_projects(): void
    {
        $path = tempnam(sys_get_temp_dir(), 'portfolio-');
        try {
            $html = file_get_contents(public_path('original-design/project-standalone.html'));
            file_put_contents($path, str_replace("yr: '2026'", "invalid: '2026'", $html));

            $this->artisan('portfolio:import', ['--source' => $path])->assertFailed();
            $this->assertDatabaseCount('projects', 0);
        } finally {
            unlink($path);
        }
    }
}
