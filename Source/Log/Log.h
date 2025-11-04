#pragma once

#include <cassert>
#include <chrono>
#include <format>
#include <string>
#include <vector>

enum ELogVerbosity : std::uint8_t
{
	Error = 0,
	Warning,
	Log,
	Verbose
};

constexpr std::string ToString(ELogVerbosity Verbosity)
{
	switch (Verbosity)
	{
		case ELogVerbosity::Error:
			return "Error";
		case ELogVerbosity::Warning:
			return "Warning";
		case ELogVerbosity::Log:
			return "Log";
		case ELogVerbosity::Verbose:
			return "Verbose";
		default:
			assert(false);
			return "";
	}
}

enum EConsoleColors : std::uint8_t
{
	Reset = 0,

	// ANSI escape codes for colors
	Black,
	Red,
	Green,
	Yellow,
	White,

	// Bright colors
	BrightBlack,
	BrightRed,
	BrightGreen,
	BrightYellow,
	BrightWhite,

	// Background colors
	BgBlack,
	BgRed,
	BgGreen,
	BgYellow,
	BgWhite,
};

const std::vector<std::string> GConsoleColors {
	"\033[0m", // Reset
	"\033[30m", // Black
	"\033[31m", // Red
	"\033[32m", // Green
	"\033[33m", // Yellow
	"\033[37m", // White
	"\033[90m", // Bright black
	"\033[91m", // Bright red
	"\033[92m", // Bright green
	"\033[93m", // Bright yellow
	"\033[97m", // Bright white
	"\033[40m", // Bg black
	"\033[41m", // Bg red
	"\033[42m", // Bg green
	"\033[43m", // Bg yellow
	"\033[47m"}; // Bg white

namespace LogDetails
{
	void PrintFormattedLog(
		const char* Category,
		ELogVerbosity Verbosity,
		const std::string& Format,
		const char* File,
		const char* Function,
		size_t Line);

	void TestFormattedLog();
}

#define LOG(Category, Verbosity, Format, ...) \
	LogDetails::PrintFormattedLog(            \
		#Category,                            \
		ELogVerbosity::Verbosity,             \
		std::format(Format, __VA_ARGS__),     \
		__FILE__,                             \
		__FUNCTION__,                         \
		__LINE__)
