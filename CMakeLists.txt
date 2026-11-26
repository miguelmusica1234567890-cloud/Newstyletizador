cmake_minimum_required(VERSION 3.22)

project(Newstyletizador VERSION 1.0.0)

# JUCE se descarga automaticamente la primera vez (necesita Git e Internet).
# Si ya tienes JUCE en tu ordenador puedes cambiarlo por add_subdirectory(ruta/a/JUCE)
include(FetchContent)
FetchContent_Declare(JUCE
    GIT_REPOSITORY https://github.com/juce-framework/JUCE.git
    GIT_TAG        8.0.6
    GIT_SHALLOW    ON)
FetchContent_MakeAvailable(JUCE)

juce_add_plugin(Newstyletizador
    COMPANY_NAME                "Newstyletizador"
    PLUGIN_MANUFACTURER_CODE    Nwst
    PLUGIN_CODE                 Nwsz
    IS_SYNTH                    TRUE
    NEEDS_MIDI_INPUT            TRUE
    NEEDS_MIDI_OUTPUT           FALSE
    IS_MIDI_EFFECT              FALSE
    EDITOR_WANTS_KEYBOARD_FOCUS FALSE
    COPY_PLUGIN_AFTER_BUILD     FALSE
    FORMATS                     VST3 Standalone
    PRODUCT_NAME                "Newstyletizador")

juce_generate_juce_header(Newstyletizador)

juce_add_binary_data(NewstyletizadorAssets SOURCES Resources/logo.png)

target_sources(Newstyletizador PRIVATE
    Source/Dsp.h
    Source/Presets.h
    Source/PluginProcessor.h
    Source/PluginProcessor.cpp
    Source/PluginEditor.h
    Source/PluginEditor.cpp)

target_compile_definitions(Newstyletizador PUBLIC
    JUCE_WEB_BROWSER=0
    JUCE_USE_CURL=0
    JUCE_VST3_CAN_REPLACE_VST2=0
    JUCE_DISPLAY_SPLASH_SCREEN=0)

target_compile_options(Newstyletizador PRIVATE $<$<CXX_COMPILER_ID:MSVC>:/utf-8>)

target_link_libraries(Newstyletizador
    PRIVATE
        NewstyletizadorAssets
        juce::juce_audio_utils
    PUBLIC
        juce::juce_recommended_config_flags
        juce::juce_recommended_lto_flags
        juce::juce_recommended_warning_flags)
