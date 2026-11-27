-- Sample Data for Demo
INSERT OR IGNORE INTO users (name, email, career) VALUES
('Demo Student', 'demo@careercraft.com', 'Data Scientist'),
('Priya', 'priya@gmail.com', 'Data Analyst');

INSERT OR IGNORE INTO skills (skill_name, category, progress, status, hours, resource) VALUES
('Python', 'Programming', 100, 'done', 40, 'CodeWithHarry'),
('SQL', 'Database', 60, 'learning', 25, 'Apna College'),
('Machine Learning', 'AI', 20, 'todo', 60, 'Andrew Ng'),
('HTML & CSS', 'Web', 50, 'learning', 20, 'Apna College'),
('Excel & Power BI', 'Data', 0, 'todo', 15, 'FreeCodeCamp'),
('Git & GitHub', 'Tools', 70, 'learning', 10, 'Kunal Kushwaha');

INSERT OR IGNORE INTO jobs (title, company, location, salary, skills_required) VALUES
('Data Scientist', 'Google', 'Bangalore', '₹18-24 LPA', 'Python, ML, SQL'),
('Data Analyst', 'Flipkart', 'Remote', '₹8-12 LPA', 'Excel, SQL, Power BI'),
('Python Developer', 'Infosys', 'Mysuru', '₹4-6 LPA', 'Python, Django'),
('ML Intern', 'Zerodha', 'Bangalore', '₹50k/month', 'ML, Python');