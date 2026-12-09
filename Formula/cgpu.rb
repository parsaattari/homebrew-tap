class Cgpu < Formula
  desc "Researcher CLI for hardware-attested Confidential GPUs (B200 and B300)"
  homepage "https://cgpu-production.up.railway.app"
  url "https://github.com/parsaattari/cgpu-plugin/releases/download/v0.1.0/cgpu-0.1.0.tar.gz"
  sha256 "87c79e242f670cca88fd31b74e31730b8b17a1b84bf58c4f47c9d35898f0b591"
  license "Apache-2.0"

  depends_on "python@3.12"
  depends_on "uv" => :build

  resource "cgpu-core" do
    url "https://github.com/parsaattari/cgpu-plugin/releases/download/v0.1.0/cgpu_core-0.1.0.tar.gz"
    sha256 "847125d2d9dccc71512ca41e664013416fdb62cfbb96f4340b77d974621a2222"
  end

  def install
    uv = Formula["uv"].opt_bin/"uv"
    py = Formula["python@3.12"].opt_bin/"python3.12"
    system uv, "venv", libexec, "--python", py

    resource("cgpu-core").stage do
      system uv, "pip", "install", "--python", libexec/"bin/python", "."
    end
    system uv, "pip", "install", "--python", libexec/"bin/python", buildpath
    bin.install_symlink libexec/"bin/cgpu"
  end

  test do
    assert_match "cgpu #{version} (cgpu-core #{version})", shell_output("#{bin}/cgpu --version")
    ENV["CGPU_HOME"] = testpath/".cgpu"
    init_json = shell_output("#{bin}/cgpu init --force --json")
    assert_match "\"ok\": true", init_json
    doctor_json = shell_output("#{bin}/cgpu doctor --offline --json")
    assert_match "\"ok\": true", doctor_json
  end
end
