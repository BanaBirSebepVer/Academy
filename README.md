# Academy — Academic Website Starter

**Academy** lets any scholar, lecturer, or researcher launch a free, multilingual academic website on GitHub Pages.

You only manage your own profile and content here. All layouts, styling, SEO, WebP image optimization, and citation tools come automatically from the [`academy-theme`](https://github.com/BanaBirSebepVer/academy-core) Jekyll 4.3+ gem.

![Screen Record](./screen-record.gif)

---

## Quick Start (5 Minutes)

1. **Fork this repository** ([`BanaBirSebepVer/Academy`](https://github.com/BanaBirSebepVer/Academy)).
2. **Turn on GitHub Pages:**
   - Open **Settings → Pages → Build and deployment → Source** and choose **GitHub Actions** *(or **Deploy from a branch → `gh-pages`**)*.
3. **Edit your profile** in `_data/person.yml`:
   - Set your name, academic title, university, bio, photo (`avatar`), and social/ORCID links.
4. **Check your site settings** in `_config.yml`:
   - Set your `url`, `baseurl`, `languages`, and optional 4-color `colors` (`primary`, `secondary`, `tertiary`, `quaternary`).
5. **Add your content** in the content folders:
   - Courses in `_lessons/`
   - Publications in `_publications/` (or add your ORCID ID in `_data/person.yml` to sync automatically)
   - Projects in `_project/`
   - Articles in `_posts/`
   - CV entries in `_educations/`, `_academic_positions/`, and `_conferences/`

> **Tip:** Even if you do not change `url` or `baseurl` in `_config.yml`, the GitHub Actions workflow detects your `github.io` address automatically.

---

## Local Preview on Your Computer

```bash
bundle install
./serve.sh          # Preview locally at http://localhost:4000
./serve.sh --build  # Build static files into ./_site
```

- `_config-local.yml` sets `url` to `http://localhost:4000` and pauses analytics during local testing.
- If `../academy-core` is next to this folder, `Gemfile` and `./serve.sh` use your local theme files automatically. Otherwise, Bundler fetches `academy-theme` from GitHub.

---

## Useful Commands

```bash
# Sync publications from ORCID (or remove synced files if orcid is empty)
bundle exec academy-sync

# Check Markdown files and course modules for errors
bundle exec academy-verify --skip-network
```

---

## More Guides

For step-by-step guides, system design, support, security, and contribution rules, see [`BanaBirSebepVer/academy-core`](https://github.com/BanaBirSebepVer/academy-core):

- [TUTORIAL.md](https://github.com/BanaBirSebepVer/academy-core/blob/main/TUTORIAL.md) — Step-by-step guide for academicians in English (zero coding needed)
- [TUTORIAL.tr.md](https://github.com/BanaBirSebepVer/academy-core/blob/main/TUTORIAL.tr.md) — Akademisyenler için adım adım Türkçe kurulum ve yönetim rehberi (kodlama gerektirmez)
- [ARCHITECTURE.md](https://github.com/BanaBirSebepVer/academy-core/blob/main/ARCHITECTURE.md) — How `Academy` and `academy-core` work together
- [CONTRIBUTING.md](https://github.com/BanaBirSebepVer/academy-core/blob/main/CONTRIBUTING.md) — How to contribute improvements
- [SUPPORT.md](https://github.com/BanaBirSebepVer/academy-core/blob/main/SUPPORT.md) — Common fixes and where to get help
- [SECURITY.md](https://github.com/BanaBirSebepVer/academy-core/blob/main/SECURITY.md) — How to report security issues privately
- [CODE_OF_CONDUCT.md](https://github.com/BanaBirSebepVer/academy-core/blob/main/.github/CODE_OF_CONDUCT.md) — Community behavior standards
