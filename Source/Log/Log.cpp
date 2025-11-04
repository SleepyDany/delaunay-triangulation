#include "Log/Log.h"

#include <iostream>
#include <unordered_map>

namespace LogDetails
{
	static std::unordered_map<ELogVerbosity, EConsoleColors> GLogColors {
		{ELogVerbosity::Error, EConsoleColors::Red},
		{ELogVerbosity::Warning, EConsoleColors::Yellow},
		{ELogVerbosity::Log, EConsoleColors::White},
		{ELogVerbosity::Verbose, EConsoleColors::Green}};

	void PrintFormattedLog(
		const char* Category,
		ELogVerbosity Verbosity,
		const std::string& Format,
		const char* File,
		const char* Function,
		size_t Line)
	{
		std::cout << GConsoleColors[GLogColors[Verbosity]]
				  << std::format(
						 "{:%F %T} | {:<10} | {:<7} |   {}   [{}:{}:{}]",
						 std::chrono::system_clock::now(),
						 Category,
						 ToString(Verbosity),
						 Format,
						 File,
						 Function,
						 Line)
				  << GConsoleColors[EConsoleColors::Reset] << '\n';
	}

	void TestFormattedLog()
	{
		LOG(Category1, Error, "{} Hello World! {}%", "BIIIG", 100);
		LOG(Category2, Warning, "{} Hello World! {}%", "BIIIG", 100);
		LOG(Category3, Log, "{} Hello World! {}%", "BIIIG", 100);
		LOG(Category4, Verbose, "{} Hello World! {}%", "BIIIG", 100);
	}
}