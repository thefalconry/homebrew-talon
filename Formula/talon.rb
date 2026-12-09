# typed: false
# frozen_string_literal: true

# Homebrew formula for Talon — auto-bumped by the talon publish workflow.
class Talon < Formula
  desc "Multi-frontend AI agent with full tool access, streaming, cron jobs, and plugins"
  homepage "https://github.com/thefalconry/talon"
  version "5.41.1"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/thefalconry/talon/releases/download/v5.41.1/talon-darwin-arm64"
      sha256 "d8cad40f2641ad683ffc125ebf1622f84c87cdd702a095b37ff9a0e6c77e429a"
    else
      url "https://github.com/thefalconry/talon/releases/download/v5.41.1/talon-darwin-x64"
      sha256 "940bef36ba6225e7f9f7c5bfe690c9396fcdfbac98c2779860a4e6028cc01565"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/thefalconry/talon/releases/download/v5.41.1/talon-linux-arm64"
      sha256 "e6b1001a041e74cc6be02db1f669d75c401a9a25096261073e512285128d2f45"
    else
      url "https://github.com/thefalconry/talon/releases/download/v5.41.1/talon-linux-x64"
      sha256 "246258b294e5320a452df0ea0b0bf490963854e30f6afb2e9988054df1a71ef7"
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
