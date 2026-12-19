# The NeuralGTR Mac app from its GitHub release, for the NeuralGTR/homebrew-tap repository
# (docs/product/desktop.md#homebrew). scripts/homebrew.mjs sets version and sha256 at each release: the SHA-256 of
# each processor's notarized zip (`arch`, `sha256 arm:, intel:`).
cask "neuralgtr" do
  arch arm: "arm64", intel: "x64"

  version "0.4.1"
  sha256 arm:   "f0e6e5d5dcdd094bfaf4cef8d0e067aa03f91e6ff7b1fc512d46a8aba8e8d9c9",
         intel: "7dfb340c88bebc1409bb87ca8c0a1511f33c92a80d193e16acb1c63a8069d925"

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
