class SimplyCppXml < Formula
    desc "C++20 XML reading on libxml2: documents, elements, attributes and children as STL-style ranges, and the CSS declarations of a style attribute"
    homepage "https://github.com/roelofrossouw/simply-cpp-xml"
    url "https://github.com/roelofrossouw/simply-cpp-xml/archive/refs/tags/v1.0.0.tar.gz"
    sha256 "b01258b0a79dfde38aeb2d81ba8d681c642c740eef72448e51deebf28587a155"
    license "Apache-2.0"

    depends_on "cmake" => :build
    depends_on "simply-cpp"

    def install
        system "cmake", "-S", ".", "-B", "build", "-DSC_XML_BUILD_TESTS=OFF", *std_cmake_args
        system "cmake", "--build", "build"
        system "cmake", "--install", "build"
    end
end
