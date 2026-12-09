
# - Find numpy
# Find the native numpy includes
# This module defines
#  NUMPY_INCLUDE_DIR, where to find numpy/arrayobject.h, etc.
#  NUMPY_FOUND, If false, do not try to use numpy headers.
#  NUMPY_VERSION
if( NUMPY_INCLUDE_DIR AND NUMPY_VERSION )
    set (NUMPY_FOUND TRUE)
else()
    if( NUMPY_INCLUDE_DIR )
        # in cache already
        set (NUMPY_FIND_QUIETLY TRUE)
    endif()

    cmake_policy( SET CMP0094 NEW )
    find_package( Python COMPONENTS Interpreter Development NumPy )
    if( Python_NumPy_FOUND )
        set( NUMPY_INCLUDE_DIR ${Python_NumPy_INCLUDE_DIRS} CACHE STRING "Numpy include path" )
        set( NUMPY_VERSION "${Python_NumPy_VERSION}" CACHE STRING "Numpy version")
        set( NUMPY_FOUND TRUE )
    endif()

    if (NUMPY_FOUND)
        if (NOT NUMPY_FIND_QUIETLY)
            message (STATUS "Found Numpy (found version: \"${NUMPY_VERSION}\")")
        endif (NOT NUMPY_FIND_QUIETLY)
    else (NUMPY_FOUND)
        if (NUMPY_FIND_REQUIRED)
            message (FATAL_ERROR "Numpy headers missing")
        endif (NUMPY_FIND_REQUIRED)
    endif (NUMPY_FOUND)

    MARK_AS_ADVANCED (NUMPY_INCLUDE_DIR)
endif()
