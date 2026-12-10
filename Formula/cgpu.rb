class Cgpu < Formula
  desc "Researcher CLI for hardware-attested Confidential GPUs (B200 and B300)"
  homepage "https://cgpu.dev"
  url "https://github.com/parsaattari/cgpu-plugin/archive/refs/heads/main.tar.gz"
  version "0.1.1"
  license "Apache-2.0"

  depends_on "python@3.12"
  depends_on "uv" => :build

  def install
    uv = Formula["uv"].opt_bin/"uv"
    py = Formula["python@3.12"].opt_bin/"python3.12"
    system uv, "venv", libexec, "--python", py
    system uv, "pip", "install", "--python", libexec/"bin/python", "confidential-gpus==0.1.1"
    bin.install_symlink libexec/"bin/cgpu"
  end

  test do
    assert_match "cgpu 0.1.1", shell_output("#{bin}/cgpu --version")
  end
end
