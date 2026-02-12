import '../models/restaurant.dart';

// This is our fake restaurant data
List<Restaurant> sampleRestaurants = [
  Restaurant(
    id: '1',
    name: 'Pizza Palace',
    imageUrl: 'https://images.unsplash.com/photo-1513104890138-7c749659a591?w=500',
    rating: 4.5,
    deliveryTime: 30,
    deliveryFee: 2.99,
    categories: ['Pizza', 'Italian', 'Fast Food'],
  ),
  Restaurant(
    id: '2',
    name: 'Burger House',
    imageUrl: 'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?w=500',
    rating: 4.2,
    deliveryTime: 25,
    deliveryFee: 1.99,
    categories: ['Burgers', 'American', 'Fast Food'],
  ),
  Restaurant(
    id: '3',
    name: 'Sushi World',
    imageUrl: 'https://images.unsplash.com/photo-1579584425555-c3ce17fd4351?w=500',
    rating: 4.8,
    deliveryTime: 40,
    deliveryFee: 3.99,
    categories: ['Sushi', 'Japanese', 'Asian'],
  ),
  Restaurant(
    id: '4',
    name: 'Taco Fiesta',
    imageUrl: 'https://images.unsplash.com/photo-1565299585323-38d6b0865b47?w=500',
    rating: 4.3,
    deliveryTime: 20,
    deliveryFee: 1.49,
    categories: ['Mexican', 'Tacos', 'Fast Food'],
  ),
  Restaurant(
    id: '5',
    name: 'Pasta Paradise',
    imageUrl: 'https://images.unsplash.com/photo-1621996346565-e3dbc646d9a9?w=500',
    rating: 4.6,
    deliveryTime: 35,
    deliveryFee: 2.49,
    categories: ['Italian', 'Pasta', 'Fine Dining'],
  ),
  Restaurant(
    id: '6',
    name: 'Dragon Wok',
    imageUrl: 'https://images.unsplash.com/photo-1585032226651-759b368d7246?w=500',
    rating: 4.4,
    deliveryTime: 30,
    deliveryFee: 2.99,
    categories: ['Chinese', 'Asian', 'Noodles'],
  ),
];