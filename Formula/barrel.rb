class Barrel < Formula
  desc "Register and track desktop app releases with Barrel."
  homepage "https://barrel.codes"
  version "0.1.0-beta.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/barrelsystems/cli/releases/download/v0.1.0-beta.1/barrel-cli-aarch64-apple-darwin.tar.gz"
      sha256 "76ab15bad2d48e53086f9b23b992b40a11cc17591c8ed2aad437b0d40974bae0"
    end
    if Hardware::CPU.intel?
      url "https://github.com/barrelsystems/cli/releases/download/v0.1.0-beta.1/barrel-cli-x86_64-apple-darwin.tar.gz"
      sha256 "10f934e2cdcffd83ab8f8668a315c9f525d645c5b66f592063f0c3c8f9255d43"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/barrelsystems/cli/releases/download/v0.1.0-beta.1/barrel-cli-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "657bdc1d5fa556cf5c60ea372f89d2bbf66df6e8e46a79d17b5b4fe3bb1d8bd4"
    end
    if Hardware::CPU.intel?
      url "https://github.com/barrelsystems/cli/releases/download/v0.1.0-beta.1/barrel-cli-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c5ee587b63254f1bfa7b8a16d2068ae2ba7f18bce7198975f9b6b4e115d54709"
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
