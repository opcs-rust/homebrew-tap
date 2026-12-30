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
    root_url "https://github.com/opcs-rust/homebrew-tap/releases/download/opcs-0.6.1"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "3746d172789b64129c51ea4fe71cea8c3d311c38f17449662c939d64421d5840"
    sha256 cellar: :any_skip_relocation, big_sur:       "4026de7a1d80a75988b5f137599cd3ba09615b1d897fc79febe360ab9e2b5a11"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "2ef18dd072104549ca3fd1200b9e91ec70f164ca1246761c20b4a8f11bb93452"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "8b4f655fe0c620269bf86226fd7b89a9bdc8a89dd9f8360dc959a371f7c444ce"
  end

  head do
    url "https://github.com/opcs-rust/opcs-rust.git", branch: "main"
    depends_on "rust" => :build
  end

  on_macos do
    on_arm do
      url "https://github.com/opcs-rust/opcs-rust/releases/download/v0.6.1/opcs-0.6.1-aarch64-apple-darwin.tar.gz"
      sha256 "fd67bf2884045cedb02ba7907cab5d1dc0f4fbd50066def3b27a7d3d85867f60"
    end
    on_intel do
      url "https://github.com/opcs-rust/opcs-rust/releases/download/v0.6.1/opcs-0.6.1-x86_64-apple-darwin.tar.gz"
      sha256 "38076b183bdae101f08b6267df2101a52a19296c505c9558ff393c86e387a03f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/opcs-rust/opcs-rust/releases/download/v0.6.1/opcs-0.6.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "65f07297c83093c498f6164c8fc8df2d2314a2d3671a77038a1b5da1222597d4"
    end
    on_intel do
      url "https://github.com/opcs-rust/opcs-rust/releases/download/v0.6.1/opcs-0.6.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a1e64cf2735f9aa8bfe81a8cf4589fd3f9db64aa70fd9259749ea9f0bdbc95c5"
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
