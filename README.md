# Academy Starter

Starter template powered by the [`academy-theme`](https://github.com/BanaBirSebepVer/Academy) Jekyll 4.3+ gem.

## Local Development

```bash
bundle install
./serve.sh          # Live-reload server at http://localhost:4000
./serve.sh --build  # Local static build into ./_site
```

- When `../Academy` exists alongside this folder, `Gemfile` and `./serve.sh` automatically link against your local `academy-theme` source so theme edits take effect immediately.
- Local URL/analytics overrides live in `_config-local.yml`.
- Edit `_data/person.yml` to configure your personal academic profile.
