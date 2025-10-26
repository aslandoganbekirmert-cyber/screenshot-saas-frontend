import { createClient } from '@supabase/supabase-js';

const supabaseUrl = 'https://zknmizsvqnzameeycqjf.supabase.co';
const supabaseAnonKey = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Inprbm1penN2cW56YW1lZXljcWpmIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjE0MTM4MTQsImV4cCI6MjA3Njk4OTgxNH0.zGQoPjLoYYlYfhQNvfiYs4PteXclg72xrPdyWR7pfZE';

export const supabase = createClient(supabaseUrl, supabaseAnonKey);
