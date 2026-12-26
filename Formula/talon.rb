# typed: false
# frozen_string_literal: true

# Homebrew formula for Talon — auto-bumped by the talon publish workflow.
class Talon < Formula
  desc "Multi-frontend AI agent with full tool access, streaming, cron jobs, and plugins"
  homepage "https://github.com/thefalconry/talon"
  version "5.43.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/thefalconry/talon/releases/download/v5.43.0/talon-darwin-arm64"
      sha256 "691546b5a834717d3e4cf55e221b05e6511a1419f1dbc614758745f21b68829e"
    else
      url "https://github.com/thefalconry/talon/releases/download/v5.43.0/talon-darwin-x64"
      sha256 "e80d86d51e36f178544ee683cd25baf1d73ae642c9f823d2e067b7a16913c985"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/thefalconry/talon/releases/download/v5.43.0/talon-linux-arm64"
      sha256 "1cfcafa664e3ad6cbdc4c31b054b43707f9794f85eeda0aee470822856f5cfa3"
    else
      url "https://github.com/thefalconry/talon/releases/download/v5.43.0/talon-linux-x64"
      sha256 "27a2baa90c8d14e7408c910a4c3e22182974b17582b33857ce104c5ca8df4a7d"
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
