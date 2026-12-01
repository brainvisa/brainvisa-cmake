# This file defines the following variables:
#
# SPHINXBUILD_EXECUTABLE - Path and filename of the sphinx-build command line executable.
#
# SPHINX_VERSION - The version of sphinx found expressed as a 6 digit hex number
#     suitable for comparision as a string.
#

if( SPHINX_VERSION )
  # Sphinx is already found, do nothing
  set(SPHINX_FOUND TRUE)
else()
  cmake_policy( SET CMP0094 NEW )
  find_package( Python REQUIRED )
  execute_process( COMMAND ${CMAKE_TARGET_SYSTEM_PREFIX} ${Python_EXECUTABLE}
                           -m sphinx -h
                   OUTPUT_QUIET
                   RESULT_VARIABLE _SPHINX_RES )
  if( _SPHINX_RES EQUAL 0 )
    set( SPHINXBUILD_EXECUTABLE ${Python_EXECUTABLE} -m sphinx
         CACHE STRING "Target sphinx executable path" )
  endif()

  mark_as_advanced( SPHINXBUILD_EXECUTABLE )
  if(SPHINXBUILD_EXECUTABLE)
    if(CMAKE_CROSSCOMPILING AND WIN32)
        find_package(Wine)
    endif()
    execute_process(COMMAND ${CMAKE_TARGET_SYSTEM_PREFIX} ${Python_EXECUTABLE} -c
    "from __future__ import print_function;
import sphinx; 
ver = [int(x) for x in sphinx.__version__.split('.')];
print('%x' % (ver[0] * 0x10000 + ver[1] * 0x100 + ver[2]))"
                    OUTPUT_VARIABLE SPHINX_VERSION
                    OUTPUT_STRIP_TRAILING_WHITESPACE)
    set( SPHINX_VERSION "${SPHINX_VERSION}" CACHE STRING "Version of sphinx module" FORCE )
    mark_as_advanced( SPHINX_VERSION )
  endif()

  if(SPHINXBUILD_EXECUTABLE AND SPHINX_VERSION)
    set( SPHINX_FOUND TRUE )
  else()
    set(SPHINX_FOUND FALSE)
    if( SPHINX_FIND_REQUIRED )
        message( SEND_ERROR "Sphinx was not found." )
    else()
      if(NOT SPHINX_FIND_QUIETLY)
        message(STATUS "Sphinx was not found.")
      endif()
    endif()

  endif()
endif()

