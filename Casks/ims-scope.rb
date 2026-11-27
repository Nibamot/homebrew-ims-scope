cask "ims-scope" do
  arch arm: "arm64", intel: "amd64"

  version "2.0.9"
  sha256 arm:   "6625ed43528a7a67ae3f5586d43c6f9027e779262572698cafe05e30591267e5",
         intel: "7befb7147cc0e1849af8684fda8932318b9a88a3cf71d62e382b508d81b619bb"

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
