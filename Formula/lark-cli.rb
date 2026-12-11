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
      url "https://github.com/larksuite/cli/releases/download/v1.0.101/lark-cli-1.0.101-darwin-arm64.tar.gz"
      sha256 "c59d07d9de7e3179c29129c2d5334abc6820b2ae656d99f60b0a653c835e58d8"
    else
      url "https://github.com/larksuite/cli/releases/download/v1.0.101/lark-cli-1.0.101-darwin-amd64.tar.gz"
      sha256 "c87827a0fc615465d40a891b21cc1699da882bd567691b1a757fe2cbb4865c2b"
    end
  elsif OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/larksuite/cli/releases/download/v1.0.101/lark-cli-1.0.101-linux-arm64.tar.gz"
      sha256 "0d464632c2ab595c454de36f42f0d85d7e2f26dbc5254cd863effaabc0fcba8a"
    else
      url "https://github.com/larksuite/cli/releases/download/v1.0.101/lark-cli-1.0.101-linux-amd64.tar.gz"
      sha256 "39bdfb5e290bd81061117b66d994f2cdf160a23139ee7bb2e01301c4e3253334"
    end
  end

  def install
    bin.install "lark-cli"
  end

  test do
    assert_match "lark-cli version #{version}", shell_output("#{bin}/lark-cli --version")
  end
end
