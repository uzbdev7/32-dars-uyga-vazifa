CREATE TABLE tournaments (
    id INTEGER not null,
    tournament_name VARCHAR(100) not null,
    start_date DATE not null,
    end_date DATE not null,
    status VARCHAR(20) not null
)

CREATE TABLE football_clubs (
    id INTEGER,
    club_name VARCHAR(100) not null,
    city VARCHAR(100) not null,
    country VARCHAR(100) not null,
    founder_year INTEGER,
)

CREATE TABLE tourenamet_groups (
    id INTEGER,
    group_name VARCHAR(100) NOT NULL,
    tournament_id INTEGER REFERENCES tournaments(id),
    create_at TIMESTAMP
)

CREATE TABLE teams (
    id INTEGER,
    team_name VARCHAR(100) not null REFERENCES tournament_groups(group_name),
    club_id INTEGER REFERENCES football_clubs(id),
    group_id INTEGER REFERENCES tournament_groups(id),
    coach_name VARCHAR(100)
)

CREATE TABLE players (
    id INTEGER,
    full_name VARCHAR(100) not null,
    date_of_birth DATE not null,
    position VARCHAR(50),
    team_id INTEGER REFERENCES teams(id),
    jersey_number INTEGER
)

CREATE TABLE match_fixtures (
    id INTEGER,
    match_date TIMESTAMP not null,
    venue VARCHAR(100),
    home_team_id INTEGER REFERENCES teams(id),
    away_team_id INTEGER REFERENCES teams(id),
    home_score INTEGER,
    away_score INTEGER,
    tournament_id INTEGER REFERENCES tournaments(id),
    match_status VARCHAR(20)
)

