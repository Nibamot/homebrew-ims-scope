cask "ims-scope" do
  arch arm: "arm64", intel: "amd64"

  version "2.9.0"
  sha256 arm:   "3eeca4a84f25e68a29cc7dc8b4ac7e0563c24f0f21797d0a621fbe0f92072f99",
         intel: "1b5982131a1ae996dd4404774c3e21bf7bbfeab7dad0ea7c531852ad44377c1d"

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
