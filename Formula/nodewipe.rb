class Nodewipe < Formula
  desc "Find and reclaim disk space from stray dev artifacts across 39+ ecosystems"
  homepage "https://github.com/KADHIRAVANEG/nodewipe"
  version "1.0.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/KADHIRAVANEG/nodewipe/releases/download/v#{version}/nodewipe-macos-aarch64"
      sha256 "a2af43f68f7f4912a769648c4acd9a4c5ed5a85e14356eb46a62ba751a83c446"
    else
      url "https://github.com/KADHIRAVANEG/nodewipe/releases/download/v#{version}/nodewipe-macos-x86_64"
      sha256 "7276168bbb67c36111b2476d9694ee9543c8dd1e9a4b0de8e86bc967861c288b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/KADHIRAVANEG/nodewipe/releases/download/v#{version}/nodewipe-linux-aarch64"
      sha256 "2ef5717358113dbe3e0feebc9c86379e8445414aae54f8cc378a22b73dab9171"
    else
      url "https://github.com/KADHIRAVANEG/nodewipe/releases/download/v#{version}/nodewipe-linux-x86_64"
      sha256 "94f15d5a55d3daf57a05caa2faedb4622199cd0cbbf1c2a1b5681db8a8fda6a9"
    end
  end

  def install
    bin_name = if OS.mac?
      Hardware::CPU.arm? ? "nodewipe-macos-aarch64" : "nodewipe-macos-x86_64"
    else
      Hardware::CPU.arm? ? "nodewipe-linux-aarch64" : "nodewipe-linux-x86_64"
    end

    bin.install bin_name => "nodewipe"

    # Install manual page
    (man1/"nodewipe.1").write Utils.safe_popen_read(bin/"nodewipe", "man")

    # Install shell completions
    (bash_completion/"nodewipe").write Utils.safe_popen_read(bin/"nodewipe", "completions", "bash")
    (zsh_completion/"_nodewipe").write Utils.safe_popen_read(bin/"nodewipe", "completions", "zsh")
    (fish_completion/"nodewipe.fish").write Utils.safe_popen_read(bin/"nodewipe", "completions", "fish")
  end

  test do
    assert_match "nodewipe #{version}", shell_output("#{bin}/nodewipe --version")
    assert_match "Usage:", shell_output("#{bin}/nodewipe --help")
  end
end
