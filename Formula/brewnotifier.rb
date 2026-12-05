class Brewnotifier < Formula
  desc "Menu bar app that tracks outdated Homebrew packages"
  homepage "https://volaka.github.io/macos-homebrew-plugin/"
  url "https://github.com/volaka/macos-homebrew-plugin/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "f6aa50df48f6ce906d5c7bb22ca416f047b8fe706a8e53a721538be503cfdc27"
  license "Apache-2.0"
  head "https://github.com/volaka/macos-homebrew-plugin.git", branch: "main"

  depends_on xcode: :build
  depends_on macos: :ventura

  def install
    system "swift", "build", "--disable-sandbox", "-c", "release"
    contents = prefix/"BrewNotifier.app/Contents"
    (contents/"MacOS").install ".build/release/BrewNotifier"
    contents.install "Sources/BrewNotifier/Info.plist"
    system "codesign", "--force", "--deep", "--sign", "-", prefix/"BrewNotifier.app"
  end

  service do
    run opt_prefix/"BrewNotifier.app/Contents/MacOS/BrewNotifier"
    run_type :immediate
    log_path var/"log/brewnotifier.log"
    error_log_path var/"log/brewnotifier.log"
  end

  test do
    assert_path_exists prefix/"BrewNotifier.app/Contents/MacOS/BrewNotifier"
  end
end
