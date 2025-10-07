-- Домашнее задание к лекции "Продвинутая выборка данных"

-- Альбомы

CREATE TABLE IF NOT EXISTS album (
	album_id SERIAL PRIMARY KEY,
	name VARCHAR(80) NOT NULL,
	year INTEGER NOT NULL,
	CHECK (year > 1900 AND year < 2026)
);

-- Исполнители

CREATE TABLE IF NOT EXISTS performer (
	performer_id SERIAL PRIMARY KEY,
	name VARCHAR(80) NOT NULL
);

-- Музыкальные жанры

CREATE TABLE IF NOT EXISTS genre (
	genre_id SERIAL PRIMARY KEY,
	name VARCHAR(80) NOT NULL
);

-- Сборники

CREATE TABLE IF NOT EXISTS collection (
	collection_id SERIAL PRIMARY KEY,
	name VARCHAR(80) NOT NULL,
	year INTEGER NOT NULL,
	CHECK (year > 1900 AND year < 2026)
);

-- Треки

CREATE TABLE IF NOT EXISTS track (
	track_id SERIAL PRIMARY KEY,
	name VARCHAR(80) NOT NULL,
	duration INTEGER NOT NULL,
	album_id INTEGER NOT NULL REFERENCES album(album_id)
);

-- Связь треков и сборников

CREATE TABLE IF NOT EXISTS track_collection (
	track_collection_id SERIAL PRIMARY KEY,
	track_id INTEGER NOT NULL REFERENCES track(track_id),
	collection_id INTEGER NOT NULL REFERENCES collection(collection_id)
);


-- Связь альбомов и исполнителей

CREATE TABLE IF NOT EXISTS album_performer (
	album_performer_id SERIAL PRIMARY KEY,
	album_id INTEGER NOT NULL REFERENCES album(album_id),
	performer_id INTEGER NOT NULL REFERENCES performer(performer_id)
);

-- Связь исполнителей и жанров

CREATE TABLE IF NOT EXISTS performer_genre (
	performer_genre_id SERIAL PRIMARY KEY,	
	performer_id INTEGER NOT NULL REFERENCES performer(performer_id),
	genre_id INTEGER NOT NULL REFERENCES genre(genre_id)
);


