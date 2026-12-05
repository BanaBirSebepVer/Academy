# frozen_string_literal: true

source "https://rubygems.org"

gem "jekyll", "~> 4.3"
gem "webrick", "~> 1.8"

local_theme_dir = ENV.fetch("ACADEMY_THEME_PATH", File.expand_path("../Academy", __dir__))

group :jekyll_plugins do
  if ENV["CI"] != "true" && File.exist?(File.join(local_theme_dir, "academy-theme.gemspec"))
    gem "academy-theme", path: local_theme_dir
  else
    gem "academy-theme", git: "https://github.com/BanaBirSebepVer/Academy.git", branch: "main"
  end
end
