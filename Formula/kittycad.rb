class Kittycad < Formula
  desc " is a command-line interface to Zoo for use in your terminal or your scripts."
  homepage "https://zoo.dev/docs/cli/manual"
  url "https://dl.zoo.dev/releases/cli/v0.2.214/kittycad-cli.tar.gz"
  sha256 "23bc204038e63462e3bf42652fa694d282b890b8132c4f823ba2a804e79fcee7"


  # specify the target architectures for the binary files
  bottle do
    sha256 cellar: :any_skip_relocation, x86_64_darwin:  "baaf13f1b26ffc89b74f8e4ab2b2f18d7cd4fe0b0a9397ccc76f8b647f90a6f9"
    sha256 cellar: :any_skip_relocation, aarch64_darwin: "deecb310b53000e00bb03fb10cbb815ee9002274f6d6a71e3fa5fa4124d79835"
    sha256 cellar: :any_skip_relocation, x86_64_linux:   "f1445e887f1a9c78c952fce81889985fc9880194896be4f7f4b13504f6156d98"
    sha256 cellar: :any_skip_relocation, aarch64_linux:  "754fdb291f130bf472a92c9b297ba0e3ceab7d2dbc9223e1cd95bf1a93d70eed"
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
