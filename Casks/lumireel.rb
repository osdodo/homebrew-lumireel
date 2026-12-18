cask "lumireel" do
  arch arm: "arm64", intel: "x86_64"

  version "0.1.7"
  sha256 arm:   "2a8f8320ff8dfa787e5df75fa6a8187543b35116dd11eb49faa8caafb06c96cc",
         intel: "7817779a821f81f322d6b07e3648ff5d45e365edb5bfe72d1abf748460a1f650"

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
