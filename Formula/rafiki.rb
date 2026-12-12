class Rafiki < Formula
  desc "Formatter, linter and language server for the Monkey C language"
  homepage "https://bombsimon.github.io/monkey-c-rs/"
  version "0.4.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/bombsimon/monkey-c-rs/releases/download/0.4.0/rafiki-aarch64-apple-darwin.tar.xz"
      sha256 "1c5c430c66589aea2a50512d8e41930212421f802e375b6544b0d631443c9162"
    end
    if Hardware::CPU.intel?
      url "https://github.com/bombsimon/monkey-c-rs/releases/download/0.4.0/rafiki-x86_64-apple-darwin.tar.xz"
      sha256 "a128bc1bddcce4bdb72190b102742d32d4965334d41214e4e53d5a9f4fa7c4b2"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/bombsimon/monkey-c-rs/releases/download/0.4.0/rafiki-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "98a67256c8c050af660436e6cdf815eccf6def90066a113972b8f028bf6dce25"
    end
    if Hardware::CPU.intel?
      url "https://github.com/bombsimon/monkey-c-rs/releases/download/0.4.0/rafiki-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "81c5a528c5e9eb4f940a72edab5ccf3759091deb449a80cc8627c5f9f94e80b9"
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
