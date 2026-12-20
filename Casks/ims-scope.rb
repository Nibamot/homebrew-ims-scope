cask "ims-scope" do
  arch arm: "arm64", intel: "amd64"

  version "2.9.10"
  sha256 arm:   "84df066b1c288372f6d39b6a71d4cbae18c235857488c5da9f0d8876bedb439a",
         intel: "db0ef3c1c25e13fd80db49c9b6b69a9997b61882ca6edeb40f9ba29d479b5756"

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
