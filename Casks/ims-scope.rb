cask "ims-scope" do
  arch arm: "arm64", intel: "amd64"

  version "2.9.13"
  sha256 arm:   "7bf293d93cf79bbbe8792f32d50a6137476cb2b053c19c45566f2313d38c59a9",
         intel: "3a285b5787f3cf33c9aed7ff47902e95da0585bd5c53c21f12887f5ab67cc922"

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
