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
      url "https://github.com/opcs-rust/opcs-rust/releases/download/v0.4.1/opcs-0.4.1-aarch64-apple-darwin.tar.gz"
      sha256 "b94e89aacc7358447268fbe07c04865c69bb126aee28e59f4d7f6e69143ea715"
    end
    on_intel do
      url "https://github.com/opcs-rust/opcs-rust/releases/download/v0.4.1/opcs-0.4.1-x86_64-apple-darwin.tar.gz"
      sha256 "7b761230e2e3aa2395d62097ed1baaccc1801ca1b010ef60fb8b4515a41a912d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/opcs-rust/opcs-rust/releases/download/v0.4.1/opcs-0.4.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "49adb771d1b8c881d07d5acea0ef8120972b360064c2fbed1d6c15dbd4ede597"
    end
    on_intel do
      url "https://github.com/opcs-rust/opcs-rust/releases/download/v0.4.1/opcs-0.4.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e3528b2c7ce12c48bd861ccfac21dadb5266890e767e3d7becb2a9741265edec"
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
