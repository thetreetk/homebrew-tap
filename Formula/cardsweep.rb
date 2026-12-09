class Cardsweep < Formula
  desc "Menu bar app that removes macOS hidden files from an SD card, then ejects it"
  homepage "https://github.com/thetreetk/cardsweep"
  url "https://github.com/thetreetk/cardsweep/releases/download/v1.1.1/cardsweep-1.1.1-macos.tar.gz"
  sha256 "81cae5e227a49612e8c5f621d5e23e1a904ca64756f7bb5d1239f66202568bde"
  license "MIT"

  depends_on arch: :arm64
  depends_on macos: :ventura

  def install
    # The tarball holds one folder, CardSweep.app, so Homebrew unpacks straight into it (Contents/ is here).
    (prefix/"CardSweep.app").install Dir["*"]
    bin.install_symlink prefix/"CardSweep.app/Contents/MacOS/cardsweep"
  end

  service do
    run [opt_prefix/"CardSweep.app/Contents/MacOS/cardsweep"]
    keep_alive successful_exit: false
    process_type :interactive
  end

  def caveats
    <<~EOS
      Start CardSweep now and at every login (an SD card icon appears in the menu bar):
        brew services start cardsweep

      The first time, click Allow when macOS asks about files on a removable volume.
    EOS
  end

  test do
    assert_match "cardsweep #{version}", shell_output("#{bin}/cardsweep --version")
    (testpath/"card/sub").mkpath
    (testpath/"card/.DS_Store").write "x"
    (testpath/"card/sub/._a").write "x"
    (testpath/"card/update_file.tar").write "keep"
    system bin/"cardsweep", "--clean", testpath/"card"
    refute_path_exists testpath/"card/.DS_Store"
    refute_path_exists testpath/"card/sub/._a"
    assert_path_exists testpath/"card/update_file.tar"
  end
end
