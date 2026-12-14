class Nodewipe < Formula
  desc "Find and reclaim disk space from stray dev artifacts across 39+ ecosystems"
  homepage "https://github.com/KADHIRAVANEG/nodewipe"
  version "1.0.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/KADHIRAVANEG/nodewipe/releases/download/v#{version}/nodewipe-macos-aarch64"
      sha256 "0efb032203926cac1016dce0571bc2a064161f1b104eb585140b3c153a8f5e26"
    else
      url "https://github.com/KADHIRAVANEG/nodewipe/releases/download/v#{version}/nodewipe-macos-x86_64"
      sha256 "ad59a861790df1d167da099c91bb6a02e1ef7511e729445a96cd046a7a0f31ff"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/KADHIRAVANEG/nodewipe/releases/download/v#{version}/nodewipe-linux-aarch64"
      sha256 "491e2bbdd3a76343949b9a1ec53556e2963b0a7d4f85cf4b2c88c88c3a27773f"
    else
      url "https://github.com/KADHIRAVANEG/nodewipe/releases/download/v#{version}/nodewipe-linux-x86_64"
      sha256 "cf6bdbeef6dda26c2ab880b656199c46eb1f72c4f69d44feae4ce62776d357f4"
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
