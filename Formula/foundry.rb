class Foundry < Formula
  desc "CLI for managing AI agent workspaces using git worktrees and terminal automation"
  homepage "https://github.com/xiphux/foundry"
  version "0.7.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/xiphux/foundry/releases/download/v0.7.0/foundry-aarch64-apple-darwin.tar.xz"
      sha256 "32b76a9cafc9daff1b05d5349e068258e58ee9b28e2c1a611bcfd14e8efeb52a"
    end
    if Hardware::CPU.intel?
      url "https://github.com/xiphux/foundry/releases/download/v0.7.0/foundry-x86_64-apple-darwin.tar.xz"
      sha256 "0e634583e49b88b09f04bc1aad60048665055e73d5abc6bdf848c0ab6779c131"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/xiphux/foundry/releases/download/v0.7.0/foundry-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "376999d454d39233daad92ace66730e0dd21f238fb5de645b2e9e26c2a94811d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/xiphux/foundry/releases/download/v0.7.0/foundry-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "8854df715da822a4edd23385a6945c9860c678673be8fd5620cf7d9e08054fcf"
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
