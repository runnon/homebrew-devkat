class Devkat < Formula
  desc "Track AI coding sessions from Claude, Codex, and Cursor"
  homepage "https://github.com/runnon/devkat"
  url "https://github.com/runnon/devkat/releases/download/v0.1.0/devkat-0.1.0-macos.tar.gz"
  sha256 "7b65ed7a2ca87505889b6b0d301b20b3c8546e7cb68816cb6766805486b3bcf3"
  version "0.1.0"
  license "MIT"

  def install
    bin.install "devkat-push"
  end

  def post_install
    ohai "devkat installed! Run 'devkat-push --login' to authenticate, then 'devkat-push --install' to enable background sync."
  end

  def caveats
    <<~EOS
      To start tracking your AI coding sessions:

        1. Sign in:        devkat-push --login
        2. Enable daemon:  devkat-push --install
        3. Check status:   devkat-push --status

      Sessions from Claude Code, Codex, and Cursor will sync automatically.
    EOS
  end

  test do
    assert_match "devkat-push", shell_output("#{bin}/devkat-push --help", 1)
  end
end
