-- Portfolio Database Schema
-- Users table for admin access
CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Contact form submissions
CREATE TABLE contact_submissions (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL,
    subject VARCHAR(200) NOT NULL,
    message TEXT NOT NULL,
    submission_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_read BOOLEAN DEFAULT FALSE,
    ip_address VARCHAR(45)
);

-- Projects table
CREATE TABLE projects (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    description TEXT NOT NULL,
    short_description VARCHAR(300),
    technologies JSON,
    live_demo_url VARCHAR(255),
    github_url VARCHAR(255),
    image_url VARCHAR(255),
    featured BOOLEAN DEFAULT FALSE,
    project_date DATE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Testimonials table
CREATE TABLE testimonials (
    id INT AUTO_INCREMENT PRIMARY KEY,
    client_name VARCHAR(100) NOT NULL,
    company VARCHAR(100),
    position VARCHAR(100),
    testimonial_text TEXT NOT NULL,
    avatar_url VARCHAR(255),
    rating INT CHECK (rating >= 1 AND rating <= 5),
    featured BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Skills table
CREATE TABLE skills (
    id INT AUTO_INCREMENT PRIMARY KEY,
    skill_name VARCHAR(50) NOT NULL,
    skill_category VARCHAR(50),
    proficiency_level INT CHECK (proficiency_level >= 1 AND proficiency_level <= 10),
    display_order INT DEFAULT 0,
    is_active BOOLEAN DEFAULT TRUE
);

-- Site settings table
CREATE TABLE site_settings (
    id INT AUTO_INCREMENT PRIMARY KEY,
    setting_key VARCHAR(50) UNIQUE NOT NULL,
    setting_value TEXT,
    setting_type VARCHAR(20) DEFAULT 'text'
);

-- Insert default skills
INSERT INTO skills (skill_name, skill_category, proficiency_level, display_order) VALUES
('JavaScript', 'Programming', 9, 1),
('React', 'Frontend', 8, 2),
('Node.js', 'Backend', 8, 3),
('Three.js', '3D Graphics', 7, 4),
('WebGL', 'Graphics', 7, 5),
('CSS3', 'Frontend', 9, 6),
('UI/UX Design', 'Design', 8, 7),
('Cybersecurity', 'Security', 7, 8),
('Python', 'Programming', 7, 9),
('PHP', 'Backend', 7, 10);

-- Insert sample projects
INSERT INTO projects (title, short_description, description, technologies, live_demo_url, github_url, image_url, featured, project_date) VALUES
(
    'Neon Grid System',
    'A responsive CSS framework with cyberpunk styling and neon effects',
    'A comprehensive CSS framework designed specifically for cyberpunk-themed websites. Features include neon glow effects, grid systems optimized for futuristic layouts, and customizable color schemes. The framework is built with SASS and includes JavaScript components for interactive elements.',
    '["CSS3", "SASS", "JavaScript", "Webpack"]',
    'https://neongrid.demo',
    'https://github.com/alexryder/neon-grid',
    '/images/neon-grid.jpg',
    TRUE,
    '2023-10-15'
),
(
    'Cyber Dashboard',
    'Interactive admin dashboard with real-time data visualization',
    'A cutting-edge admin dashboard featuring real-time data visualization, customizable widgets, and cyberpunk-inspired UI components. Includes WebSocket integration for live updates and D3.js for advanced charting capabilities.',
    '["React", "D3.js", "WebSockets", "Node.js", "Express"]',
    'https://cyberdash.demo',
    'https://github.com/alexryder/cyber-dashboard',
    '/images/cyber-dash.jpg',
    TRUE,
    '2023-08-22'
),
(
    'VR Experience Portal',
    'WebGL-based portal for immersive VR experiences in browser',
    'An innovative WebGL application that provides immersive VR experiences directly in the web browser. Features include WebXR integration, custom GLSL shaders for neon effects, and responsive design that works across desktop and mobile devices.',
    '["Three.js", "WebXR", "GLSL", "JavaScript", "WebGL"]',
    'https://vrportal.demo',
    'https://github.com/alexryder/vr-portal',
    '/images/vr-portal.jpg',
    TRUE,
    '2023-11-05'
);

-- Insert sample testimonials
INSERT INTO testimonials (client_name, company, position, testimonial_text, rating, featured) VALUES
(
    'Jordan Davis',
    'NeonCorp',
    'CEO',
    'Alex''s work on our cyberpunk-themed web application was exceptional. The attention to detail and futuristic aesthetic perfectly captured our vision. The project was delivered on time and exceeded our expectations.',
    5,
    TRUE
),
(
    'Sam Morgan',
    'TechNova',
    'Product Manager',
    'The interactive elements and smooth animations in the dashboard Alex created have significantly improved our user engagement metrics. Their technical expertise and creative approach made all the difference.',
    5,
    TRUE
),
(
    'Avery Ross',
    'FutureLabs',
    'Creative Director',
    'Working with Alex was a game-changer for our brand. The futuristic portfolio they built perfectly represents our innovative approach and has helped us attract new clients in the tech industry.',
    5,
    TRUE
);

-- Insert site settings
INSERT INTO site_settings (setting_key, setting_value, setting_type) VALUES
('site_title', 'Zuheb Portfolio | Fresher Developer', 'text'),
('admin_email', 'zuheb@port.dev', 'email'),
('contact_email', 'zuhebk433@gmail.com', 'email'),
('phone_number', '+81 3 1234 5678', 'text'),
('location', 'Hyderabad, Begumpet ', 'text'),
('availability', 'Mon - Fri, 9:00 - 18:00', 'text'),
('github_url', 'https://github.com/alexryder', 'url'),
('linkedin_url', 'https://linkedin.com/in/alexryder', 'url'),
('twitter_url', 'https://twitter.com/alexryder', 'url'),
('codepen_url', 'https://codepen.io/alexryder', 'url');
