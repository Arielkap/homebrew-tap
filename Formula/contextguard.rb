class Contextguard < Formula
  desc "Zero-dependency linter for AI context repos, Markdown graphs, token budgets & OPSEC"
  homepage "https://github.com/Arielkap/contextguard"
  url "https://github.com/Arielkap/contextguard/archive/refs/tags/v0.2.2.tar.gz"
  sha256 "a00dec2dcbefc32ef37a94922cd372973cc861641122a866e330fa7afad4494b"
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
    assert_match "0.2.2", shell_output("#{bin}/contextguard --version")
    (testpath/"CLAUDE.md").write("# Rules\nSee `README.md`.\n")
    (testpath/"README.md").write("# Repo\n")
    assert_match "[graph]", shell_output("#{bin}/contextguard check --path #{testpath}")
  end
end
