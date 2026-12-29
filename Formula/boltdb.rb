class Boltdb < Formula
  desc "Redis-compatible disk-persistent key-value database"
  homepage "https://github.com/lbp0200/BoltDB"
  version "8.67.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lbp0200/BoltDB/releases/download/v8.67.0/boltDB-v8.67.0-darwin-arm64"
      sha256 "4f1dd8feee8f708c760658d5838742c83c41e108eaeab67a62c524befc45d3be"
    else
      url "https://github.com/lbp0200/BoltDB/releases/download/v8.67.0/boltDB-v8.67.0-darwin-amd64"
      sha256 "72833903c3da7e2ec48d14cc2168d1ea0fb5ef55bf6f246c1c24aece2b1c4963"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/lbp0200/BoltDB/releases/download/v8.67.0/boltDB-v8.67.0-linux-arm64"
      sha256 "fd989c6e94a9fdc63f9907c9c2ef3c4ccf7a596f079a9800f3c25357c45d1778"
    else
      url "https://github.com/lbp0200/BoltDB/releases/download/v8.67.0/boltDB-v8.67.0-linux-amd64"
      sha256 "e329931c0494f3f64fc4ba75e8937c21e3ff84e3e17a7e22022e0d12bd82433d"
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
