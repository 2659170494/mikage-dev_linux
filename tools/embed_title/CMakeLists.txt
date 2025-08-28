add_executable(embed_title main.cpp)

find_library(boost_options_LIB boost_program_options-mt /usr/lib /usr/local/lib /opt/homebrew/lib)
if(NOT boost_options_LIB)
    message(FATAL_ERROR "boost_options is not found!")
endif()
target_link_libraries(embed_title framework ${boost_options_LIB})

find_library(boost_filesystem_LIB boost_filesystem-mt /usr/lib /usr/local/lib /opt/homebrew/lib)
if(NOT boost_filesystem_LIB)
    message(FATAL_ERROR "boost_filesystem is not found!")
endif()
target_link_libraries(embed_title framework ${boost_filesystem_LIB})

# find_path(boost_system_INCLUDE boost/system.hpp /usr/include /usr/local/include /opt/homebrew/include)
# find_library(boost_system_LIB boost_system-mt /usr/lib /usr/local/lib /opt/homebrew/lib)
# if(NOT boost_system_INCLUDE OR NOT boost_system_LIB)
#     message(FATAL_ERROR "boost_system is not found!")
# endif()
# target_link_libraries(embed_title framework ${boost_system_LIB})
# target_include_directories(embed_title framework ${boost_system_INCLUDE})

find_library(fmt_options_LIB fmt /usr/lib /usr/local/lib /opt/homebrew/lib)
if(NOT fmt_options_LIB)
    message(FATAL_ERROR "fmt is not found!")
endif()
target_link_libraries(embed_title framework ${fmt_options_LIB})

target_link_libraries(embed_title framework platform) # boost_program_options boost_filesystem boost_system fmt_includes
