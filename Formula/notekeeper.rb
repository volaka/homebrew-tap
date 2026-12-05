class Notekeeper < Formula
  desc "Desktop markdown note-taking app that keeps notes as plain files"
  homepage "https://volaka.github.io/notekeeper/"
  url "https://github.com/volaka/notekeeper/releases/download/v0.3.0/Notekeeper-0.3.0-macos-universal.zip"
  sha256 "ac667309eae013f4c00a507c537c038fc84a92f5ebba329741a2ae059e038c1b"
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
