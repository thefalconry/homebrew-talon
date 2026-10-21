# typed: false
# frozen_string_literal: true

# Homebrew formula for Talon — auto-bumped by the talon publish workflow.
class Talon < Formula
  desc "Multi-frontend AI agent with full tool access, streaming, cron jobs, and plugins"
  homepage "https://github.com/thefalconry/talon"
  version "5.39.3"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/thefalconry/talon/releases/download/v5.39.3/talon-darwin-arm64"
      sha256 "3392673119f2a2a8798e2516a329929bd87dbfac8951d34e7a9d711f48132960"
    else
      url "https://github.com/thefalconry/talon/releases/download/v5.39.3/talon-darwin-x64"
      sha256 "81603648b6cbd3884792c4b4f2448e9d9e6707de116aaee6410424346e1e0fbe"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/thefalconry/talon/releases/download/v5.39.3/talon-linux-arm64"
      sha256 "0d9207a3e5ca28fe0a6d461bf088a82b8be5ad66eb5cedd4ab4d08b500a36165"
    else
      url "https://github.com/thefalconry/talon/releases/download/v5.39.3/talon-linux-x64"
      sha256 "ae4e406f0551ae160341ae9c5e0b3124650cffb0558647cbd307cd3161ba4701"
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
