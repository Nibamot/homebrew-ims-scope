cask "ims-scope" do
  arch arm: "arm64", intel: "amd64"

  version "2.3.3"
  sha256 arm:   "8e87c3c2a6d2d93cbfe3868b199fc60ab84cd97aac77d936a801ec5e2cedb9ff",
         intel: "7848f7636d6312bdc96b0179a224ac9fcd9da67a844c5c954eafa7f60f18fe65"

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
