class Pdf2md < Formula
  desc "Convert PDF documents to Markdown"
  homepage "https://github.com/tsohlacol/pdf2md"
  url "https://github.com/tsohlacol/pdf2md/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "REPLACE_WITH_SHA256" # run: make brew-formula
  license "MIT"
  head "https://github.com/tsohlacol/pdf2md.git", branch: "main"

  depends_on "python@3.12"

  def install
    venv = libexec/"venv"
    system Formula["python@3.12"].opt_bin/"python3.12", "-m", "venv", venv
    pip = venv/"bin/pip"
    # Dependencies (pymupdf, Pillow) ship prebuilt macOS wheels; never compile them.
    system pip, "install", "--only-binary=:all:", "click>=8.0.0", "PyPDF2>=3.0.0",
           "pymupdf>=1.20.0", "Pillow>=9.0.0"
    system pip, "install", "--no-deps", "--no-build-isolation", "."
    bin.install_symlink venv/"bin/pdf2md"
  end

  test do
    assert_match "pdf2md version", shell_output("#{bin}/pdf2md --version")
  end
end
