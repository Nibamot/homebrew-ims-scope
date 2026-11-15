cask "ims-scope" do
  arch arm: "arm64", intel: "amd64"

  version "2.0.5"
  sha256 arm:   "0e2436cd92a391c06447a9d13212518b6f24f690cb0dd026b8eae3fa5ed0e44c",
         intel: "9d8c4c1eef066ad1b6400f41f02bc938756e6608bee2afdcbbd60b23a3a623ac"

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
