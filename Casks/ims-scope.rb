cask "ims-scope" do
  arch arm: "arm64", intel: "amd64"

  version "2.5.0"
  sha256 arm:   "d0b4e5434f0bf9c1a9c14b7a37df78ac528907c7bfd3650a2b6dcf829fefba77",
         intel: "494aaa4bf95afc14b2d9a34712ee045ace8f491be6f2876c2fbb63182f82e21d"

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
