class Linm < Formula
  desc "Lightweight interactive SSH-based file manager"
  homepage "https://github.com/la9527/linm"
  license "MIT"
  head "https://github.com/la9527/linm.git", using: :git

  depends_on "cmake" => :build
  depends_on "libssh2"

  def install
    # CMake 빌드 디렉토리 생성
    mkdir "build" do
      system "cmake", "..",
             "-DCMAKE_BUILD_TYPE=Release",
             "-DCMAKE_INSTALL_PREFIX=/opt/local" # ← 지정한 경로
      system "make", "-j#{ENV.make_jobs}"
      system "make", "install"
    end
  end

  def caveats
    <<~EOS
      linm has been installed to /opt/local/bin
      Make sure /opt/local/bin is in your PATH:
        export PATH="/opt/local/bin:$PATH"
    EOS
  end

  test do
    system "/opt/local/bin/linm", "--help"
  end
end

