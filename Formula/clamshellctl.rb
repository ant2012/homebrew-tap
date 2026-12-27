class Clamshellctl < Formula
  desc "Keep a MacBook running with its lid closed on AC power"
  homepage "https://github.com/ant2012/clamshellctl"
  url "https://github.com/ant2012/clamshellctl/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "c1cc79265a8e4592d52b4015967a5abc4f3d69653c9c128290c76394e968e9c2"
  license "MIT"

  depends_on arch: :arm64
  depends_on macos: :golden_gate

  uses_from_macos "swift" => :build

  def install
    system "swift", "build", "--disable-sandbox", "-c", "release"
    bin.install ".build/release/clamshellctl"
  end

  def caveats
    <<~EOS
      To start the daemon, or to update it after an upgrade, run:
        sudo #{opt_bin}/clamshellctl enable

      Before uninstalling, stop it and remove its files:
        sudo #{opt_bin}/clamshellctl disable
        sudo rm /usr/local/bin/clamshellctl /Library/PrivilegedHelperTools/clamshellctl
    EOS
  end

  test do
    assert_match "Sleep:", shell_output("#{bin}/clamshellctl status")
  end
end
