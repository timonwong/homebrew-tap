class Jiro < Formula
  desc "Jira CLI for humans, scripts, and AI agents"
  homepage "https://github.com/timonwong/jiro"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/timonwong/jiro/releases/download/v0.15.1/jiro_v0.15.1_darwin_arm64"
      sha256 "f33cf9b1d54a14b2c17e5dae06cd595e6b757b08cfaa5a462ce721374f6b03df"
    else
      url "https://github.com/timonwong/jiro/releases/download/v0.15.1/jiro_v0.15.1_darwin_amd64"
      sha256 "112a16ec184a71bb16d253821b956561a42ccbdd0d74b55e1a6a03ec3dca20c0"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/timonwong/jiro/releases/download/v0.15.1/jiro_v0.15.1_linux_arm64"
      sha256 "495acac8edfdd0172e77115a7fd8a2d7b64ed68c28d32de1934bef9b4a6ef0b6"
    else
      url "https://github.com/timonwong/jiro/releases/download/v0.15.1/jiro_v0.15.1_linux_amd64"
      sha256 "79c5a0a7c0cc51e96d9ca2a69f542dbf29e9e665ae9d73e39c11d164b9b347a3"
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
