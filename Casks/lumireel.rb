cask "lumireel" do
  arch arm: "arm64", intel: "x86_64"

  version "0.1.4"
  sha256 arm:   "46f38a841d9af43ef745af5ed491058404106fbada08d3683ce8ba3e1361df48",
         intel: "0f08a9af2e2e5a4c4dd8a30b672c07711593105884e54d5d099242ad072021cf"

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
