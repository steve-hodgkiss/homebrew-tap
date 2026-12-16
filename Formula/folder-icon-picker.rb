class FolderIconPicker < Formula
  desc "Finder Quick Action to set folder icons from your icon library or macOSicons.com"
  homepage "https://github.com/steve-hodgkiss/folder-icon-picker"
  url "https://github.com/steve-hodgkiss/folder-icon-picker/archive/refs/tags/v1.2.2.tar.gz"
  sha256 "397c14eebb2a83dcd0cd84b52bd0fe1286a01a558ae17aa02e67b74100bc4627"
  license "MIT"
  head "https://github.com/steve-hodgkiss/folder-icon-picker.git", branch: "main"

  depends_on macos: :ventura

  def install
    system "./build.sh", buildpath/"build"
    prefix.install "build/Folder Icon Picker.app"
    prefix.install "Set Folder Icon.workflow"
    inreplace "folder-icon-picker", "@@SHARE@@", opt_prefix.to_s
    bin.install "folder-icon-picker"
  end

  def caveats
    <<~EOS
      To copy the app to ~/Applications and add the "Set Folder Icon…" Quick Action to Finder, run:
        folder-icon-picker setup

      Run it again after each `brew upgrade` to update your copy.
      Then right-click a folder → Quick Actions → Set Folder Icon…
      Before `brew uninstall`, run `folder-icon-picker unsetup` to remove them again.
    EOS
  end

  test do
    assert_match "setup", shell_output("#{bin}/folder-icon-picker --help")
    assert_predicate prefix/"Folder Icon Picker.app/Contents/MacOS/FolderIconPicker", :executable?
    (testpath/"Demo").mkpath
    system prefix/"Folder Icon Picker.app/Contents/MacOS/FolderIconPicker", "--remove", testpath/"Demo"
  end
end
