
# Travel Overviewer Platform

## Project Description
The Travel Overviewer Platform is a Flutter application designed to help users manage and visualize their trips. The application allows users to:  
- View an overview of all done or planned trips.  
- Add new trips quickly and efficiently.  
- View statistics and insights about their travel patterns.  

## Deployment URL
The application is deployed at:  https://whimsical-quokka-e9cea4.netlify.app/ 

## Project Structure
lib/
├─ screens/ # This contains all the screens
├─ widgets/ # This contains the form, and the custom scaffield
├─ controller/ # This contains the access to the Hive storage, and controls the list of trips that is shown. It also has a submit handler, and handles the dynamic adding of stops within a trip
├─ constants/ # This has the breakpoint data and a method to show different grids
├─ model/ # This contains the class of stop and trip, as well as putting it to JSON
├─ main.dart # This is the main page

## Notes
- The application uses **CustomScaffold** to limit the maximum width of content on large screens, which is 2000px, ensuring a consistent and readable layout with screens of high reoslution. 
- It leverages **GetX** for routing and state management, and **Hive** for local data storage.

## How to Use the Application

1. **Dashboard**  
   - After opening the app, you will see a dashboard with a list of all trips.  
   - The left drawer menu can be used to navigate between screens.  
   - the + icon can be used to add a trip

2. **Add a New Trip**  
   - Click the **floating action button** (`+`) at the bottom right of the screen.  
   - It can also be accessed from the drawer menu
   - Fill in the trip details in the form and save.  

3. **View Statistics**  
   - Open the left drawer menu and select **Statistics** to see insights about your trips.  

4. **Navigation**  
   - Use the drawer on the left to switch between the **Trip Overview**, **Add Trip**, and **Statistics** screens.  
   -Wwhen within a screen, you can select the back button


