class Foxbrush < Formula
  desc "Control volume, brightness and playback from the edges of your Mac trackpad"
  homepage "https://github.com/cipherleaf/foxbrush"
  url "https://github.com/cipherleaf/foxbrush/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "9279037fa91d2bcff1038842212156dab75fe44fa5287b5ec93925133f64b52d"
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
