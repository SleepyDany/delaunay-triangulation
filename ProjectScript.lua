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

project "Triangulation"
    kind "ConsoleApp"
    language "C++"

    location (rootPath)
    targetdir (binariesPath .. outputDir)
    objdir (intermediatePath .. outputDir)

    files
    {
        sourcePath .. "/**.h",
        sourcePath .. "/**.cpp"
    }

    includedirs
    {
        "Source"
    }

    filter "system:windows"
        cppdialect "C++20"
        staticruntime "On"
        systemversion "latest"

    filter "configurations:Debug"
        defines
        {
            "DEBUG"
        }
        symbols "On"
        buildoptions "/MTd"

    filter "configurations:Release"
        defines
        {
            "NDEBUG"
        }
        optimize "On"
        buildoptions "/MT"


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

            -- solution
            "*.sln",
            "*.vcxproj",
            "*.vcxproj.filter",
            "*.vcxproj.user"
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