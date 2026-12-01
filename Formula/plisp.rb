# The p'lisp command: Clojure for a pocket calculator. https://playplisp.com
class Plisp < Formula
  desc "Clojure for a pocket calculator: REPL, scripts and the simulator"
  homepage "https://playplisp.com"
  version "0.1.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/playplisp/plisp/releases/download/v0.1.1/plisp-macos-arm64.tar.gz"
      sha256 "e12736a478f24f2cb2d8de4fa14d683b7a69399576c773fa61d97dbf5a39588f"
    end
    on_intel do
      url "https://github.com/playplisp/plisp/releases/download/v0.1.1/plisp-macos-x64.tar.gz"
      sha256 "7a6939e3edbab1b1ed203ab6cfc9e97bba1e8f5801339e754b7dbe7a22468ace"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/playplisp/plisp/releases/download/v0.1.1/plisp-linux-arm64.tar.gz"
      sha256 "c436b77365ad63fe6f474acd29807f25b27f7a3a30539141bf30612629005611"
    end
    on_intel do
      url "https://github.com/playplisp/plisp/releases/download/v0.1.1/plisp-linux-x64.tar.gz"
      sha256 "33b08af1f0bd638e3c5e3b0fd9e8f552af646df07d790522853358a55910ff0b"
    end
  end

  def install
    bin.install "plisp"
    bin.install_symlink "plisp" => "plojure"
  end

  test do
    assert_equal "3", shell_output("#{bin}/plisp -e '(+ 1 2)'").strip
    assert_match "p'lisp", shell_output("#{bin}/plisp --version")
  end
end
