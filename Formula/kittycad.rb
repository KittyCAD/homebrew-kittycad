class Kittycad < Formula
  desc " is a command-line interface to Zoo for use in your terminal or your scripts."
  homepage "https://zoo.dev/docs/cli/manual"
  url "https://dl.zoo.dev/releases/cli/v0.2.215/kittycad-cli.tar.gz"
  sha256 "c76b5c0494ba9a87382d92fbcc02ab8486c25ef532d8a9b2878b8901c339f51b"


  # specify the target architectures for the binary files
  bottle do
    sha256 cellar: :any_skip_relocation, x86_64_darwin:  "76de9bf238780035ecf91972356e6339d854fa8a904ac63606a529580610553e"
    sha256 cellar: :any_skip_relocation, aarch64_darwin: "4752017f756ed7deda997a2a14fe7b31cf845a18df2dfea696ab56c89ada4e08"
    sha256 cellar: :any_skip_relocation, x86_64_linux:   "af3dccc768cf57207b1314b2e50dc98dc93d3ff41e9ad94d614d5065886a0e2d"
    sha256 cellar: :any_skip_relocation, aarch64_linux:  "b27eb47a927244c1804462813f1d8919ae4390fa4b39a90f719ee2dc57f160d2"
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
