class Contextguard < Formula
  desc "Zero-dependency linter for AI context repos, Markdown graphs, token budgets & OPSEC"
  homepage "https://github.com/Arielkap/contextguard"
  url "https://github.com/Arielkap/contextguard/archive/refs/tags/v0.2.3.tar.gz"
  sha256 "f371f153fab85ee8af7862538d48d2743bf862f4ab035f8ac73b9128fa9f36c0"
  license "MIT"

  depends_on "python@3.12"

  def install
    libexec.install "contextguard"
    (bin/"contextguard").write <<~EOS
      #!/bin/bash
      export PYTHONPATH="#{libexec}${PYTHONPATH:+:$PYTHONPATH}"
      exec "#{Formula["python@3.12"].opt_bin}/python3.12" -m contextguard "$@"
    EOS
    chmod 0755, bin/"contextguard"
  end

  test do
    assert_match "0.2.3", shell_output("#{bin}/contextguard --version")
    (testpath/"CLAUDE.md").write("# Rules\nSee `README.md`.\n")
    (testpath/"README.md").write("# Repo\n")
    assert_match "[graph]", shell_output("#{bin}/contextguard check --path #{testpath}")
  end
end
