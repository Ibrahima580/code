-- Sample data for Olympic Tourism App
-- This script inserts sample data for testing and demonstration

-- Insert sample accommodations
INSERT INTO accommodations (name, type, description, address, latitude, longitude, price_per_night, rating, amenities, contact_info) VALUES
('Hotel Olympic Paris', 'hotel', 'Luxury hotel near Olympic venues with modern amenities', '123 Rue de Rivoli, 75001 Paris', 48.8566, 2.3522, 250.00, 4.5, '["wifi", "pool", "gym", "restaurant", "spa"]', '{"phone": "+33 1 42 60 34 12", "email": "info@hoteloympicparis.com"}'),
('Hostel Backpackers Central', 'hostel', 'Budget-friendly hostel in the heart of Paris', '45 Rue des Martyrs, 75009 Paris', 48.8767, 2.3387, 35.00, 4.2, '["wifi", "kitchen", "laundry", "common_room"]', '{"phone": "+33 1 48 78 87 76", "email": "hello@backpackerscentral.com"}'),
('Apartment Seine View', 'apartment', 'Modern apartment with beautiful Seine river views', '78 Quai de la Tournelle, 75005 Paris', 48.8506, 2.3522, 180.00, 4.7, '["wifi", "kitchen", "balcony", "washing_machine"]', '{"phone": "+33 6 12 34 56 78", "email": "contact@seineview.fr"}'),
('Budget Inn Montmartre', 'hotel', 'Affordable hotel near Sacré-Cœur with great city views', '12 Rue Lepic, 75018 Paris', 48.8846, 2.3354, 85.00, 4.0, '["wifi", "breakfast", "24h_reception"]', '{"phone": "+33 1 46 06 72 85", "email": "info@budgetinnmontmartre.com"}');

-- Insert sample tourism sites
INSERT INTO tourism_sites (name, category, description, address, latitude, longitude, opening_hours, ticket_price, rating, is_olympic_venue, contact_info) VALUES
('Eiffel Tower', 'monument', 'Iconic iron lattice tower and symbol of Paris', 'Champ de Mars, 5 Avenue Anatole France, 75007 Paris', 48.8584, 2.2945, '{"monday": "09:30-23:45", "tuesday": "09:30-23:45", "wednesday": "09:30-23:45", "thursday": "09:30-23:45", "friday": "09:30-23:45", "saturday": "09:30-23:45", "sunday": "09:30-23:45"}', 29.40, 4.6, false, '{"phone": "+33 8 92 70 12 39", "website": "www.toureiffel.paris"}'),
('Louvre Museum', 'museum', 'World''s largest art museum and historic monument', 'Rue de Rivoli, 75001 Paris', 48.8606, 2.3376, '{"monday": "closed", "tuesday": "09:00-18:00", "wednesday": "09:00-21:45", "thursday": "09:00-18:00", "friday": "09:00-21:45", "saturday": "09:00-18:00", "sunday": "09:00-18:00"}', 17.00, 4.5, false, '{"phone": "+33 1 40 20 50 50", "website": "www.louvre.fr"}'),
('Stade de France', 'stadium', 'National stadium and Olympic venue for athletics and rugby', '93200 Saint-Denis', 48.9244, 2.3601, '{"varies": "event_dependent"}', 0.00, 4.3, true, '{"phone": "+33 1 55 93 00 00", "website": "www.stadefrance.com"}'),
('Notre-Dame Cathedral', 'monument', 'Medieval Catholic cathedral (currently under restoration)', '6 Parvis Notre-Dame, 75004 Paris', 48.8530, 2.3499, '{"currently": "closed_for_restoration"}', 0.00, 4.4, false, '{"website": "www.notredamedeparis.fr"}'),
('Arc de Triomphe', 'monument', 'Triumphal arch honoring those who fought for France', 'Place Charles de Gaulle, 75008 Paris', 48.8738, 2.2950, '{"daily": "10:00-23:00"}', 13.00, 4.5, false, '{"phone": "+33 1 55 37 73 77", "website": "www.paris-arc-de-triomphe.fr"});

-- Insert sample restaurants
INSERT INTO restaurants (name, cuisine, description, address, latitude, longitude, price_range, rating, opening_hours, contact_info) VALUES
('Le Petit Bistro', 'French', 'Traditional French bistro with authentic Parisian atmosphere', '15 Rue des Rosiers, 75004 Paris', 48.8571, 2.3594, '€€€', 4.8, '{"tuesday": "12:00-14:30,19:00-22:30", "wednesday": "12:00-14:30,19:00-22:30", "thursday": "12:00-14:30,19:00-22:30", "friday": "12:00-14:30,19:00-23:00", "saturday": "12:00-14:30,19:00-23:00", "sunday": "12:00-14:30,19:00-22:30", "monday": "closed"}', '{"phone": "+33 1 42 77 76 17", "email": "reservation@lepetitbistro.fr"}'),
('Sakura Sushi', 'Japanese', 'Fresh sushi and Japanese cuisine in modern setting', '28 Rue Saint-Anne, 75001 Paris', 48.8656, 2.3354, '€€', 4.6, '{"daily": "12:00-14:30,18:30-22:30"}', '{"phone": "+33 1 42 61 93 27", "email": "info@sakurasushi.fr"}'),
('Mama Mia Pizzeria', 'Italian', 'Authentic Italian pizzas made in wood-fired oven', '42 Rue de la Huchette, 75005 Paris', 48.8527, 2.3447, '€€', 4.7, '{"daily": "11:30-23:30"}', '{"phone": "+33 1 43 26 42 85", "email": "contact@mamamiaparis.com"}'),
('Dragon Palace', 'Chinese', 'Traditional Chinese restaurant with Peking duck specialty', '35 Avenue de Choisy, 75013 Paris', 48.8292, 2.3570, '€€', 4.4, '{"daily": "12:00-14:30,19:00-22:30"}', '{"phone": "+33 1 45 84 18 88", "email": "info@dragonpalace.fr"}'),
('Burger House', 'American', 'Gourmet burgers and American comfort food', '67 Boulevard Saint-Germain, 75005 Paris', 48.8508, 2.3522, '€', 4.2, '{"daily": "11:00-24:00"}', '{"phone": "+33 1 43 25 67 89", "email": "hello@burgerhouse.paris"});

-- Insert sample transport options
INSERT INTO transport_options (name, type, description, route_info, schedule, pricing) VALUES
('Metro Line 1', 'metro', 'Automated metro line connecting east and west Paris', '{"stations": ["Château de Vincennes", "Bérault", "Saint-Mandé", "Nation", "Reuilly-Diderot", "Gare de Lyon", "Bastille", "Saint-Paul", "Hôtel de Ville", "Châtelet", "Louvre-Rivoli", "Palais-Royal", "Tuileries", "Concorde", "Champs-Élysées", "George V", "Charles de Gaulle-Étoile", "Argentine", "Porte Maillot", "Les Sablons", "Pont de Neuilly", "Esplanade de La Défense", "La Défense"]}', '{"frequency": "2-7 minutes", "first_train": "05:30", "last_train": "01:15"}', '{"single_ticket": 1.90, "day_pass": 7.50, "weekly_pass": 22.80}'),
('Bus Line 42', 'bus', 'Bus line connecting Gare du Nord to Pont de Levallois', '{"route": "Gare du Nord - République - Châtelet - Pont Neuf - Saint-Germain - Pont de Levallois"}', '{"frequency": "8-15 minutes", "first_bus": "06:00", "last_bus": "21:30"}', '{"single_ticket": 1.90, "day_pass": 7.50}'),
('Vélib'' Bike Share', 'bike', 'Public bike sharing system throughout Paris', '{"stations": "1400+ stations", "coverage": "Paris and surrounding areas"}', '{"availability": "24/7", "max_rental": "30 minutes free"}', '{"day_pass": 5.00, "weekly_pass": 15.00, "annual": 37.20}'),
('Taxi G7', 'taxi', 'Official taxi service with mobile app booking', '{"coverage": "Paris and Île-de-France", "booking": "app, phone, street"}', '{"availability": "24/7"}', '{"base_fare": 2.60, "per_km": 1.06, "waiting_time": 35.00}');

-- Insert sample emergency contacts
INSERT INTO emergency_contacts (name, type, phone_number, address, description, language_support) VALUES
('Police Emergency', 'police', '17', 'Emergency dispatch', 'National emergency number for police', '["fr", "en"]'),
('Medical Emergency (SAMU)', 'medical', '15', 'Emergency dispatch', 'Medical emergency and ambulance services', '["fr", "en"]'),
('Fire Department', 'fire', '18', 'Emergency dispatch', 'Fire department and rescue services', '["fr", "en"]'),
('European Emergency Number', 'general', '112', 'Emergency dispatch', 'European-wide emergency number', '["fr", "en", "de", "es", "it"]'),
('Tourist Police', 'police', '+33 1 53 71 53 71', '12-14 Rond-Point des Champs-Élysées, 75008 Paris', 'Specialized police unit for tourists', '["fr", "en", "es", "de", "it", "ja", "zh", "ar"]'),
('US Embassy', 'embassy', '+33 1 43 12 22 22', '2 Avenue Gabriel, 75008 Paris', 'United States Embassy in France', '["en", "fr"]'),
('UK Embassy', 'embassy', '+33 1 44 51 31 00', '35 Rue du Faubourg Saint-Honoré, 75008 Paris', 'British Embassy in France', '["en", "fr"]'),
('Poison Control', 'medical', '+33 1 40 05 48 48', 'Emergency dispatch', '24/7 poison control center', '["fr", "en"]');

-- Insert sample Olympic events
INSERT INTO olympic_events (event_name, sport, venue, event_date, event_time, description, venue_address, venue_latitude, venue_longitude) VALUES
('Men''s 100m Final', 'Athletics', 'Stade de France', '2024-08-04', '21:50:00', 'The fastest men on earth compete for Olympic gold', '93200 Saint-Denis', 48.9244, 2.3601),
('Women''s Marathon', 'Athletics', 'Paris Streets', '2024-08-11', '08:00:00', 'Marathon through the streets of Paris', 'Hôtel de Ville, 75004 Paris', 48.8566, 2.3522),
('Swimming Finals', 'Swimming', 'Paris La Défense Arena', '2024-07-30', '19:30:00', 'Swimming finals with world records expected', '99 Jardin de l''Arche, 92000 Nanterre', 48.8951, 2.2364),
('Basketball Final', 'Basketball', 'Bercy Arena', '2024-08-10', '15:30:00', 'Men''s basketball gold medal game', '8 Boulevard de Bercy, 75012 Paris', 48.8387, 2.3779),
('Tennis Finals', 'Tennis', 'Roland Garros', '2024-08-03', '14:00:00', 'Tennis singles and doubles finals', '2 Avenue Gordon Bennett, 75016 Paris', 48.8467, 2.2517);

-- Insert sample weather data (current conditions)
INSERT INTO weather_data (location, temperature, humidity, wind_speed, weather_condition, weather_description, forecast_data) VALUES
('Paris, France', 22.5, 65, 12.3, 'Partly Cloudy', 'Partly cloudy with occasional sunshine', '{"today": {"high": 25, "low": 18, "condition": "partly_cloudy"}, "tomorrow": {"high": 27, "low": 20, "condition": "sunny"}, "day_after": {"high": 23, "low": 16, "condition": "rainy"}}');
