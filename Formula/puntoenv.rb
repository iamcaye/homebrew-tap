class Puntoenv < Formula
  desc "puntoenv command-line interface"
  homepage "https://puntoenv.com"
  version "0.2.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/iamcaye/puntoenv-releases/releases/download/v0.2.0/puntoenv-cli-aarch64-apple-darwin.tar.xz"
      sha256 "0eab64e71f12fc52dc767b212602c03d962fd00d08c4b1cf85b297d8d5fdf157"
    end
    if Hardware::CPU.intel?
      url "https://github.com/iamcaye/puntoenv-releases/releases/download/v0.2.0/puntoenv-cli-x86_64-apple-darwin.tar.xz"
      sha256 "a92ad43d8385f208e8c09dc04c6ae187a5597f9a8826ff70bd3c29019e591766"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/iamcaye/puntoenv-releases/releases/download/v0.2.0/puntoenv-cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "982ab21f323f83cccdaf775bf956ae55a8d2f0e4bb467a6d6542f4f9603a983b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/iamcaye/puntoenv-releases/releases/download/v0.2.0/puntoenv-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "522f240e6e38357da4252c4bbf5b9393de87243d2e2001214bea4dfa93962ad9"
    end
  end
  license "UNLICENSED"

  BINARY_ALIASES = {
    "aarch64-apple-darwin": {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin": {},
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
      bin.install "pe", "penv", "puntoenv"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "pe", "penv", "puntoenv"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "pe", "penv", "puntoenv"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "pe", "penv", "puntoenv"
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
