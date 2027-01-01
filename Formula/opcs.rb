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
    root_url "https://github.com/opcs-rust/homebrew-tap/releases/download/opcs-0.6.2"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "fb043fdf5f10530cc73b0b2bfb691a67496a4d82f0f24fbb0e1818f6e00bc757"
    sha256 cellar: :any_skip_relocation, big_sur:       "becbe4352c87de5f75648f702da853acda1b2f8a06acce91b40e621ca52991aa"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "1de6c71aca5e7045facfa42f6efd7e180a07042bb779cc51dbc90d6b9bdcd5be"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "c30008f084f392e1f6dec8496f7200aab51f90ebf0e85ff076b998f4940bee10"
  end

  head do
    url "https://github.com/opcs-rust/opcs-rust.git", branch: "main"
    depends_on "rust" => :build
  end

  on_macos do
    on_arm do
      url "https://github.com/opcs-rust/opcs-rust/releases/download/v0.6.2/opcs-0.6.2-aarch64-apple-darwin.tar.gz"
      sha256 "3fd30440b7b589c2214e6bffd22e356231c114fffb16b564cf88780bf8164e9d"
    end
    on_intel do
      url "https://github.com/opcs-rust/opcs-rust/releases/download/v0.6.2/opcs-0.6.2-x86_64-apple-darwin.tar.gz"
      sha256 "e5f93c3f19c72e28a34ec0bddc2819b1b696218650808a779dbb486b967a0044"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/opcs-rust/opcs-rust/releases/download/v0.6.2/opcs-0.6.2-aarch64-unknown-linux-musl.tar.gz"
      sha256 "39e05513453d7a0363cb0234e764753e48178fb46723019e72a96f188711720f"
    end
    on_intel do
      url "https://github.com/opcs-rust/opcs-rust/releases/download/v0.6.2/opcs-0.6.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "cc1e706578b7531741146a2e902c8d10addbb96dc8b79f2778724ca05f1661ef"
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
