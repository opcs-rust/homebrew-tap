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
      url "https://github.com/opcs-rust/opcs-rust/releases/download/v0.4.0/opcs-0.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "eec1c566a21833ebef6c8e438e25667b1993627babf1803b974ccb6fbacd5aec"
    end
    on_intel do
      url "https://github.com/opcs-rust/opcs-rust/releases/download/v0.4.0/opcs-0.4.0-x86_64-apple-darwin.tar.gz"
      sha256 "d4fa1c79eb982d50f96712b1f66751f1b66f092e11b1d6f125f2f953c1d46752"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/opcs-rust/opcs-rust/releases/download/v0.4.0/opcs-0.4.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "cdeb4a4345f80d06be1c8732fd237a124dc241998dfca72481096ef6da3036e4"
    end
    on_intel do
      url "https://github.com/opcs-rust/opcs-rust/releases/download/v0.4.0/opcs-0.4.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a2dae5dac8cbf914873bb81dddfd6a3e6911ed8de7c0625b32813718dc9065c6"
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
