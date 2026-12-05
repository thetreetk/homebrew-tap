class UrProled < Formula
  desc "Adds touch to your Mac for the LG Smart Monitor Swing touchscreen"
  homepage "https://github.com/thetreetk/UR-PROLED"
  url "https://github.com/thetreetk/UR-PROLED/releases/download/v1.2.1/ur-proled-1.2.1-macos.tar.gz"
  sha256 "9f6483aa939710190e11bb4bd4afbb5836067e34d81b1d432093de451b3b0a37"
  license "MIT"

  bottle do
    root_url "https://github.com/thetreetk/UR-PROLED/releases/download/v1.2.1"
    sha256 cellar: :any_skip_relocation, all: "4c7dd6e1cd954f3b5d4ec3cb2d254b5a8f000f8fcea17c62902cba85dcef5e53"
  end

  depends_on macos: :ventura

  def install
    bin.install "ur-proled"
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
