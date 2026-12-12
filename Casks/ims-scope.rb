cask "ims-scope" do
  arch arm: "arm64", intel: "amd64"

  version "2.7.0"
  sha256 arm:   "c8ecd364173f6438c7edcb354fc6795f4c75e869a6d2d62525e043e960f3fdb7",
         intel: "7d0f2b35db9bbcd78624bcc3f07dacdaff4ad2096ed821f59244a231fba19b8a"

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
