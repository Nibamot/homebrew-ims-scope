cask "ims-scope" do
  arch arm: "arm64", intel: "amd64"

  version "2.9.8"
  sha256 arm:   "dd670fe88124fe0a7c24ada79ca1014bff5998c8b3f5c583fda53ae7d446468c",
         intel: "4c8a03548b98940a293f72e69aa348d3ca7a81fab6023ccec3cec18eeb612e10"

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
