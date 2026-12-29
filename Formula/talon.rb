# typed: false
# frozen_string_literal: true

# Homebrew formula for Talon — auto-bumped by the talon publish workflow.
class Talon < Formula
  desc "Multi-frontend AI agent with full tool access, streaming, cron jobs, and plugins"
  homepage "https://github.com/thefalconry/talon"
  version "5.43.1"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/thefalconry/talon/releases/download/v5.43.1/talon-darwin-arm64"
      sha256 "1df27086d9fef5ce3e040dda456103c78a2f7c5d6b03020919ea32ead2ddd638"
    else
      url "https://github.com/thefalconry/talon/releases/download/v5.43.1/talon-darwin-x64"
      sha256 "0b6b4d10410caeec1661d4758dc1e10cd8e7ebeb748a0b3b38f73a160e1c60e1"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/thefalconry/talon/releases/download/v5.43.1/talon-linux-arm64"
      sha256 "459b8c106dfe15e8bd602935ada6c6f865ebd8ef39db3ba8bcb466c7f5bb3e2a"
    else
      url "https://github.com/thefalconry/talon/releases/download/v5.43.1/talon-linux-x64"
      sha256 "ec9f32e4924579692f1699e1539c8f242c0c18a5da6c62509a430fb5dcb57ac9"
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
