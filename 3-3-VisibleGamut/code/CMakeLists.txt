# SPDX-FileCopyrightText: 2022-2026 PCJohn (Jan Pečiva, peciva@fit.vut.cz)
#
# SPDX-License-Identifier: MIT-0

set(APP_NAME 3-3-VisibleGamut)

project(${APP_NAME})

set(APP_SOURCES
	main.cpp
)

set(APP_INCLUDES
)

set(APP_SHADERS
	shaders/Axes.vert
	shaders/ChromacityDiagram-CIE2006.vert
	shaders/SrgbColorSpace.vert
	shaders/BlackColor.frag
	shaders/InterpolatedColor.frag
	shaders/WhiteColor.frag
)

# executable
add_executable(${APP_NAME} ${APP_SOURCES} ${APP_INCLUDES})

# vkg and shaders
include(vkgMacros.cmake)
vkg_configure(${APP_NAME} vkg.hpp vkg.cpp)
vkg_add_shaders(${APP_NAME} "${APP_SHADERS}")

# VulkanWindow
include("VulkanWindow.cmake")
VulkanWindowConfigure(${APP_NAME})

# target
set_property(TARGET ${APP_NAME} PROPERTY CXX_STANDARD 20)
