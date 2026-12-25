class Boltdb < Formula
  desc "Redis-compatible disk-persistent key-value database"
  homepage "https://github.com/lbp0200/BoltDB"
  version "8.64.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lbp0200/BoltDB/releases/download/v8.64.0/boltDB-v8.64.0-darwin-arm64"
      sha256 "ed9e37aae05a2262e336c9e4a092822c6d0c4600ca192824997ca0c38169490d"
    else
      url "https://github.com/lbp0200/BoltDB/releases/download/v8.64.0/boltDB-v8.64.0-darwin-amd64"
      sha256 "549dcf99a29468cf7c57edda72dc5346024780382cbffbda101e669133a0f079"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/lbp0200/BoltDB/releases/download/v8.64.0/boltDB-v8.64.0-linux-arm64"
      sha256 "6b45561a669cd82cb39340b4693e76bc7cf610f3a6a7f3f038d16b94fb580f22"
    else
      url "https://github.com/lbp0200/BoltDB/releases/download/v8.64.0/boltDB-v8.64.0-linux-amd64"
      sha256 "ab6110902fb836aa28f6ae65c660ee9fe5fabf8aa143dcce475d8d2d76f5ef33"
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
