# typed: false
# frozen_string_literal: true

# Homebrew formula for Talon — auto-bumped by the talon publish workflow.
class Talon < Formula
  desc "Multi-frontend AI agent with full tool access, streaming, cron jobs, and plugins"
  homepage "https://github.com/thefalconry/talon"
  version "5.42.1"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/thefalconry/talon/releases/download/v5.42.1/talon-darwin-arm64"
      sha256 "0db1c0b90fcf52cfcfc4f12f8e99ba87e7c7b915aba72c6e6cbcab439976abeb"
    else
      url "https://github.com/thefalconry/talon/releases/download/v5.42.1/talon-darwin-x64"
      sha256 "852c695f14daff310b31218f31852cb997ad58964359f60759b75714a5023445"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/thefalconry/talon/releases/download/v5.42.1/talon-linux-arm64"
      sha256 "147c54877cd31555ff4345d75ad5b32f19b5af54593626f70ce4feb22a4dfcb1"
    else
      url "https://github.com/thefalconry/talon/releases/download/v5.42.1/talon-linux-x64"
      sha256 "adae0f17a64b410f156937a0e5251bb0460b7db8750be6c2c693a2654c6ca7ac"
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
