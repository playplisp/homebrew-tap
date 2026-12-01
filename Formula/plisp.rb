# The p'lisp command: Clojure for a pocket calculator. https://playplisp.com
class Plisp < Formula
  desc "Clojure for a pocket calculator: REPL, scripts and the simulator"
  homepage "https://playplisp.com"
  version "0.1.2"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/playplisp/plisp/releases/download/v0.1.2/plisp-macos-arm64.tar.gz"
      sha256 "704e501630c48c94ba3d92dd09ae6c170dc8db07e047ea7ad292a371e85f2a16"
    end
    on_intel do
      url "https://github.com/playplisp/plisp/releases/download/v0.1.2/plisp-macos-x64.tar.gz"
      sha256 "62afcdc6d1973cbe4cfb1ed09f6cfff4fd45b6032ed7389cefd4619556050527"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/playplisp/plisp/releases/download/v0.1.2/plisp-linux-arm64.tar.gz"
      sha256 "85180fe64169f9dffb7d8aeff35e503d4aa9d99ba38be287eec4672351fd605f"
    end
    on_intel do
      url "https://github.com/playplisp/plisp/releases/download/v0.1.2/plisp-linux-x64.tar.gz"
      sha256 "4647ce89e7b9b01e2400218ee3b1519c74cc4738fda94bc9145cfe9f9e7c45b3"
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
