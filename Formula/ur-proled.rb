class UrProled < Formula
  desc "Adds touch to your Mac for the LG Smart Monitor Swing touchscreen"
  homepage "https://github.com/thetreetk/UR-PROLED"
  url "https://github.com/thetreetk/UR-PROLED/archive/refs/tags/v1.1.0.tar.gz"
  sha256 "bb5d18a5f2aa821782c934d8b521ef0d341ee31abf127cd152597109722536aa"
  license "MIT"

  depends_on :macos
  uses_from_macos "swift" => :build

  def install
    system "swift", "build", "--disable-sandbox", "-c", "release"
    bin.install ".build/release/ur-proled"
  end

  service do
    run [opt_bin/"ur-proled"]
    keep_alive true
    process_type :interactive
    log_path var/"log/ur-proled.log"
    error_log_path var/"log/ur-proled.log"
  end

  def caveats
    <<~EOS
      Connect the monitor with one USB-C cable that carries video, then start UR-PROLED:
        brew services start ur-proled

      Allow "ur-proled" under System Settings > Privacy & Security for both
      Accessibility and Input Monitoring, then restart it:
        brew services restart ur-proled

      macOS asks for these permissions again after each upgrade.
    EOS
  end

  test do
    assert_match "ur-proled #{version}", shell_output("#{bin}/ur-proled --version")
  end
end
