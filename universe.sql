--
-- PostgreSQL database dump
--

-- Dumped from database version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)
-- Dumped by pg_dump version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

DROP DATABASE universe;
--
-- Name: universe; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE universe WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE universe OWNER TO freecodecamp;

\connect universe

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(20),
    type text,
    constellation text,
    distance_ly integer,
    magn numeric NOT NULL,
    milky_way boolean
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.galaxy_galaxy_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galaxy_galaxy_id_seq OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.galaxy_galaxy_id_seq OWNED BY public.galaxy.galaxy_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(20),
    origin_name text,
    discovery_year integer NOT NULL,
    mass numeric,
    collision_course boolean,
    planet_id integer NOT NULL
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.moon_moon_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.moon_moon_id_seq OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.moon_moon_id_seq OWNED BY public.moon.moon_id;


--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(20),
    class text,
    size_r integer NOT NULL,
    num_moons numeric,
    is_dwarf boolean,
    star_id integer NOT NULL
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.planet_planet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planet_planet_id_seq OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.planet_planet_id_seq OWNED BY public.planet.planet_id;


--
-- Name: planet_types; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet_types (
    planet_types_id integer NOT NULL,
    name character varying(20),
    description text,
    key integer NOT NULL
);


ALTER TABLE public.planet_types OWNER TO freecodecamp;

--
-- Name: planet_types_planet_types_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.planet_types_planet_types_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planet_types_planet_types_id_seq OWNER TO freecodecamp;

--
-- Name: planet_types_planet_types_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.planet_types_planet_types_id_seq OWNED BY public.planet_types.planet_types_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(20),
    type text,
    ly_away integer NOT NULL,
    temp_k numeric,
    galaxy_id integer NOT NULL
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.star_star_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.star_star_id_seq OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.star_star_id_seq OWNED BY public.star.star_id;


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_galaxy_id_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_moon_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_planet_id_seq'::regclass);


--
-- Name: planet_types planet_types_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet_types ALTER COLUMN planet_types_id SET DEFAULT nextval('public.planet_types_planet_types_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 'barred spiral', 'I forgot to delete this variable', 0, 1150000000000, true);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 'barred spiral', 'I forgot to delete this variable', 25, 1500000000000, false);
INSERT INTO public.galaxy VALUES (3, 'Alcyoneus', 'radio', 'Lynx', 422, 2435324, false);
INSERT INTO public.galaxy VALUES (4, 'Ambartsumian Knot', 'tidal', 'Ursa Major', 623, 3242, false);
INSERT INTO public.galaxy VALUES (5, 'Antennae Galaxies', 'colliding', 'Corvus', 2345, 64532, false);
INSERT INTO public.galaxy VALUES (6, 'Black Eye', 'spiral', 'Coma berenices', 793542, 563423, false);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Phobos', 'fear', 1877, 10600000000000000, true, 3);
INSERT INTO public.moon VALUES (2, 'Deimos', 'dread', 1877, 1510000000000000, false, 3);
INSERT INTO public.moon VALUES (3, 'Ganymede', 'young boy disguised as an eagle(Greek mythology)', 1610, 148190000000000000000000, false, 4);
INSERT INTO public.moon VALUES (4, 'Callisto', 'woman turned into a bear by Zeus in Greek mythology', 1610, 107593800000000000000000, false, 4);
INSERT INTO public.moon VALUES (5, 'Io', 'mortal woman transformed into a cow during a marital dispute between the Greek god Zeus and his wife Juno', 1610, 89319380000000000000000, false, 4);
INSERT INTO public.moon VALUES (6, 'Europa', 'a woman who, in Greek mythology, was abducted by Zeus', 1610, 47998400000000000000000, false, 4);
INSERT INTO public.moon VALUES (7, 'Nix', 'Greek goddess of darkness and night and mother of Charon', 2005, 26000000000000000, false, 9);
INSERT INTO public.moon VALUES (8, 'Charon', 'mythological ferryman who carried souls across the river Acheron', 1978, 1589700000000000000000, false, 9);
INSERT INTO public.moon VALUES (9, 'Phobos_copy', 'fear', 1877, 10600000000000000, true, 3);
INSERT INTO public.moon VALUES (10, 'Deimos_copy', 'dread', 1877, 1510000000000000, false, 3);
INSERT INTO public.moon VALUES (11, 'Ganymede_copy', 'young boy disguised as an eagle(Greek mythology)', 1610, 148190000000000000000000, false, 4);
INSERT INTO public.moon VALUES (12, 'Callisto_copy', 'woman turned into a bear by Zeus in Greek mythology', 1610, 107593800000000000000000, false, 4);
INSERT INTO public.moon VALUES (13, 'Io_copy', 'mortal woman transformed into a cow during a marital dispute between the Greek god Zeus and his wife Juno', 1610, 89319380000000000000000, false, 4);
INSERT INTO public.moon VALUES (14, 'Europa_copy', 'a woman who, in Greek mythology, was abducted by Zeus', 1610, 47998400000000000000000, false, 4);
INSERT INTO public.moon VALUES (15, 'Nix_copy', 'Greek goddess of darkness and night and mother of Charon', 2005, 26000000000000000, false, 9);
INSERT INTO public.moon VALUES (16, 'Charon_copy', 'mythological ferryman who carried souls across the river Acheron', 1978, 1589700000000000000000, false, 9);
INSERT INTO public.moon VALUES (17, 'Phobos_cocopy', 'fear', 1877, 10600000000000000, true, 3);
INSERT INTO public.moon VALUES (18, 'Deimos_cocopy', 'dread', 1877, 1510000000000000, false, 3);
INSERT INTO public.moon VALUES (19, 'Phobos_cocopya', 'fear', 1877, 10600000000000000, true, 3);
INSERT INTO public.moon VALUES (20, 'Deimos_cocopya', 'dread', 1877, 1510000000000000, false, 3);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', 'sub-earth', 2440, 0, false, 1);
INSERT INTO public.planet VALUES (2, 'Venus', 'earth', 12104, 0, false, 1);
INSERT INTO public.planet VALUES (3, 'Mars', 'desert', 3390, 2, false, 1);
INSERT INTO public.planet VALUES (4, 'Jupiter', 'giant', 69911, 95, false, 1);
INSERT INTO public.planet VALUES (5, 'Saturn', 'giant', 1205000, 146, false, 1);
INSERT INTO public.planet VALUES (6, 'Uranus', 'super-earth', 51118, 28, false, 1);
INSERT INTO public.planet VALUES (7, 'Neptune', 'super-earth', 49528, 16, false, 1);
INSERT INTO public.planet VALUES (8, 'Ceres', 'coreless', 476, 0, true, 1);
INSERT INTO public.planet VALUES (9, 'Pluto', 'dwarf', 2337, 5, true, 1);
INSERT INTO public.planet VALUES (10, 'Haumea', 'dwarf', 700, 2, true, 2);
INSERT INTO public.planet VALUES (11, 'Makemake', 'dwarf', 715, 1, true, 2);
INSERT INTO public.planet VALUES (12, 'Kappa Andromeadae b', 'exoplanet', 70500, 0, false, 4);
INSERT INTO public.planet VALUES (13, 'Wolf 359 b', 'exoplanet', 2312, 0, false, 3);
INSERT INTO public.planet VALUES (14, 'Wolf 359 c', 'exoplanet', 6370, 0, false, 3);


--
-- Data for Name: planet_types; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet_types VALUES (1, 'Super-Jupiter', 'An astronomical object more massive than the planet Jupiter (up to 13 times Jupiter’s mass)', 8723);
INSERT INTO public.planet_types VALUES (2, 'Giant planets', 'A massive planet similar to Jupiter or Saturn', 32);
INSERT INTO public.planet_types VALUES (3, 'Super-Neptune', 'A planet that is more massive than the planet Neptune. These planets are generally described as being around 5–7 times as large as Earth with estimated masses of 20–80', 3540);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 'yellow dwarf', 0, 1571, 1);
INSERT INTO public.star VALUES (2, 'VY Canis Majoris', 'red hyper giant', 3930, 3490, 1);
INSERT INTO public.star VALUES (3, 'Wolf 359', 'red dwarf', 8, 2749, 1);
INSERT INTO public.star VALUES (4, 'Alpheratz', 'blue', 96, 10000, 2);
INSERT INTO public.star VALUES (5, 'Alpha Canis Majoris', 'white dwarf', 87094, 9843, 1);
INSERT INTO public.star VALUES (6, 'DX Cancri', 'red dwarf', 11646, 2395, 1);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 20, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 14, true);


--
-- Name: planet_types_planet_types_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_types_planet_types_id_seq', 3, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 6, true);


--
-- Name: galaxy galaxy_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_name_key UNIQUE (name);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moon_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_name_key UNIQUE (name);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: planet planet_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_name_key UNIQUE (name);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: planet_types planet_types_key_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet_types
    ADD CONSTRAINT planet_types_key_key UNIQUE (key);


--
-- Name: planet_types planet_types_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet_types
    ADD CONSTRAINT planet_types_pkey PRIMARY KEY (planet_types_id);


--
-- Name: star star_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_name_key UNIQUE (name);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: moon moon_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet planet_star_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_star_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: star star_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- PostgreSQL database dump complete
--

