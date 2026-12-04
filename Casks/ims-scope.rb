cask "ims-scope" do
  arch arm: "arm64", intel: "amd64"

  version "2.3.1"
  sha256 arm:   "ef5af4da17918b2f1092f46fa80f41f7fcad4941bfecc6208635b961c67ecaaf",
         intel: "26f62219784d4002cac3bf7723d3685d8580a4a909d9eb8b3211e49e3bfd2d41"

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
