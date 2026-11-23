class Diffie < Formula
  desc "Fast diff review tool"
  homepage "https://github.com/sassman/diffie-rs"
  version "0.4.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/sassman/diffie-rs/releases/download/v0.4.0/diffie-aarch64-apple-darwin.tar.xz"
      sha256 "be793c14cc733fd0e62635bd28dbd6c5bb02b0a6b758104b528200717ca2dcc6"
    end
    if Hardware::CPU.intel?
      url "https://github.com/sassman/diffie-rs/releases/download/v0.4.0/diffie-x86_64-apple-darwin.tar.xz"
      sha256 "43a5e8c7cbeac784b64add88fd352cb1bda26e2310afd98b7d9228555deaa12a"
    end
  end
  if OS.linux? && Hardware::CPU.intel?
    url "https://github.com/sassman/diffie-rs/releases/download/v0.4.0/diffie-x86_64-unknown-linux-gnu.tar.xz"
    sha256 "3153d85b7effe0a510eb57b03f1647714411a6b697e034e8b507ce67afaa7953"
  end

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
