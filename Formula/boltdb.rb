class Boltdb < Formula
  desc "Redis-compatible disk-persistent key-value database"
  homepage "https://github.com/lbp0200/BoltDB"
  version "8.68.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lbp0200/BoltDB/releases/download/v8.68.0/boltDB-v8.68.0-darwin-arm64"
      sha256 "8cfbda26c893e14edececac64eb6c672ca7003c43c6e1509154f780958290a3a"
    else
      url "https://github.com/lbp0200/BoltDB/releases/download/v8.68.0/boltDB-v8.68.0-darwin-amd64"
      sha256 "58424ab5f5a7d3b331cdb2bd2495c1d935727e077f2e843693c0064146085bf2"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/lbp0200/BoltDB/releases/download/v8.68.0/boltDB-v8.68.0-linux-arm64"
      sha256 "b03f564aba1b75f4c764e1a4638108c6d69efb39642415f0b57992235c0d2422"
    else
      url "https://github.com/lbp0200/BoltDB/releases/download/v8.68.0/boltDB-v8.68.0-linux-amd64"
      sha256 "cd6ea102d09c31fcec4e85e138999faec1cfab27d1ce6f783fa8f53f24dcbe45"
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
