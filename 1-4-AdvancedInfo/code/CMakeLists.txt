# SPDX-FileCopyrightText: 2024-2026 PCJohn (Jan Pečiva, peciva@fit.vut.cz)
#
# SPDX-License-Identifier: MIT-0

set(APP_NAME 1-4-AdvancedInfo)

project(${APP_NAME})

set(APP_SOURCES
	main.cpp
	vkg.cpp
)

set(APP_INCLUDES
	vkg.h
)

# target
add_executable(${APP_NAME} ${APP_SOURCES} ${APP_INCLUDES})
set_property(TARGET ${APP_NAME} PROPERTY CXX_STANDARD 20)
