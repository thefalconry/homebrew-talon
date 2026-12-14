# typed: false
# frozen_string_literal: true

# Homebrew formula for Talon — auto-bumped by the talon publish workflow.
class Talon < Formula
  desc "Multi-frontend AI agent with full tool access, streaming, cron jobs, and plugins"
  homepage "https://github.com/thefalconry/talon"
  version "5.42.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/thefalconry/talon/releases/download/v5.42.0/talon-darwin-arm64"
      sha256 "9487fe0a620aa35bcd87f115c1e93e5a02dd57b33b8a5ac456fcaa2efb39f279"
    else
      url "https://github.com/thefalconry/talon/releases/download/v5.42.0/talon-darwin-x64"
      sha256 "d3918cbdc03822299c3e2491a905116c57d01a83da8464516589a050d24a9281"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/thefalconry/talon/releases/download/v5.42.0/talon-linux-arm64"
      sha256 "f7564ee394f44f61b6bd26dc8faa0523ae9afe8d7e3d86dcd04344b95d6ed39c"
    else
      url "https://github.com/thefalconry/talon/releases/download/v5.42.0/talon-linux-x64"
      sha256 "ffe1308c4523afd513c1325b26e4711062a4d1903cb836315ee2956347152464"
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
