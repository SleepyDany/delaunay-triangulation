#include "Render.h"

#include <SFML/Graphics.hpp>

namespace RenderDetails
{
	void TestRender()
	{
		sf::RenderWindow window(sf::VideoMode({800, 600}), "TestRender window");

		while (window.isOpen())
		{
			while (const std::optional event = window.pollEvent())
			{
				if (event->is<sf::Event::Closed>())
				{
					window.close();
				}
			}

			window.clear(sf::Color::Black);
			// window.draw();
			window.display();
		}
	}
}