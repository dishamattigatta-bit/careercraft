# CareerCraft - Full Stack App | Python + Flask + SQLite (DBMS)
from flask import Flask, render_template, request, jsonify, send_from_directory
import sqlite3, os

app = Flask(__name__)

# --- DATABASE SETUP (DBMS) ---
def get_db():
    conn = sqlite3.connect('careercraft.db')
    conn.row_factory = sqlite3.Row
    return conn

def init_db():
    db = get_db()
    # Load tables from sql/ folder - Professional way!
    with open('sql/schema.sql') as f:
        db.executescript(f.read())
    with open('sql/data.sql') as f:
        db.executescript(f.read())
    db.commit()
    db.close()
    print("Database loaded from sql/ folder!")
   
init_db()

# --- ROUTES (Pages) ---
@app.route('/')
def home():
    return send_from_directory('.', 'index.html')

@app.route('/<page>')
def pages(page):
    if os.path.exists(page):
        return send_from_directory('.', page)
    return "Page not found - 404"

# --- API: Get Skills from DBMS ---
@app.route('/api/skills')
def api_skills():
    db = get_db()
    rows = db.execute('SELECT * FROM skills').fetchall()
    db.close()
    return jsonify([dict(r) for r in rows])

# --- API: Update Skill in DBMS ---
@app.route('/api/skill/update', methods=['POST'])
def update_skill():
    data = request.json
    db = get_db()
    db.execute('UPDATE skills SET progress=?, status=? WHERE skill_name=?', (data['progress'], data['status'], data['skill_name']))
    db.commit()
    db.close()
    return jsonify({"success": True, "message": f"{data['skill_name']} saved in Database! ✅"})

# --- API: Save New User ---
@app.route('/api/user', methods=['POST'])
def add_user():
    data = request.json
    db = get_db()
    db.execute('INSERT INTO users (name, email, career) VALUES (?,?,?)', (data['name'], data['email'], data['career']))
    db.commit()
    db.close()
    return jsonify({"success": True})

if __name__ == '__main__':
    import os
    port = int(os.environ.get('PORT', 5000))
    app.run(host='0.0.0.0', port=port)