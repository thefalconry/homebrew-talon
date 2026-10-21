# typed: false
# frozen_string_literal: true

# Homebrew formula for Talon — auto-bumped by the talon publish workflow.
class Talon < Formula
  desc "Multi-frontend AI agent with full tool access, streaming, cron jobs, and plugins"
  homepage "https://github.com/thefalconry/talon"
  version "5.39.4"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/thefalconry/talon/releases/download/v5.39.4/talon-darwin-arm64"
      sha256 "dd96a637ca4270afe3f2735e2f01693efec10c8a5b73fd04c8e62f8f02bf02eb"
    else
      url "https://github.com/thefalconry/talon/releases/download/v5.39.4/talon-darwin-x64"
      sha256 "f26f205ddba10cc13ac455e3be4f2505262c83f9c9d441288fed17be7da61122"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/thefalconry/talon/releases/download/v5.39.4/talon-linux-arm64"
      sha256 "b0076ef2b5360ed69545a4e1b855bc977d2fa5ac312b63adbe0577942ad9fa30"
    else
      url "https://github.com/thefalconry/talon/releases/download/v5.39.4/talon-linux-x64"
      sha256 "72c367929bf39df8430e0e3d9c990b8d43b6ea186d3fcabe113773326ece3ca1"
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
