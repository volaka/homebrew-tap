class Brewnotifier < Formula
  desc "Menu bar app that tracks outdated Homebrew packages"
  homepage "https://volaka.github.io/macos-homebrew-plugin/"
  url "https://github.com/volaka/macos-homebrew-plugin/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "db85de51baee88dbd184a05d894b0958a3c40984d9ab4e659b28b828c86a8d1d"
  license "Apache-2.0"
  head "https://github.com/volaka/macos-homebrew-plugin.git", branch: "main"

  depends_on xcode: :build
  depends_on macos: :ventura

  def install
    system "scripts/build-app.sh", prefix/"BrewNotifier.app"
  end

  service do
    run opt_prefix/"BrewNotifier.app/Contents/MacOS/BrewNotifier"
    run_type :immediate
    log_path var/"log/brewnotifier.log"
    error_log_path var/"log/brewnotifier.log"
  end

  test do
    app = prefix/"BrewNotifier.app"
    assert_path_exists app/"Contents/Resources/AppIcon.icns"
    assert_match "BrewNotifier #{version}", shell_output("#{app}/Contents/MacOS/BrewNotifier --version")
  end
end
