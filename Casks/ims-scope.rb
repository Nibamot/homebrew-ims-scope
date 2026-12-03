cask "ims-scope" do
  arch arm: "arm64", intel: "amd64"

  version "2.3.0"
  sha256 arm:   "f7b5a8a2c66eb3edc39bc6dcd03545a028473237ad0fc2f6e03eea19f5214d93",
         intel: "ae189a4ca2114ece0bc559e220ae6bb5f4965bc5f960f59a595571b8e1d0cce2"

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
