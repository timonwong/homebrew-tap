class Jiro < Formula
  desc "Jira CLI for humans, scripts, and AI agents"
  homepage "https://github.com/timonwong/jiro"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/timonwong/jiro/releases/download/v0.14.0/jiro_v0.14.0_darwin_arm64"
      sha256 "1d1c883e9bde0a500161ad9d28b5a4448ffb8cfe14fd8736bfb2dede04311461"
    else
      url "https://github.com/timonwong/jiro/releases/download/v0.14.0/jiro_v0.14.0_darwin_amd64"
      sha256 "b028c4abb046a2beb2a981757d20e072da31a01b66c7d91ad1d5a7e7d3df501f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/timonwong/jiro/releases/download/v0.14.0/jiro_v0.14.0_linux_arm64"
      sha256 "c3d3c93cee6d75b47a93a1d5559a76466c202ea4be2c0ad55922381805cf2872"
    else
      url "https://github.com/timonwong/jiro/releases/download/v0.14.0/jiro_v0.14.0_linux_amd64"
      sha256 "1cb533819bd7dc1afe2cba9b281b9ef6d07983519e161a27c48f40f2468c74ad"
    end
  end

  def install
    binary = Dir["jiro_*"].first
    chmod 0755, binary
    bin.install binary => "jiro"
  end

  test do
    assert_equal "jiro version #{version}", shell_output("#{bin}/jiro --version").strip
    assert_equal "h1. Hello", pipe_output("#{bin}/jiro jfm to-jira", "# Hello\n").strip
  end
end
