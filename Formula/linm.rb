class Linm < Formula
  desc "Lightweight interactive SSH-based file manager"
  homepage "https://github.com/la9527/linm"
  license "MIT"
  head "https://github.com/la9527/linm.git", using: :git

  depends_on "cmake" => :build
  depends_on "pkg-config" => :build
  depends_on "libssh2"

  def install
    # libssh2 경로 힌트(안전장치)
    libssh2_prefix = Formula["libssh2"].opt_prefix

    args = std_cmake_args + [
      "-DCMAKE_PREFIX_PATH=#{libssh2_prefix}",
      # 필요 시 아키 강제 (Apple Silicon에서 혼용될 우려가 있을 때만 켜세요)
      # "-DCMAKE_OSX_ARCHITECTURES=arm64",
    ]

    system "cmake", "-S", ".", "-B", "build", *args
    system "cmake", "--build", "build", "--parallel"
    system "cmake", "--install", "build"
  end


  def caveats
    <<~EOS
      linm has been installed to /opt/homebrew/bin
      Make sure /opt/homebrew/bin is in your PATH:
        export PATH="/opt/homebrew/bin:$PATH"
    EOS
  end

  test do
    # 최소 헬프 호출로 링크 확인 (실행만 되면 OK)
    system "#{bin}/linm", "--help"
  end
end

