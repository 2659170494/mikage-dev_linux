export CC_msys2_mingw64="/C/msys64/mingw64/bin/gcc.exe"
export CXX_msys2_mingw64="/C/msys64/mingw64/bin/g++.exe"
export CC_if_you_need_install_libiconv="/C/w64devkit/bin/gcc.exe"
export CXX_if_you_need_install_libiconv="/C/w64devkit/bin/g++.exe"
export CC="/C/msys64/mingw64/bin/gcc.exe"
export CXX="/C/msys64/mingw64/bin/g++.exe"
mkdir build
cd build
conan install .. -of . --build=missing -s build_type=Debug -o enable_profiler=True
echo "use -DCMAKE_BUILD_TYPE=Debug than will use conan librarys if you want"
cmake .. -G Ninja --toolchain conan_toolchain.cmake -DCMAKE_BUILD_TYPE=Release -DCMAKE_C_COMPILER="/C/msys64/mingw64/bin/gcc.exe" -DCMAKE_CXX_COMPILER="/C/msys64/mingw64/bin/g++.exe" 
ninja && ninja install
cp /C/msys64/mingw64/bin/glslang.dll ./source/
cp /C/msys64/mingw64/bin/libboost_context-mt.dll ./source/
cp /C/msys64/mingw64/bin/libboost_filesystem-mt.dll ./source
cp /C/msys64/mingw64/bin/libboost_iostreams-mt.dll ./source/
cp /C/msys64/mingw64/bin/libboost_program_options-mt.dll ./source/
cp /C/msys64/mingw64/bin/libcryptopp.dll ./source/
cp /C/msys64/mingw64/bin/libfmt-11.dll ./source/
cp /C/msys64/mingw64/bin/libgcc_s_seh-1.dll ./source/
cp /C/msys64/mingw64/bin/libglslang-default-resource-limits.dll ./source/
cp /C/msys64/mingw64/bin/libstdc++-6.dll ./source/
cp /C/msys64/mingw64/bin/libunwind.dll ./source/
cp /C/msys64/mingw64/bin/libwinpthread-1.dll ./source/
cp /C/msys64/mingw64/bin/SDL2.dll ./source/
cp /C/msys64/mingw64/bin/vulkan-1.dll ./source/