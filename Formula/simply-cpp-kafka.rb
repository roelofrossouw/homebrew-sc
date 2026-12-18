class SimplyCppKafka < Formula
    desc "C++20 wrapper around Kafka"
    homepage "https://github.com/roelofrossouw/simply-cpp-kafka"
    url "https://github.com/roelofrossouw/simply-cpp-kafka/archive/refs/tags/v6.0.0.tar.gz"
    sha256 "8d87dafe4f0c638794ddb320a5a6d0f548aa55869b8b7cc472b758f15189eb6b"
    license "Apache-2.0"

    depends_on "cmake" => :build
    depends_on "pkgconf" => :build
    depends_on "simply-cpp"
    depends_on "simply-cpp-net"
    depends_on "librdkafka"

    def install
        system "cmake", "-S", ".", "-B", "build", "-DSC_KAFKA_BUILD_TESTS=OFF", *std_cmake_args
        system "cmake", "--build", "build"
        system "cmake", "--install", "build"
    end
end
