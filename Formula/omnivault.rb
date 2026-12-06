class Omnivault < Formula
  desc "Self-hosted multi-library OBLP v1 book server with R2/S3 storage pools and Admin Console"
  homepage "https://github.com/CRACKRAMMER/OmniVault"
  version "1.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/CRACKRAMMER/OmniVault/releases/download/v#{version}/omnivault-v#{version}-macos-aarch64.tar.gz"
      sha256 "09572a017fdf6bd418d6ae273fe375939723478f7c18beb0864eaebbb8314f6c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/CRACKRAMMER/OmniVault/releases/download/v#{version}/omnivault-v#{version}-linux-x86_64-musl.tar.gz"
      sha256 "f8a60d34ae2dad404fa086609e1e668e3367b814ec1edcdb982cb24ee2bb032b"
    end
    on_arm do
      url "https://github.com/CRACKRAMMER/OmniVault/releases/download/v#{version}/omnivault-v#{version}-linux-aarch64-musl.tar.gz"
      sha256 "0923dbd452882ebcdecae9f6836b57cfe8cc473f83a0baf17cbc9b26ddbe75f4"
    end
  end

  def install
    bin.install "omni-vault"
    pkgshare.install "admin" if File.directory?("admin")
    pkgshare.install "admin-library" if File.directory?("admin-library")
    pkgshare.install "restore.py" if File.exist?("restore.py")
    pkgshare.install "deploy" if File.directory?("deploy")
  end

  def post_install
    (var/"omnivault/books").mkpath
  end

  service do
    run [
      opt_bin/"omni-vault",
      "--host", "127.0.0.1",
      "--port", "1430",
      "--storage", var/"omnivault/books",
      "--admin-dir", opt_pkgshare/"admin"
    ]
    keep_alive true
    working_dir var/"omnivault"
    log_path var/"log/omnivault.log"
    error_log_path var/"log/omnivault.log"
  end

  def caveats
    <<~EOS
      Admin Console static assets are installed under:
        #{opt_pkgshare}/admin

      Quick start (Solo mode):
        OMNI_ADMIN_TOKEN="$(openssl rand -base64 32)" \
        OMNI_STORAGE_MASTER_KEY="$(openssl rand -hex 32)" \
        omni-vault --host 127.0.0.1 --port 1430 \
          --storage #{var}/omnivault/books \
          --admin-dir #{opt_pkgshare}/admin
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/omni-vault --version")
  end
end
