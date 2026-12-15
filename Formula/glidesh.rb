class Glidesh < Formula
  desc "Fast, stateless, SSH-only infrastructure automation"
  homepage "https://glidesh.netlify.app"
  version "2.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/alessiopcc/glidesh/releases/download/v2.2.0/glidesh-v2.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "c24af0c963a519e7bfdfdc83ad9f3ca26d00f8b1eca9d4fef7ada24a5760926b"
    end
    on_intel do
      url "https://github.com/alessiopcc/glidesh/releases/download/v2.2.0/glidesh-v2.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "cdb75e6818d3e39a59f6cf00ca5fd41b78a58ae05f1d0eaa484e6a089d1f968e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/alessiopcc/glidesh/releases/download/v2.2.0/glidesh-v2.2.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "9e082bf5e23d6dcdf9d00cfa154a75dd3d3dbd937e57c23a47cfdc57b0160273"
    end
    on_intel do
      url "https://github.com/alessiopcc/glidesh/releases/download/v2.2.0/glidesh-v2.2.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ddc882ac17c60874937c57e888a0c1e1d38dd7c6379932be49149bebae7fe1fd"
    end
  end

  def install
    bin.install "glidesh"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/glidesh --version")
  end
end
