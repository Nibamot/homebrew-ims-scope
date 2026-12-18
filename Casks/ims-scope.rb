cask "ims-scope" do
  arch arm: "arm64", intel: "amd64"

  version "2.9.4"
  sha256 arm:   "7cbd0f5743f295475e7a10e2c41bc24be5efd6a326d86a91676a27122e93fdd7",
         intel: "9434a2f60f5a91d187c50ca71228d3d20dd159f162d15d4271fb5e0188e0f97c"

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
