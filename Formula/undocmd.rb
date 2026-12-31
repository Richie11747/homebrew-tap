class Undocmd < Formula
  desc "Undo for files changed by a command or an AI agent"
  homepage "https://github.com/Richie11747/undocmd"
  url "https://github.com/Richie11747/undocmd/archive/refs/tags/v0.1.0-rc.2.tar.gz"
  sha256 "5f5ce790d4a1fefcfe6ae22426eb8a2f3f112429e2add7023417e56a38259a40"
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
