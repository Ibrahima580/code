-- Olympic Tourism App Database Schema for Supabase
-- This script creates all the necessary tables for the tourism app

-- Enable UUID extension
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

-- Updated User profiles table for anonymous users
CREATE TABLE IF NOT EXISTS user_profiles (
    id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    country VARCHAR(100),
    language VARCHAR(10) DEFAULT 'en',
    avatar_url TEXT,
    device_id TEXT,
    is_anonymous BOOLEAN DEFAULT true,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- ... existing code for other tables ...

-- Updated indexes for anonymous user system
CREATE INDEX IF NOT EXISTS idx_user_profiles_username ON user_profiles(username);
CREATE INDEX IF NOT EXISTS idx_user_profiles_device_id ON user_profiles(device_id);

-- ... existing code for other indexes ...

-- Updated RLS policies for anonymous users
-- User profiles: users can only see and modify their own profile
CREATE POLICY "Users can view own profile" ON user_profiles
    FOR SELECT USING (auth.uid() = id OR device_id = current_setting('app.device_id', true));

CREATE POLICY "Users can update own profile" ON user_profiles
    FOR UPDATE USING (auth.uid() = id OR device_id = current_setting('app.device_id', true));

CREATE POLICY "Users can insert own profile" ON user_profiles
    FOR INSERT WITH CHECK (auth.uid() = id OR device_id = current_setting('app.device_id', true));

-- ... existing code for other policies ...
