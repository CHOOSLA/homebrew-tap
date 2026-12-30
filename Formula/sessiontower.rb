class Sessiontower < Formula
  desc "Find, resume and relay AI coding-agent sessions from one terminal list"
  homepage "https://github.com/CHOOSLA/sessiontower"
  version "0.3.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/CHOOSLA/sessiontower/releases/download/v0.3.0/sessiontower-aarch64-apple-darwin.tar.xz"
      sha256 "faf41fe1154a89b85e5138add2a2886a88643e3cc2e3a11a5f08de3618c74a10"
    end
    if Hardware::CPU.intel?
      url "https://github.com/CHOOSLA/sessiontower/releases/download/v0.3.0/sessiontower-x86_64-apple-darwin.tar.xz"
      sha256 "20edd3e79057fc1d1327c8d42bb09825d67de062d5f193ee00c86b16901d9c60"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/CHOOSLA/sessiontower/releases/download/v0.3.0/sessiontower-aarch64-unknown-linux-musl.tar.xz"
      sha256 "8889005bdd2c4fa90aa95d110c94fecc116449622a4bc7f808e2d9f5ac16f45e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/CHOOSLA/sessiontower/releases/download/v0.3.0/sessiontower-x86_64-unknown-linux-musl.tar.xz"
      sha256 "0fd4f9c7718457b481f1423f5bd51928ce8fa9e0b6dcef66b546c652506cb5fc"
    end
  end
  license any_of: ["MIT", "Apache-2.0"]

  BINARY_ALIASES = {
    "aarch64-apple-darwin":               {},
    "aarch64-unknown-linux-gnu":          {},
    "aarch64-unknown-linux-musl-dynamic": {},
    "aarch64-unknown-linux-musl-static":  {},
    "x86_64-apple-darwin":                {},
    "x86_64-pc-windows-gnu":              {},
    "x86_64-unknown-linux-gnu":           {},
    "x86_64-unknown-linux-musl-dynamic":  {},
    "x86_64-unknown-linux-musl-static":   {},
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
      bin.install "sessiontower"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "sessiontower"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "sessiontower"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "sessiontower"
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
