class Boltdb < Formula
  desc "Redis-compatible disk-persistent key-value database"
  homepage "https://github.com/lbp0200/BoltDB"
  version "8.66.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lbp0200/BoltDB/releases/download/v8.66.0/boltDB-v8.66.0-darwin-arm64"
      sha256 "50945d30f6b93cecf86a256548654ae8bf939367d0a5c57376097ea6a16ee9cb"
    else
      url "https://github.com/lbp0200/BoltDB/releases/download/v8.66.0/boltDB-v8.66.0-darwin-amd64"
      sha256 "82c144b1c240f279b1d80d2fd3f6985905130c2fb49f8e6ce205dd41388a88ac"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/lbp0200/BoltDB/releases/download/v8.66.0/boltDB-v8.66.0-linux-arm64"
      sha256 "a66e83eb2c94cbdb4786569ce85d6c516012b2c65b5be0f911e164672e22baf1"
    else
      url "https://github.com/lbp0200/BoltDB/releases/download/v8.66.0/boltDB-v8.66.0-linux-amd64"
      sha256 "b9857e9a2b16e71c8d974aa8cf2f2079eb93867a9cd8c100b99f44ffdaaa88f5"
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
