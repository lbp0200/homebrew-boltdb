class Boltdb < Formula
  desc "Redis-compatible key-value database with 100TB storage"
  homepage "https://github.com/lbp0200/BoltDB"
  version "8.61.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lbp0200/BoltDB/releases/download/v8.61.0/boltDB-v8.61.0-darwin-arm64"
      sha256 "a30307f81c4f8333464b9e5fbb988eefada82f9ca7b3e46026a8bb13e8e347f0"
    else
      url "https://github.com/lbp0200/BoltDB/releases/download/v8.61.0/boltDB-v8.61.0-darwin-amd64"
      sha256 "5c720ecd1ce44de66658c69b1abfaef6d43f07bedde09324afd802c67dd09cdc"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/lbp0200/BoltDB/releases/download/v8.61.0/boltDB-v8.61.0-linux-arm64"
      sha256 "4ea17645c87281b6728e1b368fc3232cd5bc0746c6425b94adbd299695c71db2"
    else
      url "https://github.com/lbp0200/BoltDB/releases/download/v8.61.0/boltDB-v8.61.0-linux-amd64"
      sha256 "3ad92680e19f24c6aef8c60c352dcc4f682d1adbb7d03fa58f004796312777cd"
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
