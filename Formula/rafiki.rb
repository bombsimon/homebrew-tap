class Rafiki < Formula
  desc "Formatter, linter and language server for the Monkey C language"
  homepage "https://bombsimon.github.io/rafiki/"
  version "0.4.4"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/bombsimon/rafiki/releases/download/0.4.4/rafiki-aarch64-apple-darwin.tar.xz"
      sha256 "bf4d2caa98cd8edef114f3145e2a76dd6ed0c63838c516d35bb0d2ee39db18d3"
    end
    if Hardware::CPU.intel?
      url "https://github.com/bombsimon/rafiki/releases/download/0.4.4/rafiki-x86_64-apple-darwin.tar.xz"
      sha256 "df6ff838f3dc2f7116cd7437cd540489014be6b10bf80398a89af5bd85ae6dcb"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/bombsimon/rafiki/releases/download/0.4.4/rafiki-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "a5c015699b50d442e069363d29e789d379e60159c1b91ebd70c3b4eb949b17aa"
    end
    if Hardware::CPU.intel?
      url "https://github.com/bombsimon/rafiki/releases/download/0.4.4/rafiki-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "a88794d0f682c01169a79f50b8b7257b7f29ed17863eba4eaf2107c5ef8df9a2"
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
