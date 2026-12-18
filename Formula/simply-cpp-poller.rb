class SimplyCppPoller < Formula
    desc "C++20 poll-and-publish framework for pollers: schedule and pacing, retries and backoff, sessions, per-device state, rate limits, Kafka publishing, figures and the systemd service around them"
    homepage "https://github.com/roelofrossouw/simply-cpp-poller"
    url "https://github.com/roelofrossouw/simply-cpp-poller/archive/refs/tags/v1.1.0.tar.gz"
    sha256 "1a8bb6d79f77c0a477b16dccfafa2c16453a6cd8aaab752f2a6a48a8827727c9"
    license "Apache-2.0"

    depends_on "cmake" => :build
    depends_on "simply-cpp"
    depends_on "simply-cpp-http"
    depends_on "simply-cpp-kafka"
    depends_on "simply-cpp-rest-server"

    def install
        system "cmake", "-S", ".", "-B", "build", "-DSC_POLLER_BUILD_TESTS=OFF", *std_cmake_args
        system "cmake", "--build", "build"
        system "cmake", "--install", "build"
    end
end
