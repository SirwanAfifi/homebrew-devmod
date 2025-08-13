class Devmod < Formula
    desc "Manage development environments with tmux layouts and project profiles"
    homepage "https://github.com/sirwanafifi/devmod"
    version "0.1.0"
  
    # Build-from-source (recommended for taps)
    url "https://github.com/sirwanafifi/devmod/archive/refs/tags/v0.1.0.tar.gz"
    sha256 "8d865c9c79b9a5bcceab6e1c1461b3512e6b78af02416d8558f173430785c619"
    license "MIT"
  
    depends_on "go" => :build
  
    def install
      system "go", "build", *std_go_args(ldflags: "-s -w")
    end
  
    test do
      system "#{bin}/devmod", "--help"
    end
  end