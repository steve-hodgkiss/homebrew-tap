class FolderIconPicker < Formula
  desc "Finder Quick Action to set folder icons from your icon library or macOSicons.com"
  homepage "https://github.com/steve-hodgkiss/folder-icon-picker"
  url "https://github.com/steve-hodgkiss/folder-icon-picker/archive/refs/tags/v1.3.0.tar.gz"
  sha256 "53b95c888647196dba8ccf2723dd263e3265c82b94033c744114b817b5ff6f59"
  license "MIT"
  head "https://github.com/steve-hodgkiss/folder-icon-picker.git", branch: "main"

  depends_on macos: :ventura

  def install
    system "./build.sh", buildpath/"build"
    prefix.install "build/Set Folder Icon.app"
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
    assert_predicate prefix/"Set Folder Icon.app/Contents/MacOS/FolderIconPicker", :executable?
    (testpath/"Demo").mkpath
    system prefix/"Set Folder Icon.app/Contents/MacOS/FolderIconPicker", "--remove", testpath/"Demo"
  end
end
