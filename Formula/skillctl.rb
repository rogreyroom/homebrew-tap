class Skillctl < Formula
  desc "Manage, audit & sync AI agent skills (SKILL.md) from one library"
  homepage "https://rogreyroom.github.io/skillctl/"
  url "https://registry.npmjs.org/@rogreyroom/skillctl/-/skillctl-1.0.0.tgz"
  sha256 "f9409666f29caf2c206c12be20efd3d618aba2c7f9a074c2e4fcd57b7c01f4b1"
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
