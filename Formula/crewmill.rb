class Crewmill < Formula
  desc "Run agent sessions to build, review and land GitHub issues"
  homepage "https://github.com/aminry/crewmill"
  url "https://registry.npmjs.org/crewmill/-/crewmill-0.1.1.tgz"
  version "0.1.1"
  sha256 "e63775f558123f56e1f222ecc7fa87c5189736e0ec6f69d17757e495e60df8d3"
  license "Apache-2.0"

  depends_on "node"
  depends_on "pnpm"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec/"bin/crewmill"
  end

  test do
    assert_match "crewmill #{version}", shell_output("#{bin}/crewmill --version")
  end
end
