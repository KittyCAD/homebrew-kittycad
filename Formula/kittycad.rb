class Kittycad < Formula
  desc " is a command-line interface to Zoo for use in your terminal or your scripts."
  homepage "https://zoo.dev/docs/cli/manual"
  url "https://dl.zoo.dev/releases/cli/v0.2.218/kittycad-cli.tar.gz"
  sha256 "6763e734e54d18f2ac7a69a3a991cc28d8bbc7b4260b806a4f6fa265198216f2"


  # specify the target architectures for the binary files
  bottle do
    sha256 cellar: :any_skip_relocation, x86_64_darwin:  "84dd4186e1bf687a5a17ee0efeb521151bff0af4ea923c07fb24391af15fd1ff"
    sha256 cellar: :any_skip_relocation, aarch64_darwin: "31bdaab26c408c943bf4085a94c7a67f4631e5bda67807935ea6e51642ba6cbe"
    sha256 cellar: :any_skip_relocation, x86_64_linux:   "d75e9b6b6c64758dfcb78ac246a345084104155dd0de6f2c94b40856a3be4385"
    sha256 cellar: :any_skip_relocation, aarch64_linux:  "6da40fd374d56d12bc8373b4589d7ce79ad0f825525d489a0a907281394d31b8"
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
