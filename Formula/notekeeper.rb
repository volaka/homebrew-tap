class Notekeeper < Formula
  desc "Desktop markdown note-taking app that keeps notes as plain files"
  homepage "https://volaka.github.io/notekeeper/"
  url "https://github.com/volaka/notekeeper/releases/download/v0.1.0/Notekeeper-0.1.0-macos-universal.zip"
  sha256 "48a94ce8b8fb0639e811a086307d7bf9e2cc01519905e3ff033e85d032c960b3"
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
