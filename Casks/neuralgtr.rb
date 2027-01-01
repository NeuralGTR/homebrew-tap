# The native Mac app from its GitHub release, for the NeuralGTR/homebrew-tap repository
# (docs/product/desktop.md#homebrew). desktop/scripts/homebrew.mjs takes this one for a release that
# has the native app, and writes the version and both sums.
cask "neuralgtr" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.8.1"
  sha256 arm:   "2d4eea2f78ee7140e9af45f28ea485939ff437294e22bae857075e4165535173",
         intel: "58fc7b7d837d2e63e8b2690d682d6036e72fbed95c9316245c8bbffe7ece06b3"

  url "https://github.com/NeuralGTR/NeuralGTR/releases/download/v#{version}/NeuralGTR-#{version}-macos-#{arch}.zip"
  name "NeuralGTR"
  desc "Private AI workspace for local models and any other model"
  homepage "https://neuralgtr.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  # The app updates itself, so `brew upgrade` leaves it alone unless asked with --greedy.
  auto_updates true
  depends_on macos: :ventura

  app "NeuralGTR.app"

  # Not "NeuralGTR" beside them: the data of the app before 0.7.0, which is the user's only copy.
  zap trash: [
    "~/Library/Application Support/NeuralGTR Desktop",
    "~/Library/Application Support/NeuralGTR Native",
    "~/Library/Preferences/com.neuralgtr.native.plist",
    "~/Library/Saved Application State/com.neuralgtr.native.savedState",
  ]
end
