cask "lumireel" do
  arch arm: "arm64", intel: "x86_64"

  version "0.1.11"
  sha256 arm:   "f443e4a7b492b0282f8743a0509de1d82e8f133e7aa6300a48149592dc48cbd2",
         intel: "31281d2c4a7dc2034faf6ebe4be657101281f5b577e2849cf2ee058d07e9258d"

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
