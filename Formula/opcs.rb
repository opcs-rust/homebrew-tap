class Opcs < Formula
  desc "Parse, check, and fake OPCS-4 procedure codes"
  homepage "https://opcs-rust.github.io/"
  license any_of: [
    "MIT",
    "Apache-2.0",
    "BSD-3-Clause",
    "GPL-2.0-only",
    "GPL-3.0-only",
    "OGL-UK-3.0",
    "CC-BY-SA-4.0",
  ]

  bottle do
    root_url "https://github.com/opcs-rust/homebrew-tap/releases/download/opcs-0.5.0"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "d68903625db4a2eff18d162428aef5404fab7abe5277230553b4ad540eaf661a"
    sha256 cellar: :any_skip_relocation, big_sur:       "5f84e9093f2456e61a6e071891e745a9a0814eda7d2a9d33bfdd8ac4528719f6"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "78ee2ea018e264f6c5dbdf21f23510c6d5c7faf421d4cd276ed653a2ce4d8aaf"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "158a00b7e4c8988f7c06a08813a9aa71e8ea27369aac9c7fa31fb268cb24da69"
  end

  head do
    url "https://github.com/opcs-rust/opcs-rust.git", branch: "main"
    depends_on "rust" => :build
  end

  on_macos do
    on_arm do
      url "https://github.com/opcs-rust/opcs-rust/releases/download/v0.5.0/opcs-0.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "849d486031659e051bb21a7ff6554baa69a961593886789aa3bbdad6b0ed6156"
    end
    on_intel do
      url "https://github.com/opcs-rust/opcs-rust/releases/download/v0.5.0/opcs-0.5.0-x86_64-apple-darwin.tar.gz"
      sha256 "a208b961f6d75f7fdc4109b71263e7b8bdbb17a8178926cf30cfe8148a86092d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/opcs-rust/opcs-rust/releases/download/v0.5.0/opcs-0.5.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "43e10238ada85007d0d0bf6af0e5b3b129a6bc6d22e3209b3a7e563e7e8007c6"
    end
    on_intel do
      url "https://github.com/opcs-rust/opcs-rust/releases/download/v0.5.0/opcs-0.5.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "062b8f5a10207ea0b5ce9e0e20307a4d43cc539d694d0d30c65afa88b8652fe1"
    end
  end

  def install
    if build.head?
      system "cargo", "install", *std_cargo_args(path: "opcs-cli")
    else
      bin.install "opcs"
    end
  end

  test do
    assert_match "Lower Digestive Tract", shell_output("#{bin}/opcs parse H22.9")
    assert_match "PRule7", shell_output("#{bin}/opcs check Z94.2 M10.4", 1)
    assert_equal 2, shell_output("#{bin}/opcs fake --count 2").lines.size
  end
end
