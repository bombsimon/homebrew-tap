class Rafiki < Formula
  desc "Formatter, linter and language server for the Monkey C language"
  homepage "https://bombsimon.github.io/rafiki/"
  version "0.4.3"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/bombsimon/rafiki/releases/download/0.4.3/rafiki-aarch64-apple-darwin.tar.xz"
      sha256 "7c2a28a26502f444ff30bf26f269dd8b7e258ebec4c6f86996d1bfed4c80bfcb"
    end
    if Hardware::CPU.intel?
      url "https://github.com/bombsimon/rafiki/releases/download/0.4.3/rafiki-x86_64-apple-darwin.tar.xz"
      sha256 "9c7d2ae62725887a3b277bab3520a8a9b8de1c25d735761def48b6a1269c1138"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/bombsimon/rafiki/releases/download/0.4.3/rafiki-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "38308f18facf27f75ce79c95e86160bed028779b3e3c46568b9b1a67e1d94c33"
    end
    if Hardware::CPU.intel?
      url "https://github.com/bombsimon/rafiki/releases/download/0.4.3/rafiki-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "976b750b3aea29950d3aeae6801bc069d605d7ef4c5b3f0a52bd62286b24670c"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin":       {},
    "x86_64-pc-windows-gnu":     {},
    "x86_64-unknown-linux-gnu":  {},
  }.freeze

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
      bin.install "rafiki"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "rafiki"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "rafiki"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "rafiki"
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
