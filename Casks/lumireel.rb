cask "lumireel" do
  arch arm: "arm64", intel: "x86_64"

  version "0.1.13"
  sha256 arm:   "0ab9ab4fd1f482f150103016030899190c6bf40600685e2d598dfecc7169066b",
         intel: "1b904d026a8d12f5b6c79f8372af5031214410edf6cb9a9cfcadac374638675f"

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
