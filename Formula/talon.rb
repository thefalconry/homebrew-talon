# typed: false
# frozen_string_literal: true

# Homebrew formula for Talon — auto-bumped by the talon publish workflow.
class Talon < Formula
  desc "Multi-frontend AI agent with full tool access, streaming, cron jobs, and plugins"
  homepage "https://github.com/thefalconry/talon"
  version "5.39.5"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/thefalconry/talon/releases/download/v5.39.5/talon-darwin-arm64"
      sha256 "9a1a1a24462c53a763fb088af6537205f8bab8c997c7abbdd666799d83479a37"
    else
      url "https://github.com/thefalconry/talon/releases/download/v5.39.5/talon-darwin-x64"
      sha256 "5629c254357c3443d3c7929992f65b7b04eff92b8ae6a49eed7b533b8ad0ca29"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/thefalconry/talon/releases/download/v5.39.5/talon-linux-arm64"
      sha256 "5b4f5a1fc32687539b560c35a8c669641e8ab1b2c68d748f3b160ac2d64b000a"
    else
      url "https://github.com/thefalconry/talon/releases/download/v5.39.5/talon-linux-x64"
      sha256 "0bba9d6fc359327b26390a3c16b54af92411fdc2324ea3b9b0dc4af415dc6687"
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
