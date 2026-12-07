cask "lumireel" do
  arch arm: "arm64", intel: "x86_64"

  version "0.1.6"
  sha256 arm:   "81a41b2c3c4752bad5df08952b1a633acd43f8be5491d6d589d65ab08a68f73b",
         intel: "41e7342fe3f41a492f9c45c1a2b5772b12350c952410c757b198f13503f47902"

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
