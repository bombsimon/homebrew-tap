class Rafiki < Formula
  desc "Formatter, linter and language server for the Monkey C language"
  homepage "https://bombsimon.github.io/monkey-c-rs/"
  version "0.4.2"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/bombsimon/monkey-c-rs/releases/download/0.4.2/rafiki-aarch64-apple-darwin.tar.xz"
      sha256 "890b0211eb697497cdb84a2ff3c644f4150b79c256379d1766d889441fe5fc8d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/bombsimon/monkey-c-rs/releases/download/0.4.2/rafiki-x86_64-apple-darwin.tar.xz"
      sha256 "c91b817f5da68f89d206ebe99e3cb1f9e687effcb964302cc5f247649d7668f8"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/bombsimon/monkey-c-rs/releases/download/0.4.2/rafiki-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "be5561472b3ac40e29b97577dae443178dd61291a40cb528bbc79bb808d02bdd"
    end
    if Hardware::CPU.intel?
      url "https://github.com/bombsimon/monkey-c-rs/releases/download/0.4.2/rafiki-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "af5148b319aa5d9e4c77966cd84ce05d0af7cddf93529a94ba6c648fc83f4f11"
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
