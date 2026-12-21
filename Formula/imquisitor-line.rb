class ImquisitorLine < Formula
  desc "Unofficial local LINE web client for IMquisitor"
  homepage "https://github.com/ondrik/imquisitor-line"
  url "https://github.com/ondrik/imquisitor-line.git",
      tag:      "v0.1.14",
      revision: "5ce274da0c1ed72746236404a44c3389746ab503"
  license "MIT"
  head "https://github.com/ondrik/imquisitor-line.git", branch: "master"

  depends_on "go" => :build
  depends_on :macos

  def install
    ENV["CGO_ENABLED"] = "0"
    system "go", "build", *std_go_args(ldflags: "-s -w")
  end

  def caveats
    <<~EOS
      imquisitor-line is unofficial and not affiliated with LY Corporation.
      Using unofficial clients may violate LINE's terms of service and could
      get your account restricted.

      In IMquisitor (0.2.6 or newer), add a Custom service with
        URL:                 the output of `imquisitor-line url`
        Run with IMquisitor: imquisitor-line
    EOS
  end

  test do
    assert_match "127.0.0.1 or localhost", shell_output("#{bin}/imquisitor-line -addr 0.0.0.0:1 url 2>&1", 1)
  end
end
