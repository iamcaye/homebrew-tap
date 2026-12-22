class Puntoenv < Formula
  desc "puntoenv command-line interface"
  homepage "https://puntoenv.com"
  version "0.1.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/iamcaye/puntoenv-releases/releases/download/v0.1.0/puntoenv-cli-aarch64-apple-darwin.tar.xz"
      sha256 "f98d8ba5783f4fd60d6b85bd96e9bdb5af1c17b30c5160c632e8c4332a839240"
    end
    if Hardware::CPU.intel?
      url "https://github.com/iamcaye/puntoenv-releases/releases/download/v0.1.0/puntoenv-cli-x86_64-apple-darwin.tar.xz"
      sha256 "07d1927f63fa26913591dbb30f67f4b9a056767a752c550c01c636a37a07edd3"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/iamcaye/puntoenv-releases/releases/download/v0.1.0/puntoenv-cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "2f3d80c92ad916f65a5a1310b3e2709ec8aa339a1799603d8e3a343e7317cca4"
    end
    if Hardware::CPU.intel?
      url "https://github.com/iamcaye/puntoenv-releases/releases/download/v0.1.0/puntoenv-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "dee1b7f2ba397669e0b0776578c79842f48ad0073c001c3250f2aae8df7bc2d8"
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
