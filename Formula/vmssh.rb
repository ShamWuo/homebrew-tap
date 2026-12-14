class Vmssh < Formula
  desc "AI VM setup, built-in zero-dependency MCP server, and SSH toolkit"
  homepage "https://github.com/ShamWuo/vmssh"
  url "https://github.com/ShamWuo/vmssh/archive/refs/tags/v2.2.0.tar.gz"
  sha256 "863b742683c4d9430e79232a12a71fecf4c90e3f8e002fa7c18ffcf838b8c213"
  license "MIT"

  depends_on "python@3.12"

  def install
    libexec.install "vmssh.py"
    libexec.install "vmssh.sh"
    (libexec/"skills").install Dir["skills/*"] if File.directory?("skills")
    (bin/"vmssh").write <<~SH
      #!/bin/bash
      exec "#{Formula["python@3.12"].opt_bin}/python3" "#{libexec}/vmssh.py" "$@"
    SH
    chmod 0755, bin/"vmssh"
  end

  test do
    assert_match "vmssh 2.2.0", shell_output("#{bin}/vmssh --version")
  end
end
