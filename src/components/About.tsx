import { useEffect, useState } from 'react';
import { Download, User } from 'lucide-react';
import { supabase } from '../lib/supabase';
import type { Database } from '../lib/database.types';

type Skill = Database['public']['Tables']['skills']['Row'];

interface SkillsByCategory {
  [category: string]: Skill[];
}

export function About() {
  const [skills, setSkills] = useState<Skill[]>([]);
  const [loading, setLoading] = useState(true);

  useEffect(() => {
    fetchSkills();
  }, []);

  const fetchSkills = async () => {
    try {
      const { data, error } = await supabase
        .from('skills')
        .select('*')
        .order('display_order', { ascending: true });

      if (error) throw error;
      setSkills(data || []);
    } catch (error) {
      console.error('Error fetching skills:', error);
    } finally {
      setLoading(false);
    }
  };

  const skillsByCategory = skills.reduce<SkillsByCategory>((acc, skill) => {
    if (!acc[skill.category]) {
      acc[skill.category] = [];
    }
    acc[skill.category].push(skill);
    return acc;
  }, {});

  return (
    <section id="about" className="py-20 bg-gray-50">
      <div className="container mx-auto px-6">
        <h2 className="text-4xl md:text-5xl font-bold text-gray-900 mb-12 text-center">
          About Me
        </h2>

        <div className="grid md:grid-cols-2 gap-12 items-center mb-16">
          <div>
            <div className="bg-gradient-to-br from-blue-500 to-blue-700 rounded-2xl aspect-square flex items-center justify-center shadow-xl">
              <User size={200} className="text-white opacity-30" />
            </div>
          </div>

          <div>
            <h3 className="text-2xl font-bold text-gray-900 mb-4">
              Full-Stack Developer & Designer
            </h3>
            <p className="text-gray-700 mb-4 leading-relaxed">
              I'm a passionate developer with a keen eye for design and a love for creating
              elegant solutions to complex problems. With over 5 years of experience in web
              development, I specialize in building modern, scalable applications using the
              latest technologies.
            </p>
            <p className="text-gray-700 mb-6 leading-relaxed">
              My journey in tech started with a curiosity about how things work, which evolved
              into a career dedicated to crafting exceptional digital experiences. I believe in
              writing clean, maintainable code and always staying up-to-date with industry
              best practices.
            </p>
            <button className="flex items-center gap-2 px-6 py-3 bg-blue-600 text-white rounded-lg font-semibold hover:bg-blue-700 transition-colors shadow-md">
              <Download size={20} />
              Download Resume
            </button>
          </div>
        </div>

        <div>
          <h3 className="text-3xl font-bold text-gray-900 mb-8 text-center">
            Skills & Expertise
          </h3>

          {loading ? (
            <div className="text-center text-gray-600">Loading skills...</div>
          ) : (
            <div className="space-y-8">
              {Object.entries(skillsByCategory).map(([category, categorySkills]) => (
                <div key={category}>
                  <h4 className="text-xl font-semibold text-gray-800 mb-4">{category}</h4>
                  <div className="grid md:grid-cols-2 gap-4">
                    {categorySkills.map((skill) => (
                      <div key={skill.id} className="bg-white p-4 rounded-lg shadow-sm">
                        <div className="flex justify-between items-center mb-2">
                          <span className="font-medium text-gray-800">{skill.name}</span>
                          <span className="text-sm text-gray-600">{skill.proficiency}%</span>
                        </div>
                        <div className="w-full bg-gray-200 rounded-full h-2">
                          <div
                            className="bg-blue-600 h-2 rounded-full transition-all duration-500"
                            style={{ width: `${skill.proficiency}%` }}
                          ></div>
                        </div>
                      </div>
                    ))}
                  </div>
                </div>
              ))}
            </div>
          )}
        </div>
      </div>
    </section>
  );
}
