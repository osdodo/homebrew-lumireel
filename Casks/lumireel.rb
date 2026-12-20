cask "lumireel" do
  arch arm: "arm64", intel: "x86_64"

  version "0.1.9"
  sha256 arm:   "c3964066a40919288c57f19bdf2ff168c4582695f0b8030d26a18978191869a6",
         intel: "3f6e0bb331d3cbe7e2093a1896f5f35e7e09b8648698dda9239d6e954c34a5c8"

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
