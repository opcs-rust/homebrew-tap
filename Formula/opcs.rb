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
    root_url "https://github.com/opcs-rust/homebrew-tap/releases/download/opcs-0.6.0"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "4a5bf5469b72896cc368744eccc1fc2aa944d469d4a8d65db26d1ff8298bda5d"
    sha256 cellar: :any_skip_relocation, big_sur:       "0aac4ebe31392094749f9592eb4f7d482de8f043dcb20950b57628a2b746619e"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "c6193bbb6e073714eb97525c76ad681125b1a39c06c798231f39b0f8d564034d"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "b7e5d92a0876dbe4bb87a694fb03c8bb8cec683900670ab6c861ea8715c20d6e"
  end

  head do
    url "https://github.com/opcs-rust/opcs-rust.git", branch: "main"
    depends_on "rust" => :build
  end

  on_macos do
    on_arm do
      url "https://github.com/opcs-rust/opcs-rust/releases/download/v0.6.0/opcs-0.6.0-aarch64-apple-darwin.tar.gz"
      sha256 "11fb4dbb72f0e7327cedaa1486fbeae35715293223907f3efda3b9e4bb453dd1"
    end
    on_intel do
      url "https://github.com/opcs-rust/opcs-rust/releases/download/v0.6.0/opcs-0.6.0-x86_64-apple-darwin.tar.gz"
      sha256 "85ba93bda564994cf61d8e1db5de3aca57f4cdf997f95aa97b6e70c2bcf88b0f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/opcs-rust/opcs-rust/releases/download/v0.6.0/opcs-0.6.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "fa1f3345da5bc827884c038425543e34da77870a3ac8d53460bb83fa20e71148"
    end
    on_intel do
      url "https://github.com/opcs-rust/opcs-rust/releases/download/v0.6.0/opcs-0.6.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "500ea126955f6f10dddc1ca766964e2d777e25d95edd6bda0e87b8b1c06685e6"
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
