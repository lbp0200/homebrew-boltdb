class Boltdb < Formula
  desc "Redis-compatible key-value database with 100TB storage"
  homepage "https://github.com/lbp0200/BoltDB"
  version "8.62.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lbp0200/BoltDB/releases/download/v8.62.0/boltDB-v8.62.0-darwin-arm64"
      sha256 "43ffc49e0af23764b8305e507271af8f27325dadf1448a0c3f1d1ce357650302"
    else
      url "https://github.com/lbp0200/BoltDB/releases/download/v8.62.0/boltDB-v8.62.0-darwin-amd64"
      sha256 "120516aaf2d4fbaf8ad5d1e885db4a5ce3a2c30f63b9b1876c7ff868a526a2ca"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/lbp0200/BoltDB/releases/download/v8.62.0/boltDB-v8.62.0-linux-arm64"
      sha256 "65546e75360acf91e190b433a399e8dc596e5599ef4d710cefdd40442c5acf0f"
    else
      url "https://github.com/lbp0200/BoltDB/releases/download/v8.62.0/boltDB-v8.62.0-linux-amd64"
      sha256 "d5ce5ec623503a15615520d18e68db5fd4511687f2c99c6c02c1ff194fdf5bab"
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
