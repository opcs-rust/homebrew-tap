class Opcs < Formula
  desc "Parse, check, and fake OPCS-4 procedure codes"
  homepage "https://opcs-rust.github.io/"
  version "0.3.0"
  license any_of: [
    "MIT",
    "Apache-2.0",
    "BSD-3-Clause",
    "GPL-2.0-only",
    "GPL-3.0-only",
    "OGL-UK-3.0",
    "CC-BY-SA-4.0",
  ]

  on_macos do
    on_arm do
      url "https://github.com/opcs-rust/opcs-rust/releases/download/v0.3.0/opcs-0.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "efbbf192c36319dd9abd6eb472e87b42b39e6ed1a5e85fa6bbaefdb65791440d"
    end
    on_intel do
      url "https://github.com/opcs-rust/opcs-rust/releases/download/v0.3.0/opcs-0.3.0-x86_64-apple-darwin.tar.gz"
      sha256 "126c4f9b356dd189ab8bbcee86dbc34e0628a79cd5190204f28d1d9f3b90df5e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/opcs-rust/opcs-rust/releases/download/v0.3.0/opcs-0.3.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "15372f16277b28807c7243ae76400f858cc7576804df083276bd4a2014010486"
    end
    on_intel do
      url "https://github.com/opcs-rust/opcs-rust/releases/download/v0.3.0/opcs-0.3.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "2add2f1a07a02d0f6db13160bb553ba130076926b6c1fd27a86b9cf46597113e"
    end
  end

  head do
    url "https://github.com/opcs-rust/opcs-rust.git", branch: "main"
    depends_on "rust" => :build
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
