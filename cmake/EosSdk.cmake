# SPDX-License-Identifier: MIT
# Imports the EOS SDK library of the target platform as the target Eos::Sdk: Windows x86 or macOS.

if (APPLE)
    set(GENONLINE_EOS_SDK_PLATFORM "macOS")
    set(GENONLINE_EOS_SDK_RUNTIME "${GENONLINE_EOS_SDK_DIR}/Bin/libEOSSDK-Mac-Shipping.dylib")
    set(GENONLINE_EOS_SDK_REQUIRED "${GENONLINE_EOS_SDK_DIR}/Include/eos_sdk.h" "${GENONLINE_EOS_SDK_RUNTIME}")
else()
    set(GENONLINE_EOS_SDK_PLATFORM "Windows x86")
    set(GENONLINE_EOS_SDK_RUNTIME "${GENONLINE_EOS_SDK_DIR}/Bin/EOSSDK-Win32-Shipping.dll")
    set(GENONLINE_EOS_SDK_IMPLIB "${GENONLINE_EOS_SDK_DIR}/Lib/EOSSDK-Win32-Shipping.lib")
    set(GENONLINE_EOS_SDK_REQUIRED "${GENONLINE_EOS_SDK_DIR}/Include/eos_sdk.h" "${GENONLINE_EOS_SDK_RUNTIME}" "${GENONLINE_EOS_SDK_IMPLIB}")
endif()

foreach(required IN LISTS GENONLINE_EOS_SDK_REQUIRED)
    if (NOT EXISTS "${required}")
        message(FATAL_ERROR "The EOS SDK is incomplete for ${GENONLINE_EOS_SDK_PLATFORM}: ${required} is missing. Set GENONLINE_EOS_SDK_DIR to a folder with Include, Lib and Bin.")
    endif()
endforeach()

add_library(eos_sdk SHARED IMPORTED GLOBAL)
set_target_properties(eos_sdk PROPERTIES
    IMPORTED_LOCATION "${GENONLINE_EOS_SDK_RUNTIME}"
    INTERFACE_INCLUDE_DIRECTORIES "${GENONLINE_EOS_SDK_DIR}/Include")
if (DEFINED GENONLINE_EOS_SDK_IMPLIB)
    set_target_properties(eos_sdk PROPERTIES IMPORTED_IMPLIB "${GENONLINE_EOS_SDK_IMPLIB}")
endif()
add_library(Eos::Sdk ALIAS eos_sdk)
