# typed: false
# frozen_string_literal: true

# Homebrew formula for Talon — auto-bumped by the talon publish workflow.
class Talon < Formula
  desc "Multi-frontend AI agent with full tool access, streaming, cron jobs, and plugins"
  homepage "https://github.com/thefalconry/talon"
  version "5.43.4"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/thefalconry/talon/releases/download/v5.43.4/talon-darwin-arm64"
      sha256 "22c22817d7ff0a90e06cb48fac8e91781c1c0bbdc4e96b776bbef9780d874ae4"
    else
      url "https://github.com/thefalconry/talon/releases/download/v5.43.4/talon-darwin-x64"
      sha256 "22b9ef7410382d7312df65931b338fc525681666e24c678818a911fc5017bb03"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/thefalconry/talon/releases/download/v5.43.4/talon-linux-arm64"
      sha256 "edbf0e5c7c23386d22880d5cdb0cdd08ea2ebdb3ac8dbcfef1b48d2133230e15"
    else
      url "https://github.com/thefalconry/talon/releases/download/v5.43.4/talon-linux-x64"
      sha256 "d03f13c1b0bea0d472e551a933f11a362909ae0f995f56b00276bac1b2981c4a"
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
