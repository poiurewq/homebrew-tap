class Gt < Formula
  desc "Define, maintain, and go to shortcuts to files, folders, and URLs"
  homepage "https://github.com/poiurewq/gt"
  url "https://github.com/poiurewq/gt/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "1129a6ff8e96b526fe6425501152db5bbf6587e4e4edce39c35ca534a5f64429"
  license "MIT"

  depends_on :macos

  def install
    (share/"gt").install "gt", "init.zsh", "help.zsh", "completion"
    man1.install "gt.1"
  end

  def caveats
    <<~EOS
      gt is a zsh function, not a command on PATH. To set it up, add this line
      to ~/.zshrc:
        source "$(brew --prefix)/share/gt/init.zsh"

      To give the command another name (say, alongside Graphite's gt), put the
      name after init.zsh:
        source "$(brew --prefix)/share/gt/init.zsh" go

      gt keeps its shortcuts, opener overrides and undo history in:
        ${XDG_DATA_HOME:-~/.local/share}/gt/
        ${XDG_CONFIG_HOME:-~/.config}/gt/
        ${XDG_STATE_HOME:-~/.local/state}/gt/

      To fully uninstall, remove the source line, run `brew uninstall gt`, then:
        rm -rf "${XDG_DATA_HOME:-$HOME/.local/share}/gt" "${XDG_CONFIG_HOME:-$HOME/.config}/gt" "${XDG_STATE_HOME:-$HOME/.local/state}/gt"
    EOS
  end

  test do
    assert_match "gt #{version}", shell_output("zsh -c 'source #{share}/gt/init.zsh gt && gt -v'")
  end
end
