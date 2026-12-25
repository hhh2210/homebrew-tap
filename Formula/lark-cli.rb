class LarkCli < Formula
  desc "Lark/Feishu CLI tool"
  homepage "https://github.com/larksuite/cli"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/larksuite/cli/releases/download/v1.0.102/lark-cli-1.0.102-darwin-arm64.tar.gz"
      sha256 "617b9463383cf9b66ec45f5c9b14c4b5a159481083b7e081cc9e38ce2e5e61e9"
    else
      url "https://github.com/larksuite/cli/releases/download/v1.0.102/lark-cli-1.0.102-darwin-amd64.tar.gz"
      sha256 "440860ca07e4fecbe0e236b5b02dd3348156dd8294bf87c8b0b85fbc31fe1382"
    end
  elsif OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/larksuite/cli/releases/download/v1.0.102/lark-cli-1.0.102-linux-arm64.tar.gz"
      sha256 "09a7b2a0d0bb22ba578203ced14b98eadbbb0a92b7940818f39f585319d64e8b"
    else
      url "https://github.com/larksuite/cli/releases/download/v1.0.102/lark-cli-1.0.102-linux-amd64.tar.gz"
      sha256 "4cc1d7b6b9c24421ee6a4e16341928640e3d007251b55437c0070e4d53b3d28a"
    end
  end

  def install
    bin.install "lark-cli"
  end

  test do
    assert_match "lark-cli version #{version}", shell_output("#{bin}/lark-cli --version")
  end
end
