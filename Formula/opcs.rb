class Opcs < Formula
  desc "Parse, check, and fake OPCS-4 procedure codes"
  homepage "https://opcs-rust.github.io/"
  url "https://static.crates.io/crates/opcs-cli/opcs-cli-0.3.0.crate"
  sha256 "99c25743fa48d49d4535b8833e7d2a44c600d26b156d393afd79a1d005a22a47"
  license any_of: [
    "MIT",
    "Apache-2.0",
    "BSD-3-Clause",
    "GPL-2.0-only",
    "GPL-3.0-only",
    "OGL-UK-3.0",
    "CC-BY-SA-4.0",
  ]
  head "https://github.com/opcs-rust/opcs-rust.git", branch: "main"

  depends_on "rust" => :build

  def install
    # The released crate is the package itself; a git checkout is the workspace.
    path = build.head? ? "opcs-cli" : "."
    # The published crate does not carry the workspace's release profile.
    ENV["CARGO_PROFILE_RELEASE_OVERFLOW_CHECKS"] = "true"
    system "cargo", "install", *std_cargo_args(path: path)
  end

  test do
    assert_match "Lower Digestive Tract", shell_output("#{bin}/opcs parse H22.9")
    assert_match "PRule7", shell_output("#{bin}/opcs check Z94.2 M10.4", 1)
    assert_equal 2, shell_output("#{bin}/opcs fake --count 2").lines.size
  end
end
