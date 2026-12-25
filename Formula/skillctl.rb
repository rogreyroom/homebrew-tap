class Skillctl < Formula
  desc "Manage, audit & sync AI agent skills (SKILL.md) from one library"
  homepage "https://rogreyroom.github.io/skillctl/"
  url "https://registry.npmjs.org/@rogreyroom/skillctl/-/skillctl-0.23.0.tgz"
  sha256 "6adeba6503e2c0b20dbcefad995907273c65f14b9aefe2daee2fdbc5bdde97c2"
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
