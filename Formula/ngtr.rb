# ngtr from npm (@neuralgtr/ngtr), for the NeuralGTR/homebrew-tap repository (docs/product/desktop.md#homebrew).
# Each release sets version and sha256: the SHA-256 of npm's tarball for that version.
class Ngtr < Formula
  desc "NeuralGTR Code in your terminal: a coding agent for any model"
  homepage "https://neuralgtr.com/"
  url "https://registry.npmjs.org/@neuralgtr/ngtr/-/ngtr-0.7.0.tgz"
  sha256 "ec358b091a042a77815c178ad962c24a694354f6913f3bb337c9b935e42e7b9c"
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
