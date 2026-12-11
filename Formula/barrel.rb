class Barrel < Formula
  desc "Register and track desktop app releases with Barrel."
  homepage "https://barrel.codes"
  version "0.1.0-beta.2"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/barrelsystems/cli/releases/download/v0.1.0-beta.2/barrel-cli-aarch64-apple-darwin.tar.gz"
      sha256 "1acd5d849ff5f5307e48b39d34cfcb34066f2eb7920bfdfd94b6fde2d7dba9a5"
    end
    if Hardware::CPU.intel?
      url "https://github.com/barrelsystems/cli/releases/download/v0.1.0-beta.2/barrel-cli-x86_64-apple-darwin.tar.gz"
      sha256 "24e7b9b1506f1eccd09e65ca8535a6a94102300f277cda53844fe8648cd594c6"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/barrelsystems/cli/releases/download/v0.1.0-beta.2/barrel-cli-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ce24569df5296db4a02cb1560da5e11555bc3d7769246a4e1526336a1fed0497"
    end
    if Hardware::CPU.intel?
      url "https://github.com/barrelsystems/cli/releases/download/v0.1.0-beta.2/barrel-cli-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1446379ce2a77603f1799f99d8af084d8e84a9abe8eb60cdaeebe6838d3864a6"
    end
  end
  license "Apache-2.0"

  BINARY_ALIASES = {
    "aarch64-apple-darwin": {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin": {},
    "x86_64-pc-windows-gnu": {},
    "x86_64-unknown-linux-gnu": {}
  }

  def target_triple
    cpu = Hardware::CPU.arm? ? "aarch64" : "x86_64"
    os = OS.mac? ? "apple-darwin" : "unknown-linux-gnu"

    "#{cpu}-#{os}"
  end

  def install_binary_aliases!
    BINARY_ALIASES[target_triple.to_sym].each do |source, dests|
      dests.each do |dest|
        bin.install_symlink bin/source.to_s => dest
      end
    end
  end

  def install
    if OS.mac? && Hardware::CPU.arm?
      bin.install "barrel"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "barrel"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "barrel"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "barrel"
    end

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
