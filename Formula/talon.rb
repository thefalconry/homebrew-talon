# typed: false
# frozen_string_literal: true

# Homebrew formula for Talon — auto-bumped by the talon publish workflow.
class Talon < Formula
  desc "Multi-frontend AI agent with full tool access, streaming, cron jobs, and plugins"
  homepage "https://github.com/thefalconry/talon"
  version "5.41.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/thefalconry/talon/releases/download/v5.41.0/talon-darwin-arm64"
      sha256 "b616bc2381f1c847c1f48595f842aebf3b5cd4faac06e490854c32bbb609bda1"
    else
      url "https://github.com/thefalconry/talon/releases/download/v5.41.0/talon-darwin-x64"
      sha256 "85e78864e9b53720c38e7098d86dec9ed68898f3675b13cc01f633962c039180"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/thefalconry/talon/releases/download/v5.41.0/talon-linux-arm64"
      sha256 "3e5f08e7f578343b024d7c76b38dfb28e8ce96b99b1da89ca606cc312950b60b"
    else
      url "https://github.com/thefalconry/talon/releases/download/v5.41.0/talon-linux-x64"
      sha256 "d2d760a9d95fe0b92cd56166504f574b19e47081414af4c6656cb385573c0b32"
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
