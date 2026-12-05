class Notekeeper < Formula
  desc "Desktop markdown note-taking app that keeps notes as plain files"
  homepage "https://volaka.github.io/notekeeper/"
  url "https://github.com/volaka/notekeeper/releases/download/v0.2.0/Notekeeper-0.2.0-macos-universal.zip"
  sha256 "ee7bd241333a2afc7e4223c0b8f8badbc7f23b2c2bad4ede84155cbaf1ffc641"
  license "MIT"

  depends_on :macos

  def install
    prefix.install "Notekeeper.app"
    (bin/"notekeeper").write <<~SH
      #!/bin/sh
      exec open "#{opt_prefix}/Notekeeper.app"
    SH
  end

  def caveats
    <<~EOS
      Start the app with:
        notekeeper

      To also have it in Applications (remove any copy you put there by hand first):
        ln -s #{opt_prefix}/Notekeeper.app /Applications/Notekeeper.app
    EOS
  end

  test do
    assert_path_exists prefix/"Notekeeper.app/Contents/MacOS/notekeeper"
  end
end
