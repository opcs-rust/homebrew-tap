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

  head do
    url "https://github.com/opcs-rust/opcs-rust.git", branch: "main"
    depends_on "rust" => :build
  end

  on_macos do
    on_arm do
      url "https://github.com/opcs-rust/opcs-rust/releases/download/v0.3.1/opcs-0.3.1-aarch64-apple-darwin.tar.gz"
      sha256 "a27b5110fb808df82e488a59b101131b99969675ee90bf225f4e9a7febe90bce"
    end
    on_intel do
      url "https://github.com/opcs-rust/opcs-rust/releases/download/v0.3.1/opcs-0.3.1-x86_64-apple-darwin.tar.gz"
      sha256 "e0d61333f97a4779868bc411f3b34d5d528d862c53b44f3819a0af5779fb818c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/opcs-rust/opcs-rust/releases/download/v0.3.1/opcs-0.3.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5acd67dc1e14212b2845ac31b4cebf6e7ada9adc91ca46b74f90c38af9002227"
    end
    on_intel do
      url "https://github.com/opcs-rust/opcs-rust/releases/download/v0.3.1/opcs-0.3.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "829b88141cab5bf7f1ba25b3e599a7c5f3a4c44ddc49b81daa3376d3ae7292b1"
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
