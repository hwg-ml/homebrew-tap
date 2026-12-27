class HwgMl < Formula
  desc "HWG course materials, projects and submissions"
  homepage "https://github.com/hwg-ml/cli"
  version "0.2.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/hwg-ml/cli/releases/download/v0.2.0/hwg-ml-aarch64-apple-darwin.tar.xz"
      sha256 "849b5ddd2a875fd47a2942af7785ddf9661e8b07f7e1822c51c523d6ca3dc507"
    end
    if Hardware::CPU.intel?
      url "https://github.com/hwg-ml/cli/releases/download/v0.2.0/hwg-ml-x86_64-apple-darwin.tar.xz"
      sha256 "08187859ee2330cf22abf57d27ecffdbaf7a8e59e866830ce70a7d4db6a8c038"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/hwg-ml/cli/releases/download/v0.2.0/hwg-ml-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "0be92e4652f798c44ebcbf6a1f2036021423f91915873bf64bf990e54304417b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/hwg-ml/cli/releases/download/v0.2.0/hwg-ml-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "1a4563b62aca03489403dec350a204bf2366c8f68d7f701799df96df5b80e5f4"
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
