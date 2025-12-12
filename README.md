# Waletani Ceklok - Flutter-Based Attendance Tracking System                    
                                                                                
A Flutter mobile application for tracking attendance and movement counts across 
multiple locations using camera-based monitoring.                               
                                                                                
## Why This Repository                                                          
                                                                                
This repository provides a mobile solution for organizations that need to:      
- Monitor attendance across multiple locations (RBWs)                           
- Track in/out movement counts via camera feeds                                 
- View real-time statistics and charts                                          
- Manage attendance data with Firebase integration                              
                                                                                
## Background                                                                   
                                                                                
Waletani Ceklok was designed for educational institutions and organizations that
require:                                                                        
- Multi-location attendance tracking                                            
- Camera-based verification systems                                             
- Simple mobile interface for administrators                                    
- Firebase backend for data persistence                                         
                                                                                
## Use Cases                                                                    
                                                                                
1. **School Attendance Monitoring**: Track student attendance across different  
classrooms/buildings                                                            
2. **Event Management**: Monitor participant flow at large events with multiple 
entry points                                                                    
3. **Workplace Tracking**: Employee attendance across different office locations
                                                                                
## Quick Start                                                                  
                                                                                
```bash                                                                         
flutter pub get                                                                 
flutter run                                                                     
                                                                                


Installation and Usage                                                          

Prerequisites                                                                   

 • Flutter SDK (latest stable version)                                          
 • Android Studio/Xcode for mobile development                                  
 • Firebase project setup                                                       

Setup                                                                           

 1 Clone this repository                                                        
 2 Run flutter pub get to install dependencies                                  
 3 Configure Firebase:                                                          
    • Add your google-services.json to android/app/                             
    • Update Firebase configuration in lib/firebase_options.dart                
 4 Build and run: flutter run                                                   

Features                                                                        

 • RBW (Location) management                                                    
 • Camera-based attendance tracking                                             
 • Real-time count updates                                                      
 • Statistical charts and visualizations                                        
 • Firebase data persistence                                                    


Development Progress                                                            

Current implementation includes:                                                

 • ✅ Flutter UI with Material Design                                           
 • ✅ Firebase Firestore integration                                            
 • ✅ RBW and Camera data models                                                
 • ✅ Basic attendance counting logic                                           
 • ✅ Chart visualization placeholders                                          


What This Repository Doesn't Yet Solve                                          

 1 Complete Camera Integration: Camera feed processing is simulated             
 2 Advanced Analytics: Basic counting without ML-based recognition              
 3 Offline Mode: Limited offline functionality                                  
 4 User Authentication: Basic Firebase setup without auth flows                 


Contributing                                                                    

Contributions are welcome! Please:                                              

 1 Fork the repository                                                          
 2 Create a feature branch                                                      
 3 Submit a pull request                                                        


License                                                                         

This project is licensed under the Apache License 2.0.                          

