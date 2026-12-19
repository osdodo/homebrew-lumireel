cask "lumireel" do
  arch arm: "arm64", intel: "x86_64"

  version "0.1.8"
  sha256 arm:   "7b1c92ba371a7f143f77ccbe0c78fdbafbf82e7e992410e2d5ab5d5247979d53",
         intel: "32fc2fcc85bb284686d28d7c8ec4004cf309bf5e4606e22468d7c87b61ccf2b4"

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
