class Sessiontower < Formula
  desc "Find, resume and relay AI coding-agent sessions from one terminal list"
  homepage "https://github.com/CHOOSLA/sessiontower"
  version "0.2.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/CHOOSLA/sessiontower/releases/download/v0.2.0/sessiontower-aarch64-apple-darwin.tar.xz"
      sha256 "7e867ae5edc2d7a5da913dca513122a23cff83e3ced68b58dfeedcdf2453ba69"
    end
    if Hardware::CPU.intel?
      url "https://github.com/CHOOSLA/sessiontower/releases/download/v0.2.0/sessiontower-x86_64-apple-darwin.tar.xz"
      sha256 "0e6e14baf75e903d8ea2c69293b47f67f618cfaf85a5c1f663fcabd887672eef"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/CHOOSLA/sessiontower/releases/download/v0.2.0/sessiontower-aarch64-unknown-linux-musl.tar.xz"
      sha256 "3c57402d4a7f353f77c97eff83231e65c7ab8a2214a9256b5466e8ab48714e1d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/CHOOSLA/sessiontower/releases/download/v0.2.0/sessiontower-x86_64-unknown-linux-musl.tar.xz"
      sha256 "28ba5c89d1570d7fe4286b0d4195566020b8b3d9e3a5447349861bf7223278da"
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
