# Neuron's release workflow replaces the `version` and `sha256` lines; do not edit them by hand.
cask "neuron" do
  version "1.46.7"
  sha256 "0000000000000000000000000000000000000000000000000000000000000000"

  url "https://github.com/startfromco/neuron/releases/download/#{version}/Neuron-#{version}-arm64.zip"
  name "Neuron"
  desc "Local-first markdown notes app"
  homepage "https://github.com/startfromco/neuron"

  livecheck do
    url :url
    strategy :github_latest
  end

  conflicts_with cask: "neuron@pre"
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Neuron.app"

  # The app is not signed or notarised, so Gatekeeper would block it. If this fails, the app
  # stays installed and the same command can be run by hand.
  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "{{appdir}}/Neuron.app"],
        must_succeed: false
  end

  # Only what Neuron keeps for itself. A Notebook is the user's own folder, so zap leaves it.
  zap trash: [
    "~/Library/Application Support/CrashReporter/Neuron_*.plist",
    "~/Library/Application Support/Neuron",
    "~/Library/Preferences/com.electron.neuron.plist",
    "~/Library/Saved Application State/com.electron.neuron.savedState",
  ]

  caveats <<~EOS
    Neuron is not signed or notarised by Apple, so macOS would normally refuse to open it.
    This cask removes the quarantine mark macOS puts on downloads, so that it opens.

    Your Notebooks are your own folders. Uninstalling never removes them, even with --zap.
  EOS
end
