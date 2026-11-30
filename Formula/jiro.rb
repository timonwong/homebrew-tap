class Jiro < Formula
  desc "Jira CLI for humans, scripts, and AI agents"
  homepage "https://github.com/timonwong/jiro"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/timonwong/jiro/releases/download/v0.14.1/jiro_v0.14.1_darwin_arm64"
      sha256 "d44b8d66c6089fb2760122cf7236454a90589e5569c69afe045c184872943ad3"
    else
      url "https://github.com/timonwong/jiro/releases/download/v0.14.1/jiro_v0.14.1_darwin_amd64"
      sha256 "0485e8719c6eb2b4b1a7120b2032274c73c770aa076082c5dd59589224b6d5b7"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/timonwong/jiro/releases/download/v0.14.1/jiro_v0.14.1_linux_arm64"
      sha256 "6166d3dc6fcd3e65595ec5803f60ef89246216f37d3e967bfec5d8e3ddfbfe97"
    else
      url "https://github.com/timonwong/jiro/releases/download/v0.14.1/jiro_v0.14.1_linux_amd64"
      sha256 "53e0db6fd5301cc84eb3e44942dda47353dc4f3acc3f177cf6535ba9cb5df68d"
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
