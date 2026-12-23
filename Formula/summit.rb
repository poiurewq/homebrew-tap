class Summit < Formula
  include Language::Python::Shebang

  desc "Show your top commit days on GitHub, broken down by repo"
  homepage "https://github.com/poiurewq/scripts"
  url "https://github.com/poiurewq/scripts/archive/refs/tags/summit-v0.1.0.tar.gz"
  sha256 "3f082a5c92f16f3f8a7899c40a4d4ae218a9bf3c0d6c08b8ed9cc67e22ed0c09"
  license "MIT"

  depends_on "gh"
  depends_on "python@3.12"

  def install
    rewrite_shebang detected_python_shebang, "summit/summit"
    bin.install "summit/summit"
    man1.install "summit/summit.1"
  end

  def caveats
    <<~EOS
      summit needs gh signed in to GitHub: gh auth login

      summit writes its pages to:
        ~/.local/share/summit/

      To fully uninstall, remove that directory after running `brew uninstall summit`:
        rm -rf ~/.local/share/summit
    EOS
  end

  test do
    assert_match "summit #{version}", shell_output("#{bin}/summit --version")
  end
end
