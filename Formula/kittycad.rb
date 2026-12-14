class Kittycad < Formula
  desc " is a command-line interface to Zoo for use in your terminal or your scripts."
  homepage "https://zoo.dev/docs/cli/manual"
  url "https://dl.zoo.dev/releases/cli/v0.2.216/kittycad-cli.tar.gz"
  sha256 "3edfea7e4e636b78b50dba55cb64a86c107d41e28d134ea189227b21d2ce2467"


  # specify the target architectures for the binary files
  bottle do
    sha256 cellar: :any_skip_relocation, x86_64_darwin:  "07240f490db35ff0713c529fef98b54be73946f906c5e536cba9883323c5e560"
    sha256 cellar: :any_skip_relocation, aarch64_darwin: "c3b78a482d9bf05181f5b27df824302892d17515308778a65914bb9bc2a92612"
    sha256 cellar: :any_skip_relocation, x86_64_linux:   "88b340cb95f7875541eaca4e5f6964ea919a71fb9031d44f89ecf0d1738869b4"
    sha256 cellar: :any_skip_relocation, aarch64_linux:  "0fa727329b5e12c197aa13cafaf3cc156d99be76140ec34ebeea0c40dfe4a232"
  end

  def install
    # check if the user is using Linux and their hardware and install the appropriate binary
    if OS.linux?
      if Hardware::CPU.type == :intel
        bin.install "x86_64_linux/zoo"
      elsif Hardware::CPU.type == :arm
        bin.install "aarch64_linux/zoo"
      end
    else
      if Hardware::CPU.type == :intel
        bin.install "x86_64_darwin/zoo"
      elsif Hardware::CPU.type == :arm
        bin.install "aarch64_darwin/zoo"
      end
    end
  end
end
