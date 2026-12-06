cask "lumireel" do
  arch arm: "arm64", intel: "x86_64"

  version "0.1.5"
  sha256 arm:   "04af54f59cfedaaf91e66c80f9227285e9af1f5caac8e7fcac8aecf34ac06726",
         intel: "7bff3d4176ee1028cebc2ffc6750ba15af419c9e9d2159b0e2c024b1ad0d2028"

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
