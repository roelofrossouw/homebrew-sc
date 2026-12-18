class SimplyCppRestServer < Formula
    desc "REST server for simply-cpp"
    homepage "https://github.com/roelofrossouw/simply-cpp-rest-server"
    url "https://github.com/roelofrossouw/simply-cpp-rest-server/archive/refs/tags/v3.2.0.tar.gz"
    sha256 "520570ff699604f267c07847a681a7e4ddfd1b4b2b7a22f2da1e1692901d74f8"
    license "Apache-2.0"

    depends_on "cmake" => :build
    depends_on "simply-cpp"
    depends_on "simply-cpp-net"
    depends_on "simply-cpp-http"
    depends_on "oatpp"
    depends_on "nlohmann-json"
    depends_on "openssl@3"

    def install
        system "cmake", "-S", ".", "-B", "build", "-DSC_REST_SERVER_BUILD_TESTS=OFF", *std_cmake_args
        system "cmake", "--build", "build"
        system "cmake", "--install", "build"
    end
end
