# typed: false
# frozen_string_literal: true

# Homebrew formula for Talon — auto-bumped by the talon publish workflow.
class Talon < Formula
  desc "Multi-frontend AI agent with full tool access, streaming, cron jobs, and plugins"
  homepage "https://github.com/thefalconry/talon"
  version "5.43.2"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/thefalconry/talon/releases/download/v5.43.2/talon-darwin-arm64"
      sha256 "9792b51f92a90761c4bc33fbf461307c78cd8da4cd7de4a21a3b291e05d956e3"
    else
      url "https://github.com/thefalconry/talon/releases/download/v5.43.2/talon-darwin-x64"
      sha256 "339cd29c4ac49166559173e203b026764b33bda0cc33e5a4ac97da5aaf657257"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/thefalconry/talon/releases/download/v5.43.2/talon-linux-arm64"
      sha256 "02059929ea6e8b5c7c308f9fa02a1c2e5a110f63bbe6e6e340473394db5cc5e1"
    else
      url "https://github.com/thefalconry/talon/releases/download/v5.43.2/talon-linux-x64"
      sha256 "17fe76b63a8e81e20e09f9ac4829788deed02582d7a98cc47b7a12ab07aecb73"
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
