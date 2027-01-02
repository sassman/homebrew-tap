class Diffie < Formula
  desc "Fast diff review tool"
  homepage "https://github.com/sassman/diffie-rs"
  version "0.8.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/sassman/diffie-rs/releases/download/v0.8.0/diffie-aarch64-apple-darwin.tar.xz"
      sha256 "e9f41005859c1cd91b32d77dca0d4dfbad167e305755fa29d1c3ccd0e6c55c80"
    end
    if Hardware::CPU.intel?
      url "https://github.com/sassman/diffie-rs/releases/download/v0.8.0/diffie-x86_64-apple-darwin.tar.xz"
      sha256 "2cfa8e66397ed7459cce3f9f3ba38c3787b3ff9fd6627cf842bd3dfc7baaa3ed"
    end
  end
  if OS.linux? && Hardware::CPU.intel?
    url "https://github.com/sassman/diffie-rs/releases/download/v0.8.0/diffie-x86_64-unknown-linux-gnu.tar.xz"
    sha256 "d07102933a1e6f7e7f62d04ae646d961efffbc8ef339c5b1f14d6617b1dd668d"
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":     {},
    "x86_64-apple-darwin":      {},
    "x86_64-pc-windows-gnu":    {},
    "x86_64-unknown-linux-gnu": {},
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
      bin.install "diffie"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "diffie"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "diffie"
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
