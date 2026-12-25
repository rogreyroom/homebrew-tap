class Skillctl < Formula
  desc "Manage, audit & sync AI agent skills (SKILL.md) from one library"
  homepage "https://rogreyroom.github.io/skillctl/"
  url "https://registry.npmjs.org/@rogreyroom/skillctl/-/skillctl-1.1.0.tgz"
  sha256 "0c007acfeac6d8caa184e7abe4e8b55879b5e9dcbfde4c60edcec7fb7919bcb1"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink Dir["#{libexec}/bin/*"]
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/skillctl --version")
  end
end
