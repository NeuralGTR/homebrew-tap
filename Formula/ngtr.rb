# ngtr from npm (@neuralgtr/ngtr), for the NeuralGTR/homebrew-tap repository (docs/product/desktop.md#homebrew).
# Each release sets version and sha256: the SHA-256 of npm's tarball for that version.
class Ngtr < Formula
  desc "NeuralGTR Code in your terminal: a coding agent for any model"
  homepage "https://neuralgtr.com/"
  url "https://registry.npmjs.org/@neuralgtr/ngtr/-/ngtr-0.8.0.tgz"
  sha256 "76174314ad34d82ceedda199753eea5b1c5fac5cc1e513a54f7110f9e01de6b3"
  license "AGPL-3.0-only"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match "ngtr v#{version}", shell_output("#{bin}/ngtr --version")
  end
end
