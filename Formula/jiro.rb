class Jiro < Formula
  desc "Jira CLI for humans, scripts, and AI agents"
  homepage "https://github.com/timonwong/jiro"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/timonwong/jiro/releases/download/v0.15.0/jiro_v0.15.0_darwin_arm64"
      sha256 "438633a18663e614695072c574460c5c1bc3d0c4161fe482779be325a4a5d7d2"
    else
      url "https://github.com/timonwong/jiro/releases/download/v0.15.0/jiro_v0.15.0_darwin_amd64"
      sha256 "91a018992b1056ffc28ff1aa42ef8233a1b7a9fcce46714687815a66512a50bb"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/timonwong/jiro/releases/download/v0.15.0/jiro_v0.15.0_linux_arm64"
      sha256 "d9a54ae7fd5b8a3d3c995f853c843c0ecfd74a2e32848e6082c8f182968ef1fd"
    else
      url "https://github.com/timonwong/jiro/releases/download/v0.15.0/jiro_v0.15.0_linux_amd64"
      sha256 "9e09f581e383dbec593d9c800babffa3fc35dbe4c557a245ccfc4ef809be07af"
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
