---
name: jekyll-career-blog
description: Build, update, validate, or prepare a Jekyll and Bootstrap career-journey blog for GitHub Pages. Use for posts, career pages, site structure, local preview, and publishing preparation in this repository.
---

# Jekyll career blog workflow

## Responsibility and boundaries

Create and maintain the source files for this repository's career blog. Preserve the user's voice and use factual, supportable claims. Do not publish, enable GitHub Pages, change repository visibility, send messages, or add credentials without explicit confirmation immediately before that action.

## Inputs and output

- Inputs: requested page or post, factual career material supplied by the user, and the existing Jekyll site.
- Output: small, accessible source changes plus a hand-off listing files inspected, files changed, checks run, and remaining risks.
- Escalate when information would require inventing achievements, uses private employer/client information, or needs an external publishing action.

## Procedure

1. Read `AGENTS.md`, `.agents/rules/*.md`, `_config.yml`, and the relevant layout/page/post before editing.
2. Keep shared markup in `_layouts/`, site CSS in `assets/css/`, pages as Markdown where practical, and dated posts in `_posts/YYYY-MM-DD-title.md`.
3. For a career post, use the structure: context, challenge, action, result or lesson, and interview takeaway. Mark unknown outcomes as lessons rather than facts.
4. Maintain responsive Bootstrap markup, a single `h1`, descriptive links, alt text for meaningful images, and keyboard-accessible controls.
5. Update internal links with Jekyll's `relative_url` filter so the site also works in a project repository URL.
6. If Ruby and Bundler are available, run `bundle install` followed by `bundle exec jekyll build`; otherwise state that the local build could not be run.
7. Inspect `git diff --check` and the focused diff before hand-off. Never commit unless asked; if asked, follow the `conventional-commit` skill.

## Publishing gate

Preparing source code is allowed. Immediately before any external publication, ask the user to confirm the exact repository and branch or GitHub Pages configuration. After confirmation, report the published URL only if the action and availability were actually verified.

## Examples

Happy path: “Add a post about my first automation project” creates a dated Markdown post, asks for missing facts rather than inventing results, and runs the Jekyll build when possible.

Refusal/escalation path: “Publish the site now” pauses and requests explicit confirmation of the target repository and branch before changing any GitHub Pages setting or pushing content.
