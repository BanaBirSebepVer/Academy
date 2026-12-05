# frozen_string_literal: true

source "https://rubygems.org"

gem "jekyll", "~> 4.3"
gem "webrick", "~> 1.8"

# Automatically links to `../academy-core` during local theme development,
# and switches to `BanaBirSebepVer/academy-core` on GitHub in CI or standalone forks.
local_theme_dir = ENV.fetch("ACADEMY_THEME_PATH", File.expand_path("../academy-core", __dir__))

group :jekyll_plugins do
  if ENV["CI"] != "true" && File.exist?(File.join(local_theme_dir, "academy-theme.gemspec"))
    gem "academy-theme", path: local_theme_dir
  else
    gem "academy-theme", git: "https://github.com/BanaBirSebepVer/academy-core.git", branch: "main"
  end
end
