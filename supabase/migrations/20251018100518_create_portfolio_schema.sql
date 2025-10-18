/*
  # Personal Portfolio Website Database Schema

  1. New Tables
    - `projects`
      - `id` (uuid, primary key)
      - `title` (text) - Project title
      - `description` (text) - Brief project description
      - `long_description` (text) - Detailed project information
      - `thumbnail_url` (text) - Project image URL
      - `live_url` (text, nullable) - Live demo link
      - `github_url` (text, nullable) - GitHub repository link
      - `technologies` (text array) - Technologies used
      - `category` (text) - Project category/type
      - `display_order` (integer) - Order for displaying projects
      - `featured` (boolean) - Whether to feature on homepage
      - `created_at` (timestamptz) - Creation timestamp
      - `updated_at` (timestamptz) - Last update timestamp
    
    - `skills`
      - `id` (uuid, primary key)
      - `name` (text) - Skill name
      - `category` (text) - Skill category (e.g., Frontend, Backend, Tools)
      - `proficiency` (integer) - Skill level 1-100
      - `icon` (text, nullable) - Icon name for display
      - `display_order` (integer) - Order for displaying skills
      - `created_at` (timestamptz) - Creation timestamp
    
    - `contact_submissions`
      - `id` (uuid, primary key)
      - `name` (text) - Sender name
      - `email` (text) - Sender email
      - `subject` (text) - Message subject
      - `message` (text) - Message content
      - `submitted_at` (timestamptz) - Submission timestamp
      - `read` (boolean) - Whether message has been read
  
  2. Security
    - Enable RLS on all tables
    - Public read access for `projects` and `skills`
    - Public insert access for `contact_submissions`
    - Only authenticated users can manage projects and skills
*/

-- Create projects table
CREATE TABLE IF NOT EXISTS projects (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  title text NOT NULL,
  description text NOT NULL,
  long_description text,
  thumbnail_url text,
  live_url text,
  github_url text,
  technologies text[] DEFAULT '{}',
  category text NOT NULL,
  display_order integer DEFAULT 0,
  featured boolean DEFAULT false,
  created_at timestamptz DEFAULT now(),
  updated_at timestamptz DEFAULT now()
);

-- Create skills table
CREATE TABLE IF NOT EXISTS skills (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  name text NOT NULL,
  category text NOT NULL,
  proficiency integer DEFAULT 50,
  icon text,
  display_order integer DEFAULT 0,
  created_at timestamptz DEFAULT now()
);

-- Create contact_submissions table
CREATE TABLE IF NOT EXISTS contact_submissions (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  name text NOT NULL,
  email text NOT NULL,
  subject text NOT NULL,
  message text NOT NULL,
  submitted_at timestamptz DEFAULT now(),
  read boolean DEFAULT false
);

-- Enable Row Level Security
ALTER TABLE projects ENABLE ROW LEVEL SECURITY;
ALTER TABLE skills ENABLE ROW LEVEL SECURITY;
ALTER TABLE contact_submissions ENABLE ROW LEVEL SECURITY;

-- RLS Policies for projects (public read, authenticated write)
CREATE POLICY "Anyone can view projects"
  ON projects FOR SELECT
  USING (true);

CREATE POLICY "Authenticated users can insert projects"
  ON projects FOR INSERT
  TO authenticated
  WITH CHECK (true);

CREATE POLICY "Authenticated users can update projects"
  ON projects FOR UPDATE
  TO authenticated
  USING (true)
  WITH CHECK (true);

CREATE POLICY "Authenticated users can delete projects"
  ON projects FOR DELETE
  TO authenticated
  USING (true);

-- RLS Policies for skills (public read, authenticated write)
CREATE POLICY "Anyone can view skills"
  ON skills FOR SELECT
  USING (true);

CREATE POLICY "Authenticated users can insert skills"
  ON skills FOR INSERT
  TO authenticated
  WITH CHECK (true);

CREATE POLICY "Authenticated users can update skills"
  ON skills FOR UPDATE
  TO authenticated
  USING (true)
  WITH CHECK (true);

CREATE POLICY "Authenticated users can delete skills"
  ON skills FOR DELETE
  TO authenticated
  USING (true);

-- RLS Policies for contact_submissions (public insert only)
CREATE POLICY "Anyone can submit contact form"
  ON contact_submissions FOR INSERT
  WITH CHECK (true);

CREATE POLICY "Authenticated users can view submissions"
  ON contact_submissions FOR SELECT
  TO authenticated
  USING (true);

CREATE POLICY "Authenticated users can update submissions"
  ON contact_submissions FOR UPDATE
  TO authenticated
  USING (true)
  WITH CHECK (true);

-- Insert sample projects
INSERT INTO projects (title, description, long_description, technologies, category, display_order, featured) VALUES
('E-Commerce Platform', 'Full-stack online shopping platform with payment integration', 'A comprehensive e-commerce solution featuring user authentication, product catalog, shopping cart, and secure payment processing using Stripe.', ARRAY['React', 'Node.js', 'PostgreSQL', 'Stripe'], 'Web Application', 1, true),
('Task Management App', 'Collaborative project management tool with real-time updates', 'Real-time task management application with team collaboration features, drag-and-drop interface, and deadline tracking.', ARRAY['React', 'TypeScript', 'Supabase', 'Tailwind CSS'], 'Web Application', 2, true),
('Portfolio Website', 'Personal portfolio showcasing projects and skills', 'Modern, responsive portfolio website built with React and TypeScript, featuring project galleries, contact forms, and smooth animations.', ARRAY['React', 'TypeScript', 'Vite', 'Tailwind CSS'], 'Website', 3, true);

-- Insert sample skills
INSERT INTO skills (name, category, proficiency, display_order) VALUES
('React', 'Frontend', 90, 1),
('TypeScript', 'Frontend', 85, 2),
('JavaScript', 'Frontend', 95, 3),
('Tailwind CSS', 'Frontend', 88, 4),
('Node.js', 'Backend', 80, 5),
('PostgreSQL', 'Backend', 75, 6),
('Supabase', 'Backend', 82, 7),
('Git', 'Tools', 90, 8),
('Figma', 'Design', 70, 9),
('REST APIs', 'Backend', 85, 10);