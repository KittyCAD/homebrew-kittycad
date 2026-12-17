class Kittycad < Formula
  desc " is a command-line interface to Zoo for use in your terminal or your scripts."
  homepage "https://zoo.dev/docs/cli/manual"
  url "https://dl.zoo.dev/releases/cli/v0.2.217/kittycad-cli.tar.gz"
  sha256 "c81cc9f3712c6a52525157886b7026b7d74a61cfed04d931522879ce4b8c8e6f"


  # specify the target architectures for the binary files
  bottle do
    sha256 cellar: :any_skip_relocation, x86_64_darwin:  "ece3e9928d08093338f5ce71f85314af4d2a9be3a4f8661517d3bc48d8ed9108"
    sha256 cellar: :any_skip_relocation, aarch64_darwin: "64e5959c019316a8fdf0d2127331ad494acb87f7057073c8c99c750313e6ac58"
    sha256 cellar: :any_skip_relocation, x86_64_linux:   "068535fe36932a75f0b6fbbd3d0317a711de54ac7bb84180c68bb26f9e9428b7"
    sha256 cellar: :any_skip_relocation, aarch64_linux:  "0544b04503ce63cbc3d450485afa2df6ec9e6293f4ed895b7e0f70010329a689"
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
