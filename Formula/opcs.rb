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
    root_url "https://github.com/opcs-rust/homebrew-tap/releases/download/opcs-0.5.1"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "c9c47059ee9c5bb6a99582e52cb3cde623fdab75eb61d2783c397bccf0965a3b"
    sha256 cellar: :any_skip_relocation, big_sur:       "95f963db9bd0daade8e83dfe7769b81b7040b94b44293119010e71c5f81c9bac"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "a4684e75d3b4adeaec2ea00e787a04c59914a4fffc9fdec8178b60465f829bba"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "775b89355e81a17c6a03e7e19d5a77eb2f8a88442906d99fbac3743414474489"
  end

  head do
    url "https://github.com/opcs-rust/opcs-rust.git", branch: "main"
    depends_on "rust" => :build
  end

  on_macos do
    on_arm do
      url "https://github.com/opcs-rust/opcs-rust/releases/download/v0.5.1/opcs-0.5.1-aarch64-apple-darwin.tar.gz"
      sha256 "60c9f31237ff89058ae6e175aa20c4f497d71cb8346ad5ce8298492afd5a0602"
    end
    on_intel do
      url "https://github.com/opcs-rust/opcs-rust/releases/download/v0.5.1/opcs-0.5.1-x86_64-apple-darwin.tar.gz"
      sha256 "2be7b7137ad446cc8589f66eb0b40144274e336125b7db2a880ea8f834c93fef"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/opcs-rust/opcs-rust/releases/download/v0.5.1/opcs-0.5.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "126a05084b524a65cf620fda181c8ca60fc5c1fd501471a1ff4a9428849d236b"
    end
    on_intel do
      url "https://github.com/opcs-rust/opcs-rust/releases/download/v0.5.1/opcs-0.5.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "7b228d7a21f6c8a01d1401b6350f3546f9b4a418c3d2c97ec7cb790099e15f0f"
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
