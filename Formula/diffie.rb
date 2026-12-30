class Diffie < Formula
  desc "Fast diff review tool"
  homepage "https://github.com/sassman/diffie-rs"
  version "0.6.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/sassman/diffie-rs/releases/download/v0.6.1/diffie-aarch64-apple-darwin.tar.xz"
      sha256 "11894d72de5cd9546a5d57b8e6d8318ed67dcec0ae6086198e0bf1dbbb65bc60"
    end
    if Hardware::CPU.intel?
      url "https://github.com/sassman/diffie-rs/releases/download/v0.6.1/diffie-x86_64-apple-darwin.tar.xz"
      sha256 "0d1c9de65050af4aa162bc03a363c3f773aec73b68e99db12b81b91537b3c690"
    end
  end
  if OS.linux? && Hardware::CPU.intel?
    url "https://github.com/sassman/diffie-rs/releases/download/v0.6.1/diffie-x86_64-unknown-linux-gnu.tar.xz"
    sha256 "9921d79042fed2754a00bb7f9dbc01ee50cc834290148deec6a6c7f01c9c1823"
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
