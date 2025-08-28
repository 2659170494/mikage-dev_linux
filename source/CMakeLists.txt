add_subdirectory(framework)
add_subdirectory(platform)
add_subdirectory(video_core)

# Prefer Conan-provided packages over system ones
set(CMAKE_FIND_PACKAGE_PREFER_CONFIG TRUE)

add_executable(mikage)
target_sources(mikage PRIVATE
               display.cpp
               gdb_stub.cpp
               interpreter.cpp
               input.cpp
               ipc.cpp
               memory.cpp
               pica.cpp
               os.cpp
               os_console.cpp
               os_hypervisor.cpp
               os_serialization.cpp
               session.cpp
               settings.cpp
               arm/processor_default.cpp
               arm/thumb.cpp
               framework/console.cpp
               gui-sdl/main.cpp
               hardware/dsp.cpp
               loader/firm.cpp
               loader/gamecard.cpp
               loader/host_file.cpp
               processes/act.cpp
               processes/am.cpp
               processes/am_hpv.cpp
               processes/cam.cpp
               processes/cdc.cpp
               processes/cecd.cpp
               processes/cfg_hpv.cpp
               processes/csnd.cpp
               processes/dlp.cpp
               processes/dsp.cpp
               processes/dsp_hpv.cpp
               processes/dummy.cpp
               processes/errdisp.cpp
               processes/fake_process.cpp
               processes/friend.cpp
               processes/fs.cpp
               processes/fs_common.cpp
               processes/fs_hpv.cpp
               processes/gpio.cpp
               processes/hid.cpp
               processes/http.cpp
               processes/i2c.cpp
               processes/mcu.cpp
               processes/mic.cpp
               processes/ndm.cpp
               processes/ns.cpp
               processes/ns_hpv.cpp
               processes/news.cpp
               processes/nwm.cpp
               processes/pdn.cpp
               processes/ps.cpp
               processes/ptm.cpp
               processes/pxi.cpp
               processes/pxi_fs.cpp
               processes/pxi_fs_host_file.cpp
               processes/ro_hpv.cpp
               processes/sm_hpv.cpp
               processes/ssl.cpp
               ui/installer.cpp
               ui/key_database.cpp
               utility/simple_tcp.cpp)


if (Pistache_FOUND)
    target_sources(mikage PRIVATE
               debug_server.cpp
               debug/jit.cpp
               debug/os.cpp)
endif()

target_include_directories(mikage PUBLIC .)
target_link_libraries(mikage PRIVATE framework platform video_core)
target_link_libraries(mikage PRIVATE vulkan-util)
target_link_libraries(mikage PRIVATE teakra)

# find_package(cryptopp REQUIRED)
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
target_link_libraries(mikage PRIVATE ${CRYPTOPP_LIB})
target_include_directories(mikage PRIVATE ${CRYPTOPP_INCLUDE})
# target_link_libraries(mikage PRIVATE cryptopp::cryptopp)

# find_path(fmt_INCLUDE boost/program_options.hpp /usr/include /usr/local/include /opt/homebrew/include)
find_library(fmt_options_LIB fmt /usr/lib /usr/local/lib /opt/homebrew/lib)
if(NOT fmt_options_LIB)
    message(FATAL_ERROR "fmt is not found!")
endif()
target_link_libraries(mikage PRIVATE ${fmt_options_LIB})

find_path(boost_options_INCLUDE boost/program_options.hpp /usr/include /usr/local/include /opt/homebrew/include)
find_library(boost_options_LIB boost_program_options-mt /usr/lib /usr/local/lib /opt/homebrew/lib)
if(NOT boost_options_INCLUDE OR NOT boost_options_LIB)
    message(FATAL_ERROR "boost_options is not found!")
endif()
target_link_libraries(mikage PRIVATE ${boost_options_LIB})
target_include_directories(mikage PRIVATE ${boost_options_INCLUDE})

find_library(boost_iostreams_LIB boost_iostreams-mt /usr/lib /usr/local/lib /opt/homebrew/lib)
if(NOT boost_iostreams_LIB)
    message(FATAL_ERROR "boost_iostreams is not found!")
endif()
target_link_libraries(mikage PRIVATE ${boost_iostreams_LIB})

find_library(boost_filesystem_LIB boost_filesystem-mt /usr/lib /usr/local/lib /opt/homebrew/lib)
if(NOT boost_filesystem_LIB)
    message(FATAL_ERROR "boost_filesystem is not found!")
endif()
target_link_libraries(mikage PRIVATE ${boost_filesystem_LIB})

find_library(boost_context_LIB boost_context-mt /usr/lib /usr/local/lib /opt/homebrew/lib)
if(NOT boost_context_LIB)
    message(FATAL_ERROR "boost_context is not found!")
endif()
target_link_libraries(mikage PRIVATE ${boost_context_LIB})

find_library(vulkan_LIB vulkan-1.lib /usr/lib /usr/local/lib /opt/homebrew/lib)
if(NOT vulkan_LIB)
    message(FATAL_ERROR "vulkan is not found!")
endif()
target_link_libraries(mikage PRIVATE ${vulkan_LIB})

find_library(glslang_LIB glslang /usr/lib /usr/local/lib /opt/homebrew/lib)
if(NOT glslang_LIB)
    message(FATAL_ERROR "glslang is not found!")
endif()
target_link_libraries(mikage PRIVATE ${glslang_LIB})

find_library(glslang-default-resource-limits_LIB glslang-default-resource-limits /usr/lib /usr/local/lib /opt/homebrew/lib)
if(NOT glslang-default-resource-limits_LIB)
    message(FATAL_ERROR "glslang-default-resource-limits is not found!")
endif()
target_link_libraries(mikage PRIVATE ${glslang-default-resource-limits_LIB})

find_library(SPIRV-Tools_LIB SPIRV-Tools /usr/lib /usr/local/lib /opt/homebrew/lib)
if(NOT SPIRV-Tools_LIB)
    message(FATAL_ERROR "SPIRV-Tools is not found!")
endif()
target_link_libraries(mikage PRIVATE ${SPIRV-Tools_LIB})

find_library(SDL2_LIB SDL2 /usr/lib /usr/local/lib /opt/homebrew/lib)
if(NOT SDL2_LIB)
    message(FATAL_ERROR "SDL2 is not found!")
endif()
target_link_libraries(mikage PRIVATE ${SDL2_LIB})

find_library(xxhash_LIB xxhash /usr/lib /usr/local/lib /opt/homebrew/lib)
if(NOT xxhash_LIB)
    message(FATAL_ERROR "xxhash is not found!")
endif()
target_link_libraries(mikage PRIVATE ${xxhash_LIB})

find_library(libunwind_LIB unwind /usr/lib /usr/local/lib /opt/homebrew/lib)
if(NOT libunwind_LIB)
    message(FATAL_ERROR "libunwind is not found!")
endif()
target_link_libraries(mikage PRIVATE ${libunwind_LIB})

# std::filesystem library must explicitly be linked on older stdlibc++ versions.
# If needed, set this variable to stdc++fs or c++fs depending on the standard library used.
if (STD_FILESYSTEM_LIBRARY)
    target_link_libraries(mikage PRIVATE ${STD_FILESYSTEM_LIBRARY})
endif ()



target_link_libraries(mikage PRIVATE Boost::boost Boost::context Boost::filesystem Boost::iostreams Boost::program_options Boost::thread)

if (Pistache_FOUND)
    target_link_libraries(mikage PRIVATE Pistache::Pistache)
endif()


target_link_libraries(mikage PRIVATE SDL2::SDL2)

target_link_libraries(mikage PRIVATE spdlog::spdlog)
target_link_libraries(mikage PRIVATE Tracy::TracyClient)

target_link_libraries(mikage PRIVATE Ws2_32)
target_link_libraries(mikage PRIVATE Mswsock)