class Bmark < Formula
  desc "Command-line bookmark manager that stores everything locally"
  homepage "https://github.com/ahm0xc/bmark"
  url "https://github.com/ahm0xc/bmark/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "cecd3a507a85a02c6df8e9608d5448f8f90f0cfdde397ada2902b40d80ccb879"
  license "MIT"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(ldflags: "-s -w -X main.version=#{version}")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bmark --version")
  end
end
