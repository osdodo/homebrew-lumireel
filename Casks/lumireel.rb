cask "lumireel" do
  arch arm: "arm64", intel: "x86_64"

  version "0.1.12"
  sha256 arm:   "13c1898652c2ae23d3a0b237b9f7e65816b497a4ad6b74e013768e5471e2414e",
         intel: "54a26541b0751369c71769a89286e9e67d2c48130732c2b750ffbeeb6fea0d51"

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
