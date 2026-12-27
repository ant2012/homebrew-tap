class Clamshellctl < Formula
  desc "Keep a MacBook running with its lid closed on AC power"
  homepage "https://github.com/ant2012/clamshellctl"
  url "https://github.com/ant2012/clamshellctl/archive/refs/tags/v0.2.1.tar.gz"
  sha256 "04c44aaaeecbb4312568ac9e84549fa62a358bb2bf52d237c6a213e1fca64c85"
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
        sudo clamshellctl enable

      Before uninstalling, stop it and remove its files:
        sudo clamshellctl disable
        sudo rm /Library/PrivilegedHelperTools/clamshellctl
    EOS
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/clamshellctl --version").strip
    assert_match "Sleep:", shell_output("#{bin}/clamshellctl status")
  end
end
