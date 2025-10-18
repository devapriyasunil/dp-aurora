export type Json =
  | string
  | number
  | boolean
  | null
  | { [key: string]: Json | undefined }
  | Json[]

export interface Database {
  public: {
    Tables: {
      projects: {
        Row: {
          id: string
          title: string
          description: string
          long_description: string | null
          thumbnail_url: string | null
          live_url: string | null
          github_url: string | null
          technologies: string[]
          category: string
          display_order: number
          featured: boolean
          created_at: string
          updated_at: string
        }
        Insert: {
          id?: string
          title: string
          description: string
          long_description?: string | null
          thumbnail_url?: string | null
          live_url?: string | null
          github_url?: string | null
          technologies?: string[]
          category: string
          display_order?: number
          featured?: boolean
          created_at?: string
          updated_at?: string
        }
        Update: {
          id?: string
          title?: string
          description?: string
          long_description?: string | null
          thumbnail_url?: string | null
          live_url?: string | null
          github_url?: string | null
          technologies?: string[]
          category?: string
          display_order?: number
          featured?: boolean
          created_at?: string
          updated_at?: string
        }
      }
      skills: {
        Row: {
          id: string
          name: string
          category: string
          proficiency: number
          icon: string | null
          display_order: number
          created_at: string
        }
        Insert: {
          id?: string
          name: string
          category: string
          proficiency?: number
          icon?: string | null
          display_order?: number
          created_at?: string
        }
        Update: {
          id?: string
          name?: string
          category?: string
          proficiency?: number
          icon?: string | null
          display_order?: number
          created_at?: string
        }
      }
      contact_submissions: {
        Row: {
          id: string
          name: string
          email: string
          subject: string
          message: string
          submitted_at: string
          read: boolean
        }
        Insert: {
          id?: string
          name: string
          email: string
          subject: string
          message: string
          submitted_at?: string
          read?: boolean
        }
        Update: {
          id?: string
          name?: string
          email?: string
          subject?: string
          message?: string
          submitted_at?: string
          read?: boolean
        }
      }
    }
  }
}
