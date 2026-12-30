class Deskbox < Formula
  desc "Private Linux desktops for coding agents to test GUI apps in"
  homepage "https://github.com/chhoumann/deskbox"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/chhoumann/deskbox/releases/download/v0.5.1/deskbox-Darwin-arm64.tar.gz"
      sha256 "9fb9e1b825e13c0b19aed838ba20ad8c6f712f23fb427b28dce40301cc049819"
    end
    on_intel do
      url "https://github.com/chhoumann/deskbox/releases/download/v0.5.1/deskbox-Darwin-x86_64.tar.gz"
      sha256 "313cd01ec3529cfd9a4ed76aab58385ffa04df7d1a879204f9b69961fd272472"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/chhoumann/deskbox/releases/download/v0.5.1/deskbox-Linux-aarch64.tar.gz"
      sha256 "d074b8780745ab819601229053aca117ec5b21b25279731f2bda24ff9b176cc6"
    end
    on_intel do
      url "https://github.com/chhoumann/deskbox/releases/download/v0.5.1/deskbox-Linux-x86_64.tar.gz"
      sha256 "eae67d9d18f0c106d92d50a7dc097d325b5077124576396f94f44184ddc8600e"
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
