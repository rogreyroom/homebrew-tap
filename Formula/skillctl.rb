class Skillctl < Formula
  desc "Manage, audit & sync AI agent skills (SKILL.md) from one library"
  homepage "https://rogreyroom.github.io/skillctl/"
  url "https://registry.npmjs.org/@rogreyroom/skillctl/-/skillctl-1.0.1.tgz"
  sha256 "1594322f8695557db7e3a480ddec07f8d6869030e4ce32828b6cb9198860bbe8"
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
