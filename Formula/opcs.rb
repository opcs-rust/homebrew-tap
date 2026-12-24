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
      url "https://github.com/opcs-rust/opcs-rust/releases/download/v0.4.2/opcs-0.4.2-aarch64-apple-darwin.tar.gz"
      sha256 "0aea1feba643fd161cb1f8ce7edd14405d6efbb100111db3a9540c9515ad91e8"
    end
    on_intel do
      url "https://github.com/opcs-rust/opcs-rust/releases/download/v0.4.2/opcs-0.4.2-x86_64-apple-darwin.tar.gz"
      sha256 "f0b9d83df5e98197a794d8230ce5a417a77a96d8e94c0b972b2ce0295091125f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/opcs-rust/opcs-rust/releases/download/v0.4.2/opcs-0.4.2-aarch64-unknown-linux-musl.tar.gz"
      sha256 "90a7fd7b4491db1ea36d45eaf6a4092a52cb27a8648d78aaf269a14e378b6d3b"
    end
    on_intel do
      url "https://github.com/opcs-rust/opcs-rust/releases/download/v0.4.2/opcs-0.4.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "7b30a63315b5447c51e2bf62e4294a8f22033cf2e640989aae6576f7298a0118"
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
