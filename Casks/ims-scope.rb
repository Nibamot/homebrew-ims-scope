cask "ims-scope" do
  arch arm: "arm64", intel: "amd64"

  version "2.3.4"
  sha256 arm:   "08d90cd1a2824e6a371b7d69948a0a05624b9a7d450a167ed4375b78dcf42e76",
         intel: "52c4193f2744ae0b8692aa117fec3b6c6a62f0d4d253cbe19a7c03512340b2fe"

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
