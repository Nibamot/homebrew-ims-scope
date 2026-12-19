cask "ims-scope" do
  arch arm: "arm64", intel: "amd64"

  version "2.9.6"
  sha256 arm:   "5e448ab5e0bce8f597168a7ca3bb5deb7afb3fa07c00437cc01d1757ffd6aa60",
         intel: "4b0aa6ec4fedc888cdb8d885e14340bdaa0c89d6a1590eae21be271af495e943"

  url "https://github.com/Nibamot/ims-scope/releases/download/v#{version}/IMS-Scope-#{version}-macos-#{arch}.dmg"
  name "IMS-Scope"
  desc "Kubernetes IDE, fork of Freelens with a few incremental features"
  homepage "https://github.com/Nibamot/ims-scope"

  auto_updates false

  app "IMS-Scope.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-cr", "{{appdir}}/IMS-Scope.app"]
  end

  zap trash: [
    "~/Library/Application Support/IMS-Scope",
    "~/Library/Caches/IMS-Scope",
    "~/Library/Logs/IMS-Scope",
    "~/Library/Preferences/app.freelens.Freelens.plist",
    "~/Library/Saved Application State/app.freelens.Freelens.savedState",
  ]
end
