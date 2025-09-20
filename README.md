# Weather App 🌤️  

This is a **SwiftUI weather application** built as a learning project to practice modern iOS development concepts such as **Combine**, **state management**, and **API integration**.  
The app provides an easy way to check weather conditions either by searching for a city or by using the device’s current location.  

## Key Features  
1. **City Search with Debounce** – Uses Combine to wait until the user finishes typing before making an API request, reducing unnecessary calls.  
2. **Location Support** – Fetches the user’s current location and shows the weather data instantly.  
3. **UserDefaults Integration** – Remembers the last searched city and loads it when the app restarts, ensuring a smoother user experience.  
4. **SwiftUI Navigation** – Clean navigation between the main screen and the city list screen with state-driven updates.  
5. **Combine Data Streams** – Real-time updates and subscription handling for user input and API responses.  

## Purpose of the Project  
This app was built to **practice real-world iOS development techniques** such as:  
- Consuming REST APIs with `URLSession`  
- Managing asynchronous data flow with Combine  
- Persisting simple data locally with `UserDefaults`  
- Implementing SwiftUI navigation patterns  

The focus is on creating a **lightweight, responsive, and beginner-friendly** weather application that also demonstrates best practices for handling user input and API calls.  
