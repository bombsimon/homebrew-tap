class Rafiki < Formula
  desc "Formatter, linter and language server for the Monkey C language"
  homepage "https://bombsimon.github.io/monkey-c-rs/"
  version "0.3.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/bombsimon/monkey-c-rs/releases/download/0.3.1/rafiki-aarch64-apple-darwin.tar.xz"
      sha256 "4f94269cdfd106ae32eb247cd211c200f37471d4c94d40b41fbfd0d03a4e7de5"
    end
    if Hardware::CPU.intel?
      url "https://github.com/bombsimon/monkey-c-rs/releases/download/0.3.1/rafiki-x86_64-apple-darwin.tar.xz"
      sha256 "0e384607f596e1858f5c652293408c93265da3783ff910858efa592916563084"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/bombsimon/monkey-c-rs/releases/download/0.3.1/rafiki-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "39c359133de5ee52bc4b4f985108c680c33b1dd3f67abe233622a8b4740327cc"
    end
    if Hardware::CPU.intel?
      url "https://github.com/bombsimon/monkey-c-rs/releases/download/0.3.1/rafiki-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "3d1dfffe1dbf20caae294aa413c1dedf101c89c5102f31cb7dba6e0cb16daeb4"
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
