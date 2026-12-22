# typed: false
# frozen_string_literal: true

# Homebrew formula for Talon — auto-bumped by the talon publish workflow.
class Talon < Formula
  desc "Multi-frontend AI agent with full tool access, streaming, cron jobs, and plugins"
  homepage "https://github.com/thefalconry/talon"
  version "5.42.2"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/thefalconry/talon/releases/download/v5.42.2/talon-darwin-arm64"
      sha256 "a47bb1fd74f1915843b67f499d090daeb5916b33803e70212590fc05c424419b"
    else
      url "https://github.com/thefalconry/talon/releases/download/v5.42.2/talon-darwin-x64"
      sha256 "ce879775d70dbb89afd718f1f0d5f8b1a6dde9b5c77e34e6755579029e05e64b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/thefalconry/talon/releases/download/v5.42.2/talon-linux-arm64"
      sha256 "cc8ee9ef17e2f873e7376835ae172e8c3c1f56eb35f116f6a40e70ba1a234ae0"
    else
      url "https://github.com/thefalconry/talon/releases/download/v5.42.2/talon-linux-x64"
      sha256 "2dc56d6a73b38a1d822e7be0a931683ce92fc1e46f1075a508ddd7a18a88c316"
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
