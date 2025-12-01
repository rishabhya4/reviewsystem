/*
  # Create Reviews Table

  1. New Tables
    - `reviews`
      - `id` (uuid, primary key) - Unique identifier for each review
      - `username` (text, required) - Name of the reviewer
      - `comment` (text, required) - Review comment text
      - `rating` (integer, required) - Star rating from 1 to 5
      - `created_at` (timestamptz) - Timestamp of when review was submitted
  
  2. Security
    - Enable RLS on `reviews` table
    - Add policy for anyone to read reviews (public access)
    - Add policy for anyone to insert reviews (public submissions allowed)
  
  3. Notes
    - Rating is constrained between 1 and 5
    - Comments have a minimum length requirement enforced at application level
    - Timestamps are automatically set on creation
*/

CREATE TABLE IF NOT EXISTS reviews (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  username text NOT NULL,
  comment text NOT NULL,
  rating integer NOT NULL CHECK (rating >= 1 AND rating <= 5),
  created_at timestamptz DEFAULT now()
);

ALTER TABLE reviews ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Anyone can read reviews"
  ON reviews FOR SELECT
  TO anon, authenticated
  USING (true);

CREATE POLICY "Anyone can submit reviews"
  ON reviews FOR INSERT
  TO anon, authenticated
  WITH CHECK (true);