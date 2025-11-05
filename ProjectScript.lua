workspace "DelaunayTriangulation"
    architecture "x64"

    configurations
    {
        "Debug",
        "Release"
    }

    local rootPath = "./"
    local sourcePath = rootPath .. "Source/"
    local binariesPath = rootPath .. "Binaries/"
    local intermediatePath = rootPath .. "Intermediate/"
    local thirdPartyPath = rootPath .. "ThirdParty/"
    local toolsPath = rootPath .. "Tools/"

    local outputDir = "%{cfg.buildcfg}-%{cfg.system}-%{cfg.architecture}"

    local sfmlPath = thirdPartyPath .. "SFML-3.0.2/"
    local tguiPath = thirdPartyPath .. "TGUI-1.11/"

project "Triangulation"
    kind "ConsoleApp"
    language "C++"

    location (rootPath)
    targetdir (binariesPath .. outputDir)
    objdir (intermediatePath .. outputDir)

    defines
    {
        "SFML_STATIC",
        "TGUI_STATIC",
    }

    files
    {
        sourcePath .. "/**.h",
        sourcePath .. "/**.cpp",
    }

    includedirs
    {
        -- project
        sourcePath,

        -- thirdparty
        sfmlPath .. "include/",
        tguiPath .. "include/",
    }

    libdirs
    {
        -- project
        binariesPath,

        -- thirdparty
        sfmlPath .. "lib/",
        sfmlPath .. "bin/",
        tguiPath .. "lib/",
        tguiPath .. "bin/",
    }

    filter "system:windows"
        cppdialect "C++20"
        -- staticruntime "on"
        systemversion "latest"

        links
        {
            "winmm",
            "opengl32",
            "gdi32",
            "freetype",
        }

    filter "configurations:Debug"
        defines
        {
            "_DEBUG"
        }
        symbols "on"
        -- buildoptions "/MTd"

        links
        {
            "sfml-system-s-d",
            "sfml-window-s-d",
            "sfml-graphics-s-d",
            "tgui-s-d",
        }

    filter "configurations:Release"
        defines
        {
            "NDEBUG"
        }
        optimize "on"
        -- buildoptions "/MT"

        links
        {
            "sfml-system-s",
            "sfml-window-s",
            "sfml-graphics-s",
            "tgui-s",
        }


-- Clean action
newaction
{
    trigger = "clean",
    description = "Remove all temporary project files",
    execute = function()
        local removeItems = {
            -- dirs
            "Binaries",
            "Intermediate",
            "Build",
            ".vs",
            ".idea",

            -- project
            "*.sln",
            "*.vcxproj",
            "*.vcxproj.filters",
            "*.vcxproj.user",
        }

        for _, item in ipairs(removeItems) do
            local dirs = os.matchdirs(item)
            for _, dir in ipairs(dirs) do
                if os.isdir(dir) then
                    printf("Removing directory: %s", dir)
                    os.rmdir(dir)
                end
            end

            local files = os.matchfiles(item)
            for _, file in ipairs(files) do
                if os.isfile(file) then
                    printf("Removing file: %s", file)
                    os.remove(file)
                end
            end
        end
    end
}