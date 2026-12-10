# typed: strict
# frozen_string_literal: true

# Written by scripts/release.mjs in the (private) source repository. Do not edit by hand.
class Tightcode < Formula
  desc "AI code review on every git push"
  homepage "https://tightcode.dev"
  version "0.3.64"
  license :cannot_represent

  if Hardware::CPU.arm?
    url "https://github.com/tightcode-dev/homebrew-tap/releases/download/v0.3.64/tightcode-0.3.64-darwin-arm64.tar.gz"
    sha256 "5565ebbe36fe1f99d660e70a0377148f2d5fe380e21f46bac817b1c3641a2b83"
  else
    url "https://github.com/tightcode-dev/homebrew-tap/releases/download/v0.3.64/tightcode-0.3.64-darwin-x64.tar.gz"
    sha256 "e57e28ee5008b41d6dea11299475ac94eeb65bf7fe5221109f70bf57fd54cd68"
  end

  bottle do
    root_url "https://github.com/tightcode-dev/homebrew-tap/releases/download/v0.3.64"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "b9d855f1b72273f32f397834405fc8bb3cde2a2638e4b234b433410e077a5df3"
    sha256 cellar: :any_skip_relocation, big_sur: "0e7a69aee4539056b68d3b64d142d747269ab14df6780346a599685eefaa10d1"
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
