class Oav < Formula
  desc "OpenAPI Validator CLI for linting, generating, and compiling OpenAPI specs locally"
  homepage "https://github.com/entur/openapi-validator"
  version "0.8.0"
  license "EUPL-1.2"

  # version and sha256 values are updated automatically by .github/workflows/release.yml on each cli release.

  on_macos do
    on_intel do
      url "https://github.com/entur/openapi-validator/releases/download/cli-v#{version}/oav-#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "03d59e8b47ebc9b08dcd04497924f1580238ef3e9789d0e6d73a440b437cec77"
    end

    on_arm do
      url "https://github.com/entur/openapi-validator/releases/download/cli-v#{version}/oav-#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "854b05896d08d979c490dd8a06c220427334747ab9a8a78ef274fc4200cac388"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/entur/openapi-validator/releases/download/cli-v#{version}/oav-#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e34596f85c04fe68f81daef9f4366ac105941f88c2bf9a53c20d96cbbfff56bd"
    end
  end

  def install
    bin.install "oav"
    generate_completions_from_executable(bin/"oav", "completions", "generate")
  end

  test do
    assert_match "OpenAPI Validator", shell_output("#{bin}/oav --help")
  end
end
