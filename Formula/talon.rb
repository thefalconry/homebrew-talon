# typed: false
# frozen_string_literal: true

# Homebrew formula for Talon — auto-bumped by the talon publish workflow.
class Talon < Formula
  desc "Multi-frontend AI agent with full tool access, streaming, cron jobs, and plugins"
  homepage "https://github.com/thefalconry/talon"
  version "5.42.3"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/thefalconry/talon/releases/download/v5.42.3/talon-darwin-arm64"
      sha256 "e6db6788ebcc6ee5bae192b0bbec826d9e937e75f0b40da44bef09287c0ce211"
    else
      url "https://github.com/thefalconry/talon/releases/download/v5.42.3/talon-darwin-x64"
      sha256 "035124c8ce3224402c40f54235a2acbc042846fdb7c3f8d870394fb6eab1d06c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/thefalconry/talon/releases/download/v5.42.3/talon-linux-arm64"
      sha256 "460fe302f1d06d618159685941aaa1e37489c66f53d42fe131e3cd2b2a7aab88"
    else
      url "https://github.com/thefalconry/talon/releases/download/v5.42.3/talon-linux-x64"
      sha256 "60e14ab34bbb4c719a6e3a5e818bffd41fd151c78cf33cf28729f8303add0d9f"
    end
  end

  def install
    # Homebrew downloads the bare binary asset under its remote
    # basename (talon-<os>-<arch>); install it as .
    bin.install Dir["talon-*"].first => "talon"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/talon --version")
  end
end
