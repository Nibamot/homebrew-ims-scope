cask "ims-scope" do
  arch arm: "arm64", intel: "amd64"

  version "2.9.3"
  sha256 arm:   "2813ea8e6df50cbe82fa726335fe0f973a2b6326ad1d5e83ba0d1a3ca7f4c328",
         intel: "d5ac261087d8ce9280a2df73a69279a8fa84ebde73a54f0dab171d5c37e81c0c"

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
