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
    root_url "https://github.com/opcs-rust/homebrew-tap/releases/download/opcs-0.4.3"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "6568fb2eda01bb20e988c0f5cf572906c06c33eeedad149eedeebc1fc67cc084"
    sha256 cellar: :any_skip_relocation, big_sur:       "65c7e0c4c82dc972b003bec1b3127535bc56dafa8df5c082b294874fb3399e8f"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "f6337e2ca8ef500e9608d3d4d9287ac567b0f6df615ff2492d9147fb6a8d30ab"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "98934f79c31ac87cce4260c9bf3fe575caade783ec8a96def1cffc6941c877b5"
  end

  head do
    url "https://github.com/opcs-rust/opcs-rust.git", branch: "main"
    depends_on "rust" => :build
  end

  on_macos do
    on_arm do
      url "https://github.com/opcs-rust/opcs-rust/releases/download/v0.4.3/opcs-0.4.3-aarch64-apple-darwin.tar.gz"
      sha256 "8acf2477169e8e647d1ae45b5cc3f9062c9b0f31c93f54dad09b5b9fae3614b6"
    end
    on_intel do
      url "https://github.com/opcs-rust/opcs-rust/releases/download/v0.4.3/opcs-0.4.3-x86_64-apple-darwin.tar.gz"
      sha256 "e72975c45a0d2a5f873ea45698dec93431770a8f31aea3db816e9f69e6a92064"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/opcs-rust/opcs-rust/releases/download/v0.4.3/opcs-0.4.3-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5b055fba3c1778eb5d7084006dfc69d4923723b867a533d43809cbf90eadee50"
    end
    on_intel do
      url "https://github.com/opcs-rust/opcs-rust/releases/download/v0.4.3/opcs-0.4.3-x86_64-unknown-linux-musl.tar.gz"
      sha256 "76d3c86a5565e5a9984afe4a1079c6d6f02ea6fa92807e69ee387d644fd47d45"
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
