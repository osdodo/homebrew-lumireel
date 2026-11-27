cask "lumireel" do
  arch arm: "arm64", intel: "x86_64"

  version "0.1.3"
  sha256 arm:   "6b195932bb936aa8724a018dd467f49f1e4d88418e117847080501194fa273e6",
         intel: "a4b73f82217c84051ab6ad9e2a70b18a4adb6bb5bcec959fc7543cf49b079f02"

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
