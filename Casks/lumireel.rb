cask "lumireel" do
  arch arm: "arm64", intel: "x86_64"

  version "0.1.10"
  sha256 arm:   "79956325f94d73cbf2a75211984f14776c0c727b4258ac82220f6997d8814018",
         intel: "710bafa8c99d6eca3558d16325008b264c9f9e25e6cd5f766a8e4969bb8f9ffa"

  url "https://github.com/osdodo/lumireel/releases/download/v#{version}/lumireel-#{version}-macos-#{arch}.dmg"
  name "lumireel"
  desc "Make videos with a coding agent; every frame is code"
  homepage "https://github.com/osdodo/lumireel"

  depends_on macos: :monterey

  app "lumireel.app"

  # Ad-hoc signed, not notarized: without this Gatekeeper reports the app as damaged.
  postflight_steps do
    run "/usr/bin/xattr",
        args:           ["-dr", "com.apple.quarantine", "{{appdir}}/lumireel.app"],
        writable_paths: ["lumireel.app"],
        writable_base:  :appdir
  end
end
