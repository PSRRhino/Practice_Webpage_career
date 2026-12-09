# Career Journey Blog

A simple personal blog for documenting career growth, projects, and interview-ready lessons. It is built with Jekyll and Bootstrap and is intended for GitHub Pages.

Live site: https://psrrhino.github.io/Practice_Webpage_career/

## Work on this repository

Install Ruby 3.1 and Bundler, then run `bundle install` and `bundle exec jekyll serve --baseurl=""` to preview at `http://localhost:4000/`. On Windows, native gems may also require the RubyInstaller MSYS2 toolchain (`ridk install`). Run `bundle exec jekyll build` and `bundle exec ruby tests/site_check.rb` before proposing a change. The same build and link checks run in GitHub Actions for pull requests and pushes to `main`.

Pages live in root Markdown files, posts in `_posts/`, shared markup in `_layouts/`, and styles in `assets/css/`. See [architecture](docs/architecture.md) and [contributing](CONTRIBUTING.md) for the workflow. The guidance for coding agents lives in `AGENTS.md` and `.agents/`.

The tutorial below explains how GitHub Pages works for a new repository. This repository is already connected and published; you do not need to recreate it.

## Publish this site on GitHub Pages

This guide assumes you are new to GitHub. It uses the simplest setup: GitHub builds this Jekyll site from the `main` branch, then hosts it for you.

> GitHub Pages sites are public on the internet. Do not upload passwords, API keys, private CV details, customer information, or anything you would not want an interviewer to see.

### Step 1: Create a GitHub account

1. Go to [github.com](https://github.com) and create an account if you do not already have one.
2. Verify your email address. GitHub Pages publishing may require the person who pushes the code to have a verified email address.

### Step 2: Choose your site address and create a repository

You have two good choices:

- **Project site (recommended):** create a repository called something memorable, such as `career-journey`. Its address will be `https://YOUR-USERNAME.github.io/career-journey/`.
- **Personal homepage:** create a repository named exactly `YOUR-USERNAME.github.io`, replacing `YOUR-USERNAME` with your GitHub username in lowercase. Its address will be `https://YOUR-USERNAME.github.io/`.

To create the repository:

1. Sign in to GitHub.
2. Click the **+** button in the upper-right corner, then choose **New repository**.
3. Enter the repository name from one of the choices above.
4. Choose **Public**. This is the simplest option for a first GitHub Pages site.
5. Do **not** add a README, `.gitignore`, or license here: this project already contains a README.
6. Click **Create repository**.
7. Leave the new GitHub page open. You will need its HTTPS address in Step 5.

### Step 3: Personalize the site before uploading it

In this folder, edit these files in VS Code:

1. Open `_config.yml` and replace `Your Name` in `title:` with your name.
2. Set `url:` and `baseurl:` according to the type of repository you created:

   ```yml
   # For a project site named career-journey
   url: "https://YOUR-USERNAME.github.io"
   baseurl: "/career-journey"
   ```

   ```yml
   # For a personal homepage named YOUR-USERNAME.github.io
   url: "https://YOUR-USERNAME.github.io"
   baseurl: ""
   ```

3. Replace the placeholder text in `about.md`, `career.md`, and `projects.md`.
4. Replace `Your Name` in `_layouts/default.html`; it appears in the navigation and footer.
5. Review the sample post in `_posts/2026-12-08-welcome-to-my-career-journal.md`. Edit it to match your story or delete it once you have written your first post.

### Step 4: Save the project in Git

Open the VS Code terminal (**Terminal → New Terminal**) in this folder. Run these commands one at a time:

```powershell
git status
git add README.md Gemfile _config.yml _layouts _posts assets blog 404.html about.md career.md index.md projects.md .agents/skills
git commit -m "feat(blog): add career journey site"
```

What these mean:

- `git status` shows which files will be saved in Git.
- `git add ...` selects the site files for the next save point (called a commit).
- `git commit ...` creates that save point on your computer.

If Git asks for your name or email, follow the link it shows or set them with the commands below, using your own details:

```powershell
git config --global user.name "Your Name"
git config --global user.email "your-email@example.com"
```

Then run the commit command again. Use the same email address that you verified on GitHub if possible.

### Step 5: Connect this folder to your GitHub repository

On the GitHub repository page created in Step 2, copy the HTTPS address. It looks like `https://github.com/YOUR-USERNAME/REPOSITORY-NAME.git`.

In the VS Code terminal, replace the example address with yours and run:

```powershell
git branch -M main
git remote add origin https://github.com/YOUR-USERNAME/REPOSITORY-NAME.git
git push -u origin main
```

GitHub will ask you to sign in or authorize Git Credential Manager. Complete that sign-in in the browser window it opens. After a successful push, refresh the repository page in GitHub: you should see your site files there.

### Step 6: Turn on GitHub Pages

1. In your GitHub repository, click **Settings**. If it is hidden, open the repository tab dropdown first.
2. In the left sidebar, click **Pages** under **Code, planning, and automation**.
3. Under **Build and deployment**, set **Source** to **Deploy from a branch**.
4. In the branch menu, choose `main`.
5. In the folder menu, choose `/(root)`.
6. Click **Save**.

GitHub now builds the Jekyll site and deploys it automatically whenever you push a change to `main`.

### Step 7: Check that the site is live

1. Stay on **Settings → Pages**.
2. Wait for the deployment to finish, then click **Visit site**.
3. Check the home page and each navigation link on desktop and a phone-sized browser window.

The first deployment can take up to 10 minutes. If it fails, open the repository’s **Actions** tab, open the failed Pages workflow, and read the first error message.

### Step 8: Publish future changes

For each change, edit the files, then run:

```powershell
git status
git add PATH-TO-THE-FILES-YOU-CHANGED
git commit -m "docs(blog): describe your change"
git push
```

For example, a new blog post belongs in `_posts/` and must start with a date, such as `2026-12-15-my-first-project.md`.

## Site structure

- `index.md` — homepage and recent posts
- `_posts/` — dated blog posts
- `about.md`, `career.md`, `projects.md` — core career pages
- `_layouts/default.html` — shared accessible Bootstrap layout
- `assets/css/site.css` — small site-specific styling

## Run locally

Install Ruby and Bundler, then run:

```powershell
bundle install
bundle exec jekyll serve
```

Open the address printed by Jekyll, normally `http://localhost:4000`.

See `.agents/skills/jekyll-career-blog/SKILL.md` for the agent workflow and its required publishing-confirmation gate.
