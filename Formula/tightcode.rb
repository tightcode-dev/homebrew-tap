# typed: strict
# frozen_string_literal: true

# Written by scripts/release.mjs in the (private) source repository. Do not edit by hand.
class Tightcode < Formula
  desc "AI code review on every git push"
  homepage "https://tightcode.dev"
  version "0.3.67"
  license :cannot_represent

  if Hardware::CPU.arm?
    url "https://github.com/tightcode-dev/homebrew-tap/releases/download/v0.3.67/tightcode-0.3.67-darwin-arm64.tar.gz"
    sha256 "68b34033b6343118ac5e905f66304fe62ffd42875b8c35f97bfc495106d74509"
  else
    url "https://github.com/tightcode-dev/homebrew-tap/releases/download/v0.3.67/tightcode-0.3.67-darwin-x64.tar.gz"
    sha256 "1f243eedaa7d1f55a7a5338dafd5368511b632c22310b8f8ef475d26eed354f8"
  end

  bottle do
    root_url "https://github.com/tightcode-dev/homebrew-tap/releases/download/v0.3.67"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "017089b0af399bac1dcbd5e814b5a13666e73d83ac03df8fec747740d72f708d"
    sha256 cellar: :any_skip_relocation, big_sur: "74031ee34c3ecdb8e4e27550c01d125a605d6f696f11d93e4752d1207928913a"
  end

  depends_on :macos

  def install
    bin.install "tightcode"
  end

  def caveats
    <<~EOS
      First install: two steps finish the setup, and one command checks it.
        tightcode login          sign in with the Google account you subscribed with
        tightcode install-hook   make git review every push on this Mac
        tightcode doctor         check everything, with the fix for anything wrong
      Upgrade: run `tightcode status` once, so the dashboard sees the new version now
      (Homebrew cannot tell it for you). Tight Code runs the review with Claude Code,
      which must be installed and signed in.
    EOS
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/tightcode version").strip
  end
end
