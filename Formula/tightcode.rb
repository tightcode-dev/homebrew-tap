# typed: strict
# frozen_string_literal: true

# Written by scripts/release.mjs in the (private) source repository. Do not edit by hand.
class Tightcode < Formula
  desc "AI code review on every git push"
  homepage "https://tightcode.dev"
  version "0.3.65"
  license :cannot_represent

  if Hardware::CPU.arm?
    url "https://github.com/tightcode-dev/homebrew-tap/releases/download/v0.3.65/tightcode-0.3.65-darwin-arm64.tar.gz"
    sha256 "84be2cb7d65c13411920e106a80bf3e30a6475c9bc60d9416f58a50575165cec"
  else
    url "https://github.com/tightcode-dev/homebrew-tap/releases/download/v0.3.65/tightcode-0.3.65-darwin-x64.tar.gz"
    sha256 "f671aa8be490d292c716fb2b696cff3706f4579df82f46fe19fefcb4154a181b"
  end

  bottle do
    root_url "https://github.com/tightcode-dev/homebrew-tap/releases/download/v0.3.65"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "c4ba2ad45c08746c500e0614ff004b2c24d80458129ac96d9887307b1f543edf"
    sha256 cellar: :any_skip_relocation, big_sur: "e4db76eef645b94dc048c711aa3fddb255df755320540e8489f708bfd42a3ac1"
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
