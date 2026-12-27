class HwgMl < Formula
  desc "HWG course materials, projects and submissions"
  homepage "https://github.com/hwg-ml/cli"
  version "0.2.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/hwg-ml/cli/releases/download/v0.2.1/hwg-ml-aarch64-apple-darwin.tar.xz"
      sha256 "a713b21177a76999af603d6d5ef283b07b41be1b8577eddfb71d906bd21b13fa"
    end
    if Hardware::CPU.intel?
      url "https://github.com/hwg-ml/cli/releases/download/v0.2.1/hwg-ml-x86_64-apple-darwin.tar.xz"
      sha256 "7c70a4eb4c09227f0519a85848d86400e05a478420fdc00d8fdd83773c5807ec"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/hwg-ml/cli/releases/download/v0.2.1/hwg-ml-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "7d151daa9cca141bf4414cd7de81a90166984af975de703045d4867e2fe61cc5"
    end
    if Hardware::CPU.intel?
      url "https://github.com/hwg-ml/cli/releases/download/v0.2.1/hwg-ml-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "a9b4631f65ffd3705eeed2c25c48c27f7d1a3e9137b098ed0de569d723e33d86"
    end
  end

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-pc-windows-gnu":    {},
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
      bin.install "hwg-ml"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "hwg-ml"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "hwg-ml"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "hwg-ml"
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
