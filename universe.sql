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
-- Name: aliens; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.aliens (
    aliens_id integer NOT NULL,
    name character varying(40) NOT NULL,
    age integer
);


ALTER TABLE public.aliens OWNER TO freecodecamp;

--
-- Name: aliens_alien_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.aliens_alien_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.aliens_alien_id_seq OWNER TO freecodecamp;

--
-- Name: aliens_alien_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.aliens_alien_id_seq OWNED BY public.aliens.aliens_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    name character varying(40) NOT NULL,
    galaxy_id integer NOT NULL,
    description text,
    age integer,
    is_spherical boolean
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
    name character varying(40) NOT NULL,
    moon_id integer NOT NULL,
    description text,
    is_spherical boolean,
    age integer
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
    name character varying(40) NOT NULL,
    planet_id integer NOT NULL,
    description text,
    is_spherical boolean,
    age integer,
    distance_from_earth numeric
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
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    name character varying(40) NOT NULL,
    star_id integer NOT NULL,
    description text,
    age integer,
    distance_from_earth numeric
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
-- Name: aliens aliens_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.aliens ALTER COLUMN aliens_id SET DEFAULT nextval('public.aliens_alien_id_seq'::regclass);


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
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Data for Name: aliens; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.aliens VALUES (1, 'Jerry', NULL);
INSERT INTO public.aliens VALUES (2, 'Bill Cipher', NULL);
INSERT INTO public.aliens VALUES (3, 'Zim', NULL);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES ('Antennae Galaxy', 1, NULL, NULL, NULL);
INSERT INTO public.galaxy VALUES ('Backward Galaxy', 2, NULL, NULL, NULL);
INSERT INTO public.galaxy VALUES ('Barnards Galaxy', 3, NULL, NULL, NULL);
INSERT INTO public.galaxy VALUES ('Bear Paw Galaxy', 4, NULL, NULL, NULL);
INSERT INTO public.galaxy VALUES ('Black Eye Galaxy', 5, NULL, NULL, NULL);
INSERT INTO public.galaxy VALUES ('Blinking', 6, NULL, NULL, NULL);
INSERT INTO public.galaxy VALUES ('Bode', 7, NULL, NULL, NULL);
INSERT INTO public.galaxy VALUES ('Butterfly', 8, NULL, NULL, NULL);
INSERT INTO public.galaxy VALUES ('Cartwheel', 9, NULL, NULL, NULL);
INSERT INTO public.galaxy VALUES ('Cigar', 10, NULL, NULL, NULL);
INSERT INTO public.galaxy VALUES ('Circinus', 11, NULL, NULL, NULL);
INSERT INTO public.galaxy VALUES ('Cocoon', 12, NULL, NULL, NULL);
INSERT INTO public.galaxy VALUES ('Coma', 13, NULL, NULL, NULL);
INSERT INTO public.galaxy VALUES ('Comet', 14, NULL, NULL, NULL);
INSERT INTO public.galaxy VALUES ('Condor', 15, NULL, NULL, NULL);
INSERT INTO public.galaxy VALUES ('Cosmos', 16, NULL, NULL, NULL);
INSERT INTO public.galaxy VALUES ('Dusty', 17, NULL, NULL, NULL);
INSERT INTO public.galaxy VALUES ('Eye', 18, NULL, NULL, NULL);
INSERT INTO public.galaxy VALUES ('Fireworks', 19, NULL, NULL, NULL);
INSERT INTO public.galaxy VALUES ('Fried Egg', 20, NULL, NULL, NULL);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES ('Antennae Galaxy', 1, NULL, NULL, NULL);
INSERT INTO public.moon VALUES ('Backward Galaxy', 2, NULL, NULL, NULL);
INSERT INTO public.moon VALUES ('Barnards Galaxy', 3, NULL, NULL, NULL);
INSERT INTO public.moon VALUES ('Bear Paw Galaxy', 4, NULL, NULL, NULL);
INSERT INTO public.moon VALUES ('Black Eye Galaxy', 5, NULL, NULL, NULL);
INSERT INTO public.moon VALUES ('Blinking', 6, NULL, NULL, NULL);
INSERT INTO public.moon VALUES ('Bode', 7, NULL, NULL, NULL);
INSERT INTO public.moon VALUES ('Butterfly', 8, NULL, NULL, NULL);
INSERT INTO public.moon VALUES ('Cartwheel', 9, NULL, NULL, NULL);
INSERT INTO public.moon VALUES ('Cigar', 10, NULL, NULL, NULL);
INSERT INTO public.moon VALUES ('Circinus', 11, NULL, NULL, NULL);
INSERT INTO public.moon VALUES ('Cocoon', 12, NULL, NULL, NULL);
INSERT INTO public.moon VALUES ('Coma', 13, NULL, NULL, NULL);
INSERT INTO public.moon VALUES ('Comet', 14, NULL, NULL, NULL);
INSERT INTO public.moon VALUES ('Condor', 15, NULL, NULL, NULL);
INSERT INTO public.moon VALUES ('Cosmos', 16, NULL, NULL, NULL);
INSERT INTO public.moon VALUES ('Dusty', 17, NULL, NULL, NULL);
INSERT INTO public.moon VALUES ('Eye', 18, NULL, NULL, NULL);
INSERT INTO public.moon VALUES ('Fireworks', 19, NULL, NULL, NULL);
INSERT INTO public.moon VALUES ('Fried Egg', 20, NULL, NULL, NULL);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES ('Antennae Galaxy', 1, NULL, NULL, NULL, NULL);
INSERT INTO public.planet VALUES ('Backward Galaxy', 2, NULL, NULL, NULL, NULL);
INSERT INTO public.planet VALUES ('Barnards Galaxy', 3, NULL, NULL, NULL, NULL);
INSERT INTO public.planet VALUES ('Bear Paw Galaxy', 4, NULL, NULL, NULL, NULL);
INSERT INTO public.planet VALUES ('Black Eye Galaxy', 5, NULL, NULL, NULL, NULL);
INSERT INTO public.planet VALUES ('Blinking', 6, NULL, NULL, NULL, NULL);
INSERT INTO public.planet VALUES ('Bode', 7, NULL, NULL, NULL, NULL);
INSERT INTO public.planet VALUES ('Butterfly', 8, NULL, NULL, NULL, NULL);
INSERT INTO public.planet VALUES ('Cartwheel', 9, NULL, NULL, NULL, NULL);
INSERT INTO public.planet VALUES ('Cigar', 10, NULL, NULL, NULL, NULL);
INSERT INTO public.planet VALUES ('Circinus', 11, NULL, NULL, NULL, NULL);
INSERT INTO public.planet VALUES ('Cocoon', 12, NULL, NULL, NULL, NULL);
INSERT INTO public.planet VALUES ('Coma', 13, NULL, NULL, NULL, NULL);
INSERT INTO public.planet VALUES ('Comet', 14, NULL, NULL, NULL, NULL);
INSERT INTO public.planet VALUES ('Condor', 15, NULL, NULL, NULL, NULL);
INSERT INTO public.planet VALUES ('Cosmos', 16, NULL, NULL, NULL, NULL);
INSERT INTO public.planet VALUES ('Dusty', 17, NULL, NULL, NULL, NULL);
INSERT INTO public.planet VALUES ('Eye', 18, NULL, NULL, NULL, NULL);
INSERT INTO public.planet VALUES ('Fireworks', 19, NULL, NULL, NULL, NULL);
INSERT INTO public.planet VALUES ('Fried Egg', 20, NULL, NULL, NULL, NULL);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES ('Antennae Galaxy', 1, NULL, NULL, NULL);
INSERT INTO public.star VALUES ('Backward Galaxy', 2, NULL, NULL, NULL);
INSERT INTO public.star VALUES ('Barnards Galaxy', 3, NULL, NULL, NULL);
INSERT INTO public.star VALUES ('Bear Paw Galaxy', 4, NULL, NULL, NULL);
INSERT INTO public.star VALUES ('Black Eye Galaxy', 5, NULL, NULL, NULL);
INSERT INTO public.star VALUES ('Blinking', 6, NULL, NULL, NULL);
INSERT INTO public.star VALUES ('Bode', 7, NULL, NULL, NULL);
INSERT INTO public.star VALUES ('Butterfly', 8, NULL, NULL, NULL);
INSERT INTO public.star VALUES ('Cartwheel', 9, NULL, NULL, NULL);
INSERT INTO public.star VALUES ('Cigar', 10, NULL, NULL, NULL);
INSERT INTO public.star VALUES ('Circinus', 11, NULL, NULL, NULL);
INSERT INTO public.star VALUES ('Cocoon', 12, NULL, NULL, NULL);
INSERT INTO public.star VALUES ('Coma', 13, NULL, NULL, NULL);
INSERT INTO public.star VALUES ('Comet', 14, NULL, NULL, NULL);
INSERT INTO public.star VALUES ('Condor', 15, NULL, NULL, NULL);
INSERT INTO public.star VALUES ('Cosmos', 16, NULL, NULL, NULL);
INSERT INTO public.star VALUES ('Dusty', 17, NULL, NULL, NULL);
INSERT INTO public.star VALUES ('Eye', 18, NULL, NULL, NULL);
INSERT INTO public.star VALUES ('Fireworks', 19, NULL, NULL, NULL);
INSERT INTO public.star VALUES ('Fried Egg', 20, NULL, NULL, NULL);


--
-- Name: aliens_alien_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.aliens_alien_id_seq', 3, true);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 20, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 1, false);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 1, false);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 1, false);


--
-- Name: aliens aliens_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.aliens
    ADD CONSTRAINT aliens_name_key UNIQUE (name);


--
-- Name: aliens aliens_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.aliens
    ADD CONSTRAINT aliens_pkey PRIMARY KEY (aliens_id);


--
-- Name: galaxy g_name; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT g_name UNIQUE (name);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon m_name; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT m_name UNIQUE (name);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: planet p_name; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT p_name UNIQUE (name);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: star q_name; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT q_name UNIQUE (name);


--
-- Name: star s_name; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT s_name UNIQUE (name);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: moon moon_c; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_c FOREIGN KEY (name) REFERENCES public.planet(name);


--
-- Name: planet planet_c; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_c FOREIGN KEY (name) REFERENCES public.star(name);


--
-- Name: star star_c; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_c FOREIGN KEY (name) REFERENCES public.galaxy(name);


--
-- PostgreSQL database dump complete
--

