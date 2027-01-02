# typed: false
# frozen_string_literal: true

# Homebrew formula for Talon — auto-bumped by the talon publish workflow.
class Talon < Formula
  desc "Multi-frontend AI agent with full tool access, streaming, cron jobs, and plugins"
  homepage "https://github.com/thefalconry/talon"
  version "5.43.3"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/thefalconry/talon/releases/download/v5.43.3/talon-darwin-arm64"
      sha256 "3a47ccd484746ce038d0afb2aec477b3149867ffe563db0a170fdbeb300f1a12"
    else
      url "https://github.com/thefalconry/talon/releases/download/v5.43.3/talon-darwin-x64"
      sha256 "0a4dcbc90ccb0f4c4f1426e44bd5beb94bfaf305397471ccc58545cc6cc79af0"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/thefalconry/talon/releases/download/v5.43.3/talon-linux-arm64"
      sha256 "052c22cb71c34ba1d287bed45e70adf6de307220d05f606c77eaa062a852cf31"
    else
      url "https://github.com/thefalconry/talon/releases/download/v5.43.3/talon-linux-x64"
      sha256 "fc752589293091ce39bf201ecb469c140bddf44b6b1ff2fec68e35c74cb80d81"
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
