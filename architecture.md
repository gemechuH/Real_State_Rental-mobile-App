# HavenHome - Real Estate App Architecture

## Overview
A comprehensive mobile app for real estate rental and sales with modern UI/UX design, allowing customers to find properties based on their budget with flexible rental periods (daily, weekly, monthly).

## Key Features
1. **Property Listings** - Browse rent & sale properties
2. **Advanced Search & Filters** - Filter by price, location, type, rental period
3. **Property Details** - High-quality images, descriptions, amenities
4. **Favorites** - Save properties for later viewing
5. **User Profiles** - Manage user preferences and saved searches
6. **Budget Calculator** - Help users determine affordability
7. **Contact & Inquiries** - Connect with property owners/agents

## Technical Architecture

### Data Models (`lib/models/`)
- **User** - User profiles and preferences
- **Property** - Property information (rent/sale)
- **PropertyImage** - Property photos
- **Favorite** - User saved properties
- **SearchFilter** - User search preferences
- **Inquiry** - Property inquiries and contact requests

### Services (`lib/services/`)
- **UserService** - User management and preferences
- **PropertyService** - Property CRUD operations
- **FavoriteService** - Manage user favorites
- **SearchService** - Property search and filtering
- **InquiryService** - Handle property inquiries

### UI Structure (`lib/screens/`)
- **HomeScreen** - Main dashboard with featured properties
- **SearchScreen** - Advanced property search and filters
- **PropertyDetailsScreen** - Detailed property view
- **FavoritesScreen** - User's saved properties
- **ProfileScreen** - User profile and settings
- **BudgetCalculatorScreen** - Affordability calculator

### Components (`lib/widgets/`)
- **PropertyCard** - Property listing display
- **SearchBar** - Property search input
- **FilterChips** - Search filter options
- **PropertyImageCarousel** - Image gallery
- **PriceDisplay** - Formatted price display
- **ContactButton** - Property inquiry actions

### Navigation
- Bottom navigation with: Home, Search, Favorites, Profile
- Stack navigation for property details and other screens

## Design System
- **Modern, sleek UI** with generous spacing
- **Custom color palette** avoiding Material Design defaults
- **Elegant typography** using Google Fonts
- **Card-based layouts** for property listings
- **Smooth animations** and transitions
- **Responsive design** for various screen sizes

## Data Storage
- Local storage using SharedPreferences for user preferences
- Sample property data for demonstration
- Structured data models with JSON serialization