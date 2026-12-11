cask "ims-scope" do
  arch arm: "arm64", intel: "amd64"

  version "2.6.0"
  sha256 arm:   "45662c2ea832406e8bf9d8f560a9f59a5a8a4a4a6cffa6ef97435fdba3215c5c",
         intel: "109d0031d4000cd28f708f73832ec25b87d6dbd1fb0a2f07ff2033e092060780"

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
