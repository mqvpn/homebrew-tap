class Mqvpn < Formula
  desc "Multipath VPN using MASQUE CONNECT-IP (RFC 9484) and Multipath QUIC"
  homepage "https://github.com/mqvpn/mqvpn"
  version "0.25.0"
  url "https://github.com/mqvpn/mqvpn/releases/download/v#{version}/mqvpn_#{version}_darwin_arm64.tar.gz"
  sha256 "cadc0bc24146e5fc644b8c90961aa429e71d1f78d3eb647f617d01deb3cee37f"
  license "Apache-2.0"

  depends_on :macos
  depends_on arch: :arm64

  livecheck do
    url :stable
    strategy :github_latest
  end

  def install
    bin.install "mqvpn", "mqvpnctl"
    doc.install "README.txt", "client.conf.example"
    # Templates for the background service; README.txt has the setup steps.
    pkgshare.install "desktop.conf", "dev.mp0rta.mqvpn.client.plist"
    prefix.install "LICENSE", "NOTICE", "third-party"
  end

  def caveats
    <<~EOS
      mqvpn needs root to create the utun interface:
        sudo mqvpn --mode client --server HOST:443 --auth-key KEY

      An example client config is installed at:
        #{doc}/client.conf.example
    EOS
  end

  test do
    assert_match "mqvpn #{version}", shell_output("#{bin}/mqvpn --version")
  end
end
