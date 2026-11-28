class UrProled < Formula
  desc "Adds touch to your Mac for the LG Smart Monitor Swing touchscreen"
  homepage "https://github.com/thetreetk/UR-PROLED"
  url "https://github.com/thetreetk/UR-PROLED/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "367b8c13b83482034278c05664a75ddb30b0d7bbd11440b1a5bd39023bf5785c"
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
    assert_match "target:", shell_output("#{bin}/ur-proled --list")
  end
end
