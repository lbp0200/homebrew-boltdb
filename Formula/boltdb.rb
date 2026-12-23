class Boltdb < Formula
  desc "Redis-compatible disk-persistent key-value database"
  homepage "https://github.com/lbp0200/BoltDB"
  version "8.63.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lbp0200/BoltDB/releases/download/v8.63.0/boltDB-v8.63.0-darwin-arm64"
      sha256 "4ffd92366e45c37a773bc99fe1e4e252596e46192b1dc3766dc75e8ae3e1a0bd"
    else
      url "https://github.com/lbp0200/BoltDB/releases/download/v8.63.0/boltDB-v8.63.0-darwin-amd64"
      sha256 "3e428bf01b748b81d7c1583804d8d3e8e03e8e689d493aada5564b85d3d08fd6"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/lbp0200/BoltDB/releases/download/v8.63.0/boltDB-v8.63.0-linux-arm64"
      sha256 "6f5e385891c3019daf15a3c19b588e3a294848b3e12125c4cb211d087d96d49e"
    else
      url "https://github.com/lbp0200/BoltDB/releases/download/v8.63.0/boltDB-v8.63.0-linux-amd64"
      sha256 "f27c3e7475b118574666e04329d4565b5085f34e94cbff0b284f94f3bf72d0c8"
    end
  end

  def install
    arch = Hardware::CPU.arm? ? "arm64" : "amd64"
    os = OS.mac? ? "darwin" : "linux"
    bin.install "boltDB-v#{version}-#{os}-#{arch}" => "boltdb"
    (bin/"boltdb-run").write <<~EOS
      #!/bin/bash
    dir = OS.mac? ? "${HOME}/Library/Application Support/boltdb" : "${HOME}/.local/share/boltdb"
      exec "#{bin}/boltdb" -dir "#{dir}" -skip-startup-cleanup
    EOS
    chmod "+x", bin/"boltdb-run"
  end

  service do
    run bin/"boltdb-run"
    keep_alive true
    working_dir Dir.home + (OS.mac? ? "/Library/Application Support/boltdb" : "/.local/share/boltdb")
  end

  test do
    assert_predicate bin/"boltdb", :exist?
  end
end
