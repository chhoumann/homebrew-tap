class Deskbox < Formula
  desc "Private Linux desktops for coding agents to test GUI apps in"
  homepage "https://github.com/chhoumann/deskbox"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/chhoumann/deskbox/releases/download/v0.5.0/deskbox-Darwin-arm64.tar.gz"
      sha256 "78ad91da7a1cff054dc01cc55c6bbaedd6d700110e3cd649549752dc34497654"
    end
    on_intel do
      url "https://github.com/chhoumann/deskbox/releases/download/v0.5.0/deskbox-Darwin-x86_64.tar.gz"
      sha256 "19d4c759ccdbf9829e1dda20d443c148fcf76da0b82f1d69700625c366d599f9"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/chhoumann/deskbox/releases/download/v0.5.0/deskbox-Linux-aarch64.tar.gz"
      sha256 "38fbede33357e29419ec2cec9e954e33ce06673bb9f7d2903ce72e22dd104cdf"
    end
    on_intel do
      url "https://github.com/chhoumann/deskbox/releases/download/v0.5.0/deskbox-Linux-x86_64.tar.gz"
      sha256 "0d3aabbbe4bd9eaacc857b4a59bb06e6e6c442bf07bcb39b1028b86d85e13df9"
    end
  end

  def install
    bin.install "deskbox"
  end

  def caveats
    <<~EOS
      deskbox needs Docker 25 or newer, which Homebrew has not installed with it:
        https://docs.docker.com/get-started/get-docker/
      On macOS, desktops are tried only on Apple Silicon with OrbStack so far.
    EOS
  end

  test do
    assert_equal "#{version}\n", shell_output("#{bin}/deskbox --version")
    assert_match '"name":"up"', pipe_output("#{bin}/deskbox mcp", '{"id": 1, "method": "tools/list"}')
  end
end
