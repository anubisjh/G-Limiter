cmake_minimum_required(VERSION 3.15)
project(GLimiter VERSION 1.0.0)

# Set C++ standard
set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

# Add JUCE
add_subdirectory(C:/JUCE/JUCE/modules ${CMAKE_BINARY_DIR}/JUCE)

# Create VST3 plugin
juce_add_plugin(GLimiter
    COMPANY_NAME "YourCompany"
    PLUGIN_MANUFACTURER_CODE Yoco
    PLUGIN_CODE Glim
    FORMATS VST3 Standalone
    PRODUCT_NAME "G-Limiter"
    VST3_CATEGORIES Fx Mastering
)

# Add source files
target_sources(GLimiter PRIVATE
    Source/PluginProcessor.cpp
    Source/PluginEditor.cpp
    Source/Limiter.cpp
)

# Set compile definitions
target_compile_definitions(GLimiter PUBLIC
    JUCE_WEB_BROWSER=0
    JUCE_USE_CURL=0
    JUCE_VST3_CAN_REPLACE_VST2=0
)

# Link JUCE modules
target_link_libraries(GLimiter PRIVATE
    juce::juce_audio_utils
    juce::juce_audio_processors
    juce::juce_dsp
    juce::juce_gui_extra
)
