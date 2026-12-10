# Career portfolio — clean rebuild

A lightweight, accessible Jekyll site for sharing professional experience, projects and learning notes. Designed for GitHub Pages at https://psrrhino.github.io/Practice_Webpage_career/.

## Project aim

Make it easy for a recruiter, colleague or collaborator to understand the intersection of automotive engineering, AI go-to-market, and practical AI-assisted projects without overstating individual responsibilities.

## Pages

- Home: overview, capabilities and selected work
- Profile: current professional focus and ways of working
- Career: selected experience timeline
- Projects: portfolio of personal, publicly shareable projects
- Journal: posts added via `_posts/`

## Running the site

GitHub Pages can build this Jekyll site directly from `main` when configured with "Deploy from a branch", `main`, `/(root)`.

For optional local preview, install Ruby, Bundler, and dependencies:

```bash
bundle install
bundle exec jekyll serve
```

Open http://127.0.0.1:4000/Practice_Webpage_career/ .

Build check (when Ruby is available): `bundle exec jekyll build`.

No JavaScript framework, Node.js or administrator privileges are required for GitHub-hosted publishing.

## AI-assisted workflow

Read `PROJECT_BRIEF.md`, `AGENTS.md`, and `EVALUATION.md` before proposing substantive changes. Custom skills live in the separate private personal `AI-native-toolkit` repository and must be available to the active agent separately; this site does not copy them.

Use only facts approved for public sharing. Keep customer-specific details, credentials, internal metrics and private material out of this public repository.

## Rebuild approach

This branch is a clean replacement proposal, not a production deployment. The existing `main` branch and published website remain unchanged until the rebuild is reviewed and merged.

This README replaces the older starter tutorial and project-specific skills/hooks with a smaller, focused configuration.
