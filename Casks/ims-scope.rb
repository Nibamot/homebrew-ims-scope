cask "ims-scope" do
  arch arm: "arm64", intel: "amd64"

  version "2.8.1"
  sha256 arm:   "4232355e4a3a011fe66c15050156bd89869256726d69664e00d554545d1af5d7",
         intel: "af157b46fa932a961bc457767d9883707aaa7b0aacbda16c0ae602020c392aa2"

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
