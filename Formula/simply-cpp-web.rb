class SimplyCppWeb < Formula
    desc "C++20 web formats: XML as JSON and back on libxml2, PHP serialize() as JSON, HTML entities, Markdown as HTML (md4c)"
    homepage "https://github.com/roelofrossouw/simply-cpp-web"
    url "https://github.com/roelofrossouw/simply-cpp-web/archive/refs/tags/v4.0.0.tar.gz"
    sha256 "566c4bfd1422a40c4a45b56d90b62362e48ee86684be4b162f1bc0e36e852f51"
    license "Apache-2.0"

    depends_on "cmake" => :build
    depends_on "simply-cpp"
    depends_on "md4c"

    def install
        system "cmake", "-S", ".", "-B", "build", "-DSC_WEB_BUILD_TESTS=OFF", *std_cmake_args
        system "cmake", "--build", "build"
        system "cmake", "--install", "build"
    end
end
