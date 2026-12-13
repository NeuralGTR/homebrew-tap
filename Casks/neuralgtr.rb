# The NeuralGTR Mac app from its GitHub release, for the NeuralGTR/homebrew-tap repository
# (docs/product/desktop.md#homebrew). scripts/homebrew.mjs sets version and sha256 at each release: the SHA-256 of
# each processor's notarized zip (`arch`, `sha256 arm:, intel:`).
cask "neuralgtr" do
  arch arm: "arm64", intel: "x64"

  version "0.3.0"
  sha256 arm:   "32607f774c7ff745b7041fb71ea01dc55626bd58fbd871c5377a5a931081b1f0",
         intel: "7e330af74935c0e4136253e55485f4b8b80cb5f42670b83774023c7b9acba6fc"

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
