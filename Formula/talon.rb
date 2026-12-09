# typed: false
# frozen_string_literal: true

# Homebrew formula for Talon — auto-bumped by the talon publish workflow.
class Talon < Formula
  desc "Multi-frontend AI agent with full tool access, streaming, cron jobs, and plugins"
  homepage "https://github.com/thefalconry/talon"
  version "5.41.2"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/thefalconry/talon/releases/download/v5.41.2/talon-darwin-arm64"
      sha256 "fc4936d286699a43d3afe0adefc29b59caf17c2fa73646a7bd360f437d2b8709"
    else
      url "https://github.com/thefalconry/talon/releases/download/v5.41.2/talon-darwin-x64"
      sha256 "292d9a61bff28a604c06976060837a8070a121daf5f4be2aeb6100a10b269e0d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/thefalconry/talon/releases/download/v5.41.2/talon-linux-arm64"
      sha256 "6f342b5b8b648163e91af200d8643d96b22006e2ea89be9f26d0d6ac652095a0"
    else
      url "https://github.com/thefalconry/talon/releases/download/v5.41.2/talon-linux-x64"
      sha256 "53aba102c2cabd3bcb86436861cdf312c21c302e488f366a8990b7901d62dc36"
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
