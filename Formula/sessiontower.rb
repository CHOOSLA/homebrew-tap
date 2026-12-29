class Sessiontower < Formula
  desc "Find, resume and relay AI coding-agent sessions from one terminal list"
  homepage "https://github.com/CHOOSLA/sessiontower"
  version "0.1.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/CHOOSLA/sessiontower/releases/download/v0.1.0/sessiontower-aarch64-apple-darwin.tar.xz"
      sha256 "d540e326497138f3fad64b3d07e74ca30da134dedada6c11330cdff3a8e17eff"
    end
    if Hardware::CPU.intel?
      url "https://github.com/CHOOSLA/sessiontower/releases/download/v0.1.0/sessiontower-x86_64-apple-darwin.tar.xz"
      sha256 "ef7a930339da01bfc8df0596d0edf3ea148965570c29956bd16adcf625f83660"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/CHOOSLA/sessiontower/releases/download/v0.1.0/sessiontower-aarch64-unknown-linux-musl.tar.xz"
      sha256 "300e9b219703f4b4874106495fd29b5ad528a77f0e7c0facec6e7f0e5e1caa90"
    end
    if Hardware::CPU.intel?
      url "https://github.com/CHOOSLA/sessiontower/releases/download/v0.1.0/sessiontower-x86_64-unknown-linux-musl.tar.xz"
      sha256 "1443abe2819ffcda97e719dc1ccb259cc48ef19fa380663c07ea78f7c300aa5f"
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
