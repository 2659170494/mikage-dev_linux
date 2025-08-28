add_executable(3dsx_to_cia main.cpp)
cmake_minimum_required(VERSION 3.15)
include(FindPkgConfig)
set(BOOST_COMPONENTS context filesystem iostreams program_options thread)
find_package(Boost 1.84.0 REQUIRED COMPONENTS ${BOOST_COMPONENTS})

# find_package(cryptopp)
# if (NOT cryptopp_FOUND)
#     pkg_search_module(cryptopp REQUIRED IMPORTED_TARGET cryptopp libcryptopp)
#     add_library(cryptopp::cryptopp ALIAS PkgConfig::cryptopp)
# endif()
# # https://github.com/weidai11/cryptopp/issues/249#issuecomment-2509168357

find_path(CRYPTOPP_INCLUDE cryptopp/cryptlib.h /usr/include /usr/local/include /opt/homebrew/include)
find_library(CRYPTOPP_LIB cryptopp /usr/lib /usr/local/lib /opt/homebrew/lib)
if(NOT CRYPTOPP_INCLUDE OR NOT CRYPTOPP_LIB)
    message(FATAL_ERROR "Crypto++ is not found!")
endif()
target_link_libraries(3dsx_to_cia PRIVATE ${CRYPTOPP_LIB})
target_include_directories(3dsx_to_cia PRIVATE ${CRYPTOPP_INCLUDE})

find_path(boost_options_INCLUDE boost/program_options.hpp /usr/include /usr/local/include /opt/homebrew/include)
find_library(boost_options_LIB boost_program_options-mt /usr/lib /usr/local/lib /opt/homebrew/lib)
if(NOT boost_options_INCLUDE OR NOT boost_options_LIB)
    message(FATAL_ERROR "boost_options is not found!")
endif()
target_link_libraries(3dsx_to_cia PRIVATE ${boost_options_LIB})
target_include_directories(3dsx_to_cia PRIVATE ${boost_options_INCLUDE})
target_link_libraries(3dsx_to_cia PRIVATE framework platform Boost::boost Boost::program_options)# cryptopp::cryptopp 
