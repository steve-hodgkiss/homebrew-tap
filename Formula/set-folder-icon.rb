class SetFolderIcon < Formula
  desc "Finder Quick Action to set folder icons from your icon library or macOSicons.com"
  homepage "https://github.com/steve-hodgkiss/set-folder-icon"
  url "https://github.com/steve-hodgkiss/set-folder-icon/archive/refs/tags/v2.0.0.tar.gz"
  sha256 "0000000000000000000000000000000000000000000000000000000000000000"
  license "MIT"
  head "https://github.com/steve-hodgkiss/set-folder-icon.git", branch: "main"

  depends_on macos: :ventura

  def install
    system "./build.sh", buildpath/"build"
    # In a .noindex folder so Spotlight lists only the copy setup makes in ~/Applications.
    (prefix/"app.noindex").install "build/Set Folder Icon.app"
    prefix.install "Set Folder Icon.workflow"
    inreplace "set-folder-icon", "@@SHARE@@", opt_prefix.to_s
    bin.install "set-folder-icon"
    bin.install "folder-icon-picker" # the command's old name, kept for now
  end

  def caveats
    <<~EOS
      To copy the app to ~/Applications and add the "Set Folder Icon…" Quick Action to Finder, run:
        set-folder-icon setup

      Run it again after each `brew upgrade` to update your copy.
      Then right-click a folder → Quick Actions → Set Folder Icon…
      Before `brew uninstall`, run `set-folder-icon unsetup` to remove them again.
    EOS
  end

  test do
    assert_match "setup", shell_output("#{bin}/set-folder-icon --help")
    assert_match "setup", shell_output("#{bin}/folder-icon-picker --help 2>&1")
    assert_predicate prefix/"app.noindex/Set Folder Icon.app/Contents/MacOS/SetFolderIcon", :executable?
    (testpath/"Demo").mkpath
    system prefix/"app.noindex/Set Folder Icon.app/Contents/MacOS/SetFolderIcon", "--remove", testpath/"Demo"
  end
end
