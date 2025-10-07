-- Домашнее задание к лекции "Продвинутая выборка данных"

-- Задание 2

-- 2.1 Название и продолжительность самого длительного трека

SELECT name, duration FROM track
WHERE duration = (SELECT MAX(duration) FROM track);

-- 2.2 Название треков, продолжительность которых не менее 3,5 минут 

SELECT name FROM track
WHERE duration >= 210;

-- 2.3 Название сборников, вышедших с 2018 по 2020 год включительно

SELECT name FROM collection
WHERE year >= 2018 AND year <= 2020;

-- 2.4 Исполнители, чьё имя состоит из одного слова

SELECT name FROM performer
WHERE RTRIM(LTRIM(name)) NOT LIKE '% %' 

-- 2.5 Названия треков, которые содержат слово "мой" или "my"

SELECT name FROM track
WHERE lower(name) LIKE '%my%' or lower(name) LIKE '%мой%';

-- Задание 3

-- 3.1 Количество исполнителей в каждом жанре

SELECT genre.name, COUNT(*) FROM performer
JOIN performer_genre ON performer.performer_id = performer_genre.performer_id
JOIN genre ON performer_genre.genre_id = genre.genre_id
GROUP BY genre.genre_id;

-- 3.2 Количество треков, вошедших в альбомы 2019-2020 годов

SELECT COUNT(*) FROM track
JOIN album ON track.album_id = album.album_id
WHERE year BETWEEN 2019 AND 2020;

-- 3.3 Средняя продолжительность треков по каждому альбому

SELECT album.name, AVG(track.duration) FROM track
JOIN album ON track.album_id = album.album_id
GROUP BY album.name

-- 3.4 Все исполнители, которые не выпустили альбомы в 2020 году

SELECT performer.name FROM performer
JOIN album_performer ON performer.performer_id = album_performer.performer_id
JOIN album ON album_performer.album_id = album.album_id
WHERE album.year <> 2020
GROUP BY performer.performer_id;

-- 3.5 Названия сборников, в которых присутствует конкретный исполнитель - Луи Армстронг

SELECT collection.name FROM collection
JOIN track_collection ON collection.collection_id = track_collection.collection_id
JOIN track ON track_collection.track_id = track.track_id
JOIN album ON track.album_id = album.album_id
JOIN album_performer ON album.album_id = album_performer.album_id
JOIN performer ON album_performer.performer_id = performer.performer_id
WHERE performer.name LIKE 'Луи Армстронг'
GROUP BY collection.collection_id;

