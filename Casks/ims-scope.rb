cask "ims-scope" do
  arch arm: "arm64", intel: "amd64"

  version "2.9.7"
  sha256 arm:   "cbc05116aa21a12f3dd706f3f54d29e44720b8e5d5b73f9b96b5b81ddc854f25",
         intel: "5e0860618ebeee4adb10927e11e8a084ca953d29d0e93a26df1e83ec3619db8a"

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
