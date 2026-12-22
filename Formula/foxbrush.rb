class Foxbrush < Formula
  desc "Control volume, brightness and playback from the edges of your Mac trackpad"
  homepage "https://github.com/cipherleaf/foxbrush"
  url "https://github.com/cipherleaf/foxbrush/archive/refs/tags/v0.1.2.tar.gz"
  sha256 "28d9ee88de98b9897fe83568ed9500827c342323a700d553f0cab9bd34b0348a"
  license "MIT"

  depends_on macos: :ventura

  def install
    system "./build.sh", prefix
    (bin/"foxbrush").write <<~SH
      #!/bin/sh
      exec open "#{opt_prefix}/Foxbrush.app"
    SH
  end

  service do
    run opt_prefix/"Foxbrush.app/Contents/MacOS/foxbrush"
    process_type :interactive
  end

  def caveats
    <<~EOS
      Start it with:  foxbrush
      Start at login: brew services start foxbrush
      Then allow Foxbrush in System Settings > Privacy & Security > Accessibility.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{prefix}/Foxbrush.app/Contents/MacOS/foxbrush --doctor")
  end
end
