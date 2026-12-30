# SPDX-FileCopyrightText: 2024-2026 PCJohn (Jan Pečiva, peciva@fit.vut.cz)
#
# SPDX-License-Identifier: MIT-0

cmake_minimum_required(VERSION 3.16.0)

project(VulkanTutorial)

set(PACKAGES
	1-1-DeviceList
	1-3-DeviceInfo
	1-4-AdvancedInfo
	1-5-LogicalDevice
	2-1-CommandSubmission
	2-2-ComputeShader
	2-3-PipelineCache
	2-4-AdjustedMeasurement
	2-5-TimestampQueries
	2-6-FloatPrecision
	2-7-ArchitectureInfo
	3-1-HelloWindow
	3-2-HelloTriangle
	3-3-VisibleGamut
	3-4-ColorSpaces
	4-1-SpinningTriangle
)

foreach(pkg ${PACKAGES})
	add_subdirectory(${pkg}/code/)
endforeach()

# additional projects disabled by default (uncomment to enable)
# add_subdirectory(1-1-DeviceList/code-hpp/)
# add_subdirectory(1-3-DeviceInfo/code-hpp/)
# add_subdirectory(2-7-ArchitectureInfo/code-cpp/)

set_directory_properties(PROPERTIES VS_STARTUP_PROJECT 1-1-DeviceList)
