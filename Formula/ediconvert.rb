# Generated with JReleaser 1.25.0 at 2026-07-04T20:49:58.101783-04:00

class Ediconvert < Formula
  desc "EDI Convert command line tools"
  homepage "https://datainsight.health/ediconvert-cli/"
  url "https://datainsight.health/ediconvert-cli/ediconvert-2.15.zip"
  version "2.15.1"
  sha256 "99fdba032deae0b878284cc57ff8e71d469ac4a2e2a49f98d5389130a0860104"
  license "LicenseRef-Proprietary"

  depends_on "openjdk@25"

  def install
    libexec.install Dir["*"]
    (bin/"ediconvert").write_env_script libexec/"bin/ediconvert",
      JAVA_HOME: "${JAVA_HOME:-#{Formula["openjdk@25"].opt_libexec}/openjdk.jdk/Contents/Home}"
  end

  test do
    output = shell_output("#{bin}/ediconvert -V")
    assert_match "2.15.1", output
  end
end
