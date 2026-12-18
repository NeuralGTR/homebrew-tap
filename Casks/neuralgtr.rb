# The NeuralGTR Mac app from its GitHub release, for the NeuralGTR/homebrew-tap repository
# (docs/product/desktop.md#homebrew). scripts/homebrew.mjs sets version and sha256 at each release: the SHA-256 of
# each processor's notarized zip (`arch`, `sha256 arm:, intel:`).
cask "neuralgtr" do
  arch arm: "arm64", intel: "x64"

  version "0.4.0"
  sha256 arm:   "1a904be564ec28a3da9840a2bd79e66a1e189a492a0a70d7bf073682eadb4318",
         intel: "aa857ac0b8fba2ae135e1ec72a8b1b2dde6e0519df979a77f609a9ea4adc90d0"

  url "https://github.com/NeuralGTR/NeuralGTR/releases/download/v#{version}/NeuralGTR-darwin-#{arch}-#{version}.zip",
      verified: "github.com/NeuralGTR/NeuralGTR/"
  name "NeuralGTR"
  desc "Private AI workspace for local models and any other model"
  homepage "https://neuralgtr.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  # The app updates itself (Squirrel.Mac, docs/product/desktop.md#updates), so `brew upgrade` leaves it alone unless
  # asked with --greedy, and Homebrew doesn't fight the app's own updates.
  auto_updates true
  depends_on macos: :ventura

  app "NeuralGTR.app"

  zap trash: [
    "~/Library/Application Support/NeuralGTR",
    "~/Library/Logs/NeuralGTR",
    "~/Library/Preferences/com.neuralgtr.desktop.plist",
    "~/Library/Saved Application State/com.neuralgtr.desktop.savedState",
  ]
end
