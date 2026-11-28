cask "ims-scope" do
  arch arm: "arm64", intel: "amd64"

  version "2.0.10"
  sha256 arm:   "0f12a3ae763e1aca13384d718c652af47f2fca962a5b11eb9fa16750da4cd86e",
         intel: "d89efeb7256b3b554e9f9c50a5080cc963ab2f78a3ff7fb69526f45a7919303a"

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
