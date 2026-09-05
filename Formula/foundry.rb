class Foundry < Formula
  desc "CLI for managing AI agent workspaces using git worktrees and terminal automation"
  homepage "https://github.com/xiphux/foundry"
  version "0.6.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/xiphux/foundry/releases/download/v0.6.1/foundry-aarch64-apple-darwin.tar.xz"
      sha256 "6f045af8c06ce6bd9202e1af06648cdd8e97e4e7364125377b02bb02c2cfc93c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/xiphux/foundry/releases/download/v0.6.1/foundry-x86_64-apple-darwin.tar.xz"
      sha256 "5ce1dc47782473f99603cba496d2dd976590461198a3a15cc4435360c8a6c0b5"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/xiphux/foundry/releases/download/v0.6.1/foundry-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "d8f6927f0efed75cdbff5f626ee0571220a41ec1e78d345669ec964b132bf21d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/xiphux/foundry/releases/download/v0.6.1/foundry-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "117a888325503720bb99241b4d7233c67d3baeb42b628f721e2f5bd39659035e"
    end
  end
  license "GPL-3.0-only"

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
      bin.install "foundry"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "foundry"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "foundry"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "foundry"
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
