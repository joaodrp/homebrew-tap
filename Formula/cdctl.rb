class Cdctl < Formula
  desc "CLI for the Control D REST API (not the ctrld DNS daemon)"
  homepage "https://github.com/joaodrp/controld-cli"
  version "0.4.3"
  if OS.mac?
    url "https://github.com/joaodrp/controld-cli/releases/download/v0.4.3/controld-cli-x86_64-apple-darwin.tar.xz"
    sha256 "9269fd54f0871e8c897665c2ee69e29e370f12f8d22b0b2085fbaf67e7db1562"
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/joaodrp/controld-cli/releases/download/v0.4.3/controld-cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "9289603140dfe61b9963b29fa2f7d2aa93ee322881dd3c12123ef50762059fb6"
    end
    if Hardware::CPU.intel?
      url "https://github.com/joaodrp/controld-cli/releases/download/v0.4.3/controld-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "45346c1e7c2e00a7be580eaf84df8f87845933bd5a4d8ba876fc8e7cb54bd7bc"
    end
  end
  license any_of: ["MIT", "Apache-2.0"]

  BINARY_ALIASES = {
    "aarch64-apple-darwin": {},
    "aarch64-unknown-linux-gnu": {},
    "aarch64-unknown-linux-musl-dynamic": {},
    "aarch64-unknown-linux-musl-static": {},
    "x86_64-apple-darwin": {},
    "x86_64-pc-windows-gnu": {},
    "x86_64-unknown-linux-gnu": {},
    "x86_64-unknown-linux-musl-dynamic": {},
    "x86_64-unknown-linux-musl-static": {}
  }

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
      bin.install "cdctl"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "cdctl"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "cdctl"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "cdctl"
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
