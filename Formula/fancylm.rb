class Fancylm < Formula
  desc "Serve and route local models through an OpenAI-compatible API"
  homepage "https://github.com/TheFancyRobot/FancyLM"
  license "MIT"
  head "https://github.com/TheFancyRobot/FancyLM.git", branch: "main"

  depends_on "go" => :build
  depends_on "node" => :build

  def install
    system "make", "native"
    bin.install Dir["build/fancylm-*-*"].fetch(0) => "fancylm"
  end

  test do
    (testpath/"config.yaml").write "models: {}\n"
    system bin/"fancylm", "-config", testpath/"config.yaml", "-validate"
  end
end
