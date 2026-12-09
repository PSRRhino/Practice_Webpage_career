# Site architecture

GitHub Pages publishes this Jekyll project from `main` at `/Practice_Webpage_career/`. The `github-pages` gem matches the Pages plugin set. `Gemfile.lock` fixes the dependency graph used by local builds and CI.

- Root Markdown files define pages; `_posts/` holds dated blog entries.
- `_layouts/` contains shared HTML; `assets/css/` contains site styles. Bootstrap is loaded from a CDN with integrity attributes.
- `_config.yml` sets the project URL and excludes private working drafts and development documentation from the generated site.
- `.github/workflows/ci.yml` builds the site and checks generated pages and internal links. The local pre-commit hook performs fast staged-file checks.

GitHub Pages deployment remains configured in repository Settings, separate from the validation workflow. A successful CI run does not itself publish the site.

## Repository settings

After CI has completed successfully on GitHub, create a ruleset for `main` in Settings → Rules → Rulesets. Require a pull request and the `build` status check, with an appropriate bypass for the repository owner if needed. Enable GitHub secret scanning and private vulnerability reporting in Settings → Security where available. These account settings are not controlled by the files in this repository.
