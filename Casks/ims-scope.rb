cask "ims-scope" do
  arch arm: "arm64", intel: "amd64"

  version "2.9.11"
  sha256 arm:   "db37c07dfeadb582581244642b8d77c6a9a13af1aba0efdb57dfb49edc8bf130",
         intel: "10897997e38cd81428c5bc5fd7bddd0e3402213a8afe9b27e833168e7e99dd6d"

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
