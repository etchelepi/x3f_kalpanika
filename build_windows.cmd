@echo off
rem Build x3f_extract.exe for Windows x64 with Cygwin's mingw-w64 cross compiler.
rem Needs Cygwin packages: make, cmake, git, mingw64-x86_64-gcc-g++, mingw64-x86_64-zlib.
rem First run clones and builds OpenCV 3.4.19 into deps\ (long); later runs only rebuild src\.
rem sys.mk only knows how to cross compile from Linux, so the compilers are given on the command line.
rem Output: bin\windows-x86_64\x3f_extract.exe (unstripped) and x3f_extract_stripped.exe (for deployment).

set CYG=C:\cygwin64\bin\bash.exe
"%CYG%" --login -c "cd ~/x3f_kalpanika && make TARGET=windows-x86_64 CC=x86_64-w64-mingw32-gcc CXX=x86_64-w64-mingw32-g++ CMAKE_TOOLCHAIN=x86_64-w64-mingw32.cmake STRIP=x86_64-w64-mingw32-strip all && x86_64-w64-mingw32-strip -o bin/windows-x86_64/x3f_extract_stripped.exe bin/windows-x86_64/x3f_extract.exe && ls -l bin/windows-x86_64/*.exe"
if errorlevel 1 (echo BUILD FAILED & exit /b 1)
echo Build OK
