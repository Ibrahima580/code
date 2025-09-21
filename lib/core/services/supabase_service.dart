import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseService {
  static SupabaseService? _instance;
  static SupabaseService get instance => _instance ??= SupabaseService._();
  
  SupabaseService._();
  
  SupabaseClient get client => Supabase.instance.client;
  
  // Initialize Supabase
  static Future<void> initialize({
    required String url,
    required String anonKey,
  }) async {
    await Supabase.initialize(
      url: url,
      anonKey: anonKey,
    );
  }
  
  // User Profile Operations
  Future<Map<String, dynamic>?> getUserProfile(String userId) async {
    try {
      final response = await client
          .from('user_profiles')
          .select()
          .eq('id', userId)
          .single();
      return response;
    } catch (e) {
      print('Error fetching user profile: $e');
      return null;
    }
  }
  
  Future<bool> createUserProfile(Map<String, dynamic> profile) async {
    try {
      await client.from('user_profiles').insert(profile);
      return true;
    } catch (e) {
      print('Error creating user profile: $e');
      return false;
    }
  }
  
  Future<bool> updateUserProfile(String userId, Map<String, dynamic> updates) async {
    try {
      await client
          .from('user_profiles')
          .update(updates)
          .eq('id', userId);
      return true;
    } catch (e) {
      print('Error updating user profile: $e');
      return false;
    }
  }
  
  // Accommodations
  Future<List<Map<String, dynamic>>> getAccommodations({
    String? type,
    double? maxPrice,
    double? minRating,
  }) async {
    try {
      var query = client.from('accommodations').select();
      
      if (type != null && type != 'all') {
        query = query.eq('type', type);
      }
      if (maxPrice != null) {
        query = query.lte('price_per_night', maxPrice);
      }
      if (minRating != null) {
        query = query.gte('rating', minRating);
      }
      
      final response = await query.order('rating', ascending: false);
      return List<Map<String, dynamic>>.from(response);
    } catch (e) {
      print('Error fetching accommodations: $e');
      return [];
    }
  }
  
  // Tourism Sites
  Future<List<Map<String, dynamic>>> getTourismSites({
    String? category,
    bool? isOlympicVenue,
  }) async {
    try {
      var query = client.from('tourism_sites').select();
      
      if (category != null && category != 'all') {
        query = query.eq('category', category);
      }
      if (isOlympicVenue != null) {
        query = query.eq('is_olympic_venue', isOlympicVenue);
      }
      
      final response = await query.order('rating', ascending: false);
      return List<Map<String, dynamic>>.from(response);
    } catch (e) {
      print('Error fetching tourism sites: $e');
      return [];
    }
  }
  
  // Restaurants
  Future<List<Map<String, dynamic>>> getRestaurants({
    String? cuisine,
    String? priceRange,
    double? minRating,
  }) async {
    try {
      var query = client.from('restaurants').select();
      
      if (cuisine != null && cuisine != 'all') {
        query = query.eq('cuisine', cuisine);
      }
      if (priceRange != null && priceRange != 'all') {
        final priceMap = {'budget': '€', 'mid': '€€', 'expensive': '€€€'};
        query = query.eq('price_range', priceMap[priceRange]);
      }
      if (minRating != null) {
        query = query.gte('rating', minRating);
      }
      
      final response = await query.order('rating', ascending: false);
      return List<Map<String, dynamic>>.from(response);
    } catch (e) {
      print('Error fetching restaurants: $e');
      return [];
    }
  }
  
  // Transport Options
  Future<List<Map<String, dynamic>>> getTransportOptions() async {
    try {
      final response = await client
          .from('transport_options')
          .select()
          .order('name');
      return List<Map<String, dynamic>>.from(response);
    } catch (e) {
      print('Error fetching transport options: $e');
      return [];
    }
  }
  
  // Emergency Contacts
  Future<List<Map<String, dynamic>>> getEmergencyContacts() async {
    try {
      final response = await client
          .from('emergency_contacts')
          .select()
          .order('type');
      return List<Map<String, dynamic>>.from(response);
    } catch (e) {
      print('Error fetching emergency contacts: $e');
      return [];
    }
  }
  
  // User Todos
  Future<List<Map<String, dynamic>>> getUserTodos(String userId) async {
    try {
      final response = await client
          .from('user_todos')
          .select()
          .eq('user_id', userId)
          .order('created_at', ascending: false);
      return List<Map<String, dynamic>>.from(response);
    } catch (e) {
      print('Error fetching user todos: $e');
      return [];
    }
  }
  
  Future<bool> createTodo(Map<String, dynamic> todo) async {
    try {
      await client.from('user_todos').insert(todo);
      return true;
    } catch (e) {
      print('Error creating todo: $e');
      return false;
    }
  }
  
  Future<bool> updateTodo(String todoId, Map<String, dynamic> updates) async {
    try {
      await client
          .from('user_todos')
          .update(updates)
          .eq('id', todoId);
      return true;
    } catch (e) {
      print('Error updating todo: $e');
      return false;
    }
  }
  
  Future<bool> deleteTodo(String todoId) async {
    try {
      await client.from('user_todos').delete().eq('id', todoId);
      return true;
    } catch (e) {
      print('Error deleting todo: $e');
      return false;
    }
  }
  
  // Calendar Events
  Future<List<Map<String, dynamic>>> getUserCalendarEvents(String userId) async {
    try {
      final response = await client
          .from('user_calendar_events')
          .select()
          .eq('user_id', userId)
          .order('event_date');
      return List<Map<String, dynamic>>.from(response);
    } catch (e) {
      print('Error fetching calendar events: $e');
      return [];
    }
  }
  
  Future<bool> createCalendarEvent(Map<String, dynamic> event) async {
    try {
      await client.from('user_calendar_events').insert(event);
      return true;
    } catch (e) {
      print('Error creating calendar event: $e');
      return false;
    }
  }
  
  Future<bool> deleteCalendarEvent(String eventId) async {
    try {
      await client.from('user_calendar_events').delete().eq('id', eventId);
      return true;
    } catch (e) {
      print('Error deleting calendar event: $e');
      return false;
    }
  }
  
  // Chat History
  Future<List<Map<String, dynamic>>> getChatHistory(String userId) async {
    try {
      final response = await client
          .from('chat_history')
          .select()
          .eq('user_id', userId)
          .order('created_at');
      return List<Map<String, dynamic>>.from(response);
    } catch (e) {
      print('Error fetching chat history: $e');
      return [];
    }
  }
  
  Future<bool> saveChatMessage(Map<String, dynamic> message) async {
    try {
      await client.from('chat_history').insert(message);
      return true;
    } catch (e) {
      print('Error saving chat message: $e');
      return false;
    }
  }
  
  // User Favorites
  Future<List<Map<String, dynamic>>> getUserFavorites(String userId) async {
    try {
      final response = await client
          .from('user_favorites')
          .select()
          .eq('user_id', userId);
      return List<Map<String, dynamic>>.from(response);
    } catch (e) {
      print('Error fetching user favorites: $e');
      return [];
    }
  }
  
  Future<bool> addToFavorites(String userId, String itemId, String itemType) async {
    try {
      await client.from('user_favorites').insert({
        'user_id': userId,
        'item_id': itemId,
        'item_type': itemType,
      });
      return true;
    } catch (e) {
      print('Error adding to favorites: $e');
      return false;
    }
  }
  
  Future<bool> removeFromFavorites(String userId, String itemId, String itemType) async {
    try {
      await client
          .from('user_favorites')
          .delete()
          .eq('user_id', userId)
          .eq('item_id', itemId)
          .eq('item_type', itemType);
      return true;
    } catch (e) {
      print('Error removing from favorites: $e');
      return false;
    }
  }
  
  // Olympic Events
  Future<List<Map<String, dynamic>>> getOlympicEvents({
    String? sport,
    DateTime? date,
  }) async {
    try {
      var query = client.from('olympic_events').select();
      
      if (sport != null) {
        query = query.eq('sport', sport);
      }
      if (date != null) {
        query = query.eq('event_date', date.toIso8601String().split('T')[0]);
      }
      
      final response = await query.order('event_date').order('event_time');
      return List<Map<String, dynamic>>.from(response);
    } catch (e) {
      print('Error fetching Olympic events: $e');
      return [];
    }
  }
  
  // Weather Data
  Future<Map<String, dynamic>?> getWeatherData(String location) async {
    try {
      final response = await client
          .from('weather_data')
          .select()
          .eq('location', location)
          .order('last_updated', ascending: false)
          .limit(1)
          .single();
      return response;
    } catch (e) {
      print('Error fetching weather data: $e');
      return null;
    }
  }
}
