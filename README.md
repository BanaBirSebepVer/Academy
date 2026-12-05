# Academy — Multilingual Academic Website Starter

Fork this repository (`BanaBirSebepVer/Academy`) to launch your personal multilingual academic CV, course syllabus portal, and publication archive powered by the [`academy-theme`](https://github.com/BanaBirSebepVer/academy-core) Jekyll 4.3+ gem.

<video width="320" height="240" controls>
  <source src="https://banabirsebepver.github.io/Academy/assets/videos/screen-record.mp4" type="video/mp4">
</video>

---

## Quick Start for Academicians

1. **Fork** [`BanaBirSebepVer/Academy`](https://github.com/BanaBirSebepVer/Academy).
2. In your GitHub repository, open **Settings → Pages → Build and deployment → Source** and select **GitHub Actions** *(or select **Deploy from a branch → `gh-pages`** — both work automatically)*.
3. Edit **`_data/person.yml`** with your name, prefix, titles, institution, social/ORCID accounts, and localized biographies. *(Even `url` and `baseurl` in `_config.yml` are auto-detected for `github.io` forks!)*
4. Add or update your courses (`_lessons/`), publications (`_publications/`), projects (`_project/`), posts (`_posts/`), and CV items (`_educations/`, `_academic_positions/`, `_conferences/`).

---

## Local Development

```bash
bundle install
./serve.sh          # Start live-reload server at http://localhost:4000
./serve.sh --build  # Build static site into ./_site using _config-local.yml
```

- **Local Theme Development:** When `../academy-core` exists alongside this folder, `Gemfile` and `./serve.sh` automatically link directly to your local `academy-core` theme source (`path: "../academy-core"`). In GitHub Actions or standalone forks, Bundler automatically pulls `academy-theme` from `https://github.com/BanaBirSebepVer/academy-core.git`.
- **Local URL Overrides:** `_config-local.yml` overrides `url` to `http://localhost:4000` and disables analytics pings during local preview.
- **CLI Utilities:**
  - `bundle exec academy-sync` — Synchronize ORCID publications (or clean up if `orcid: ""`).
  - `bundle exec academy-verify --skip-network` — Validate Markdown front-matter & course modules.
