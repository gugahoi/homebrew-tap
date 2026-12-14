class Wt < Formula
  desc "Git worktree manager with fzf pickers and tmux/Rex sessions"
  homepage "https://github.com/gugahoi/wt"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gugahoi/wt/releases/download/v1.6.1/wt-v1.6.1-darwin-arm64.tar.gz"
      sha256 "cd08e986b1f92545b9d53f81a2479c1610fbbd439b0badd6743d5784d23c9299"
    end
    on_intel do
      url "https://github.com/gugahoi/wt/releases/download/v1.6.1/wt-v1.6.1-darwin-amd64.tar.gz"
      sha256 "b796cc01a07b1bfa6132ef1a00ce81afcbeaa44e36fab097dd54a8f832e08283"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gugahoi/wt/releases/download/v1.6.1/wt-v1.6.1-linux-arm64.tar.gz"
      sha256 "c07a1a9e7eb5b4589f7157a8375dc722e677e6d90ef359d737223160fcc6273e"
    end
    on_intel do
      url "https://github.com/gugahoi/wt/releases/download/v1.6.1/wt-v1.6.1-linux-amd64.tar.gz"
      sha256 "4e671e5301277bbed824753b89a70ac5a7431d325a9fe9dec17fedc4f0a6e153"
    end
  end

  def install
    bin.install "wt"
  end

  test do
    assert_match "Git Worktree Manager", shell_output("#{bin}/wt --help")
  end
end
