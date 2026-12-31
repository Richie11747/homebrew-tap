class Undocmd < Formula
  desc "Undo for files changed by a command or an AI agent"
  homepage "https://github.com/Richie11747/undocmd"
  url "https://github.com/Richie11747/undocmd/archive/refs/tags/v0.1.0-rc.3.tar.gz"
  sha256 "338ee1f60609b57d081d29c8aa53e45fcba8d5923c521cb045fb5a9706575779"
  license "MIT"

  depends_on "go" => :build

  def install
    ldflags = "-s -w -X github.com/Richie11747/undocmd/internal/cli.Version=v#{version}"
    system "go", "build", *std_go_args(ldflags:), "./cmd/undocmd"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/undocmd version")
    ENV["UNDOCMD_HOME"] = testpath/"store"
    (testpath/"project").mkpath
    cd "project" do
      File.write "a", "original"
      system bin/"undocmd", "run", "sh", "-c", "echo changed > a"
      pipe_output("#{bin}/undocmd undo", "y\n", 0)
      assert_equal "original", File.read("a")
    end
  end
end
