cask "ims-scope" do
  arch arm: "arm64", intel: "amd64"

  version "2.8.4"
  sha256 arm:   "25d6704b59efb4f5ab76c2db494ce733529e45ae53e7f1791ae0edb968d869e9",
         intel: "344a3f91e40919166a3f4b696c3f4e743f072436f8bbdb32513c7783667ec782"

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
