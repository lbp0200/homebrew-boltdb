class Boltdb < Formula
  desc "Redis-compatible disk-persistent key-value database"
  homepage "https://github.com/lbp0200/BoltDB"
  version "8.65.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lbp0200/BoltDB/releases/download/v8.65.0/boltDB-v8.65.0-darwin-arm64"
      sha256 "8a4028aa982b3dd2dec7a02d56a08dfd0103db5bade8da91a761740ca000e3d7"
    else
      url "https://github.com/lbp0200/BoltDB/releases/download/v8.65.0/boltDB-v8.65.0-darwin-amd64"
      sha256 "85d679fd349b36b436f379a68de88f2f57fe136e49d2515d02e1b719aa3e8645"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/lbp0200/BoltDB/releases/download/v8.65.0/boltDB-v8.65.0-linux-arm64"
      sha256 "c3eb94cdfdf62173026ccde463ac1ae9061d055c7a5de52c1d7146a25269c4a2"
    else
      url "https://github.com/lbp0200/BoltDB/releases/download/v8.65.0/boltDB-v8.65.0-linux-amd64"
      sha256 "e70b8315f80c58c7768cad67d5387c96d0cb41b5ed097be8921e7d3f84c02924"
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
