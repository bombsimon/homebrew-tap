class Rafiki < Formula
  desc "Formatter, linter and language server for the Monkey C language"
  homepage "https://bombsimon.github.io/rafiki/"
  version "0.4.5"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/bombsimon/rafiki/releases/download/0.4.5/rafiki-aarch64-apple-darwin.tar.xz"
      sha256 "c43cdb009b23b0ce9a859a13d707cb92e6c7c34374c21826609f4b474f907eae"
    end
    if Hardware::CPU.intel?
      url "https://github.com/bombsimon/rafiki/releases/download/0.4.5/rafiki-x86_64-apple-darwin.tar.xz"
      sha256 "70ae9bd98dd933db877ddea16a21062495b9f437c9d14dedf1ccabf93e39c758"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/bombsimon/rafiki/releases/download/0.4.5/rafiki-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "94d577314b4a483f0939be9f2e934808f773bcfb6249dc926fb8775bcd05e77c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/bombsimon/rafiki/releases/download/0.4.5/rafiki-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "6a61d9c18583f206af5d6b21e7ae870be0695a99b974ba7c1b58ebb29a2ace1c"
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
