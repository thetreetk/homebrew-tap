class UrProled < Formula
  desc "Adds touch to your Mac for the LG Smart Monitor Swing touchscreen"
  homepage "https://github.com/thetreetk/UR-PROLED"
  url "https://github.com/thetreetk/UR-PROLED/archive/refs/tags/v1.2.0.tar.gz"
  sha256 "829fea5ca431834d7d743c7a30c26ab2d2f4977411df1f6fec78d1b953c4dc36"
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

      Change gestures and shortcuts any time (saving applies it straight away):
        ur-proled --settings
    EOS
  end

  test do
    assert_match "ur-proled #{version}", shell_output("#{bin}/ur-proled --version")
  end
end
