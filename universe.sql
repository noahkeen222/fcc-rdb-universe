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
    name character varying(30) NOT NULL,
    description text,
    has_life boolean NOT NULL,
    age_in_millions_of_years numeric(4,1),
    distance_from_earth integer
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
    name character varying(30) NOT NULL,
    description text,
    has_life boolean NOT NULL,
    age_in_millions_of_years numeric(4,1),
    distance_from_earth integer,
    planet_id integer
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
    name character varying(30) NOT NULL,
    description text,
    has_life boolean NOT NULL,
    age_in_millions_of_years numeric(4,1),
    distance_from_earth integer,
    star_id integer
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
    star_id integer NOT NULL,
    name character varying(30) NOT NULL,
    description text,
    has_life boolean NOT NULL,
    age_in_millions_of_years numeric(4,1),
    distance_from_earth integer,
    galaxy_id integer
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
-- Name: tedious; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.tedious (
    tedious_id integer NOT NULL,
    name character varying(30) NOT NULL,
    description text,
    has_life boolean NOT NULL,
    age_in_millions_of_years numeric(4,1),
    distance_from_earth integer
);


ALTER TABLE public.tedious OWNER TO freecodecamp;

--
-- Name: tedious_star_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.tedious_star_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.tedious_star_id_seq OWNER TO freecodecamp;

--
-- Name: tedious_star_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.tedious_star_id_seq OWNED BY public.tedious.tedious_id;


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
-- Name: tedious tedious_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.tedious ALTER COLUMN tedious_id SET DEFAULT nextval('public.tedious_star_id_seq'::regclass);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 'Spiral galaxy containing our Solar System', true, 136.0, 0);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 'Nearest major galaxy to the Milky Way', false, 100.5, 2537000);
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 'Small spiral galaxy in the Local Group', false, 12.3, 2730000);
INSERT INTO public.galaxy VALUES (4, 'Whirlpool', 'Interacting grand-design spiral galaxy', false, 400.8, 23000000);
INSERT INTO public.galaxy VALUES (5, 'Sombrero', 'Galaxy with a bright central bulge and dust lane', false, 132.0, 31100000);
INSERT INTO public.galaxy VALUES (6, 'Messier 87', 'Giant elliptical galaxy with a supermassive black hole', false, 134.0, 53000000);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Luna', 'Natural satellite of Earth', false, 100.0, 384, 3);
INSERT INTO public.moon VALUES (2, 'Phobos', 'Small moon', false, 200.5, 9377, 4);
INSERT INTO public.moon VALUES (3, 'Deimos', 'Tiny moon', false, 150.2, 9378, 4);
INSERT INTO public.moon VALUES (4, 'Io', 'Volcanic moon', false, 300.8, 628, 5);
INSERT INTO public.moon VALUES (5, 'Europa', 'Icy moon', false, 450.1, 629, 5);
INSERT INTO public.moon VALUES (6, 'Ganymede', 'Largest moon', false, 500.5, 630, 5);
INSERT INTO public.moon VALUES (7, 'Callisto', 'Cratered moon', false, 600.0, 631, 5);
INSERT INTO public.moon VALUES (8, 'Titan', 'Moon with atmosphere', false, 700.3, 1200, 6);
INSERT INTO public.moon VALUES (9, 'Enceladus', 'Icy moon with geysers', false, 800.8, 1201, 6);
INSERT INTO public.moon VALUES (10, 'Mimas', 'Small icy moon', false, 110.1, 1202, 6);
INSERT INTO public.moon VALUES (11, 'Rhea', 'Large icy moon', false, 210.6, 1203, 6);
INSERT INTO public.moon VALUES (12, 'Dione', 'Bright moon', false, 310.4, 1204, 6);
INSERT INTO public.moon VALUES (13, 'Tethys', 'Heavily cratered moon', false, 410.9, 1205, 6);
INSERT INTO public.moon VALUES (14, 'Titania', 'Largest Uranus moon', false, 510.2, 2400, 7);
INSERT INTO public.moon VALUES (15, 'Oberon', 'Outer Uranus moon', false, 610.7, 2401, 7);
INSERT INTO public.moon VALUES (16, 'Miranda', 'Moon with cliffs', false, 710.5, 2402, 7);
INSERT INTO public.moon VALUES (17, 'Ariel', 'Bright Uranus moon', false, 810.0, 2403, 7);
INSERT INTO public.moon VALUES (18, 'Triton', 'Largest Neptune moon', false, 120.8, 4500, 8);
INSERT INTO public.moon VALUES (19, 'Nereid', 'Irregular moon', false, 220.3, 4501, 8);
INSERT INTO public.moon VALUES (20, 'Proteus', 'Dark Neptune moon', false, 320.6, 4502, 8);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', 'Small rocky planet', false, 100.0, 58, 1);
INSERT INTO public.planet VALUES (2, 'Venus', 'Hot planet with thick atmosphere', false, 200.5, 108, 1);
INSERT INTO public.planet VALUES (3, 'Earth', 'Blue planet', true, 300.2, 150, 1);
INSERT INTO public.planet VALUES (4, 'Mars', 'Red rocky planet', false, 400.8, 228, 1);
INSERT INTO public.planet VALUES (5, 'Jupiter', 'Large gas giant', false, 500.4, 778, 1);
INSERT INTO public.planet VALUES (6, 'Saturn', 'Planet with rings', false, 600.1, 1434, 2);
INSERT INTO public.planet VALUES (7, 'Uranus', 'Ice giant', false, 700.7, 2871, 2);
INSERT INTO public.planet VALUES (8, 'Neptune', 'Blue ice giant', false, 800.3, 4495, 2);
INSERT INTO public.planet VALUES (9, 'Kepler-22b', 'Exoplanet candidate', false, 150.6, 620, 3);
INSERT INTO public.planet VALUES (10, 'Gliese 581g', 'Possible habitable planet', false, 250.9, 2000, 4);
INSERT INTO public.planet VALUES (11, 'Pandora', 'Fictional moon-like planet', true, 350.0, 5000, 5);
INSERT INTO public.planet VALUES (12, 'Xenon', 'Imaginary desert planet', false, 450.5, 7500, 6);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 'Yellow star', false, 123.4, 0, 1);
INSERT INTO public.star VALUES (2, 'Alpha', 'Blue giant star', false, 456.7, 125, 1);
INSERT INTO public.star VALUES (3, 'Nova', 'Young bright star', false, 78.9, 350, 2);
INSERT INTO public.star VALUES (4, 'Orion', 'Red dwarf star', false, 999.9, 875, 2);
INSERT INTO public.star VALUES (5, 'Vega', 'Hot white star', false, 234.5, 1500, 3);
INSERT INTO public.star VALUES (6, 'Altair', 'Fast rotating star', false, 12.3, 890, 3);


--
-- Data for Name: tedious; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.tedious VALUES (1, 'Alpha', 'Test object', false, 123.4, 100);
INSERT INTO public.tedious VALUES (2, 'Beta', 'Another test object', false, 456.7, 250);
INSERT INTO public.tedious VALUES (3, 'Gamma', 'Sample celestial object', true, 789.1, 500);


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

SELECT pg_catalog.setval('public.planet_planet_id_seq', 12, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 6, true);


--
-- Name: tedious_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.tedious_star_id_seq', 3, true);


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
-- Name: tedious tedious_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.tedious
    ADD CONSTRAINT tedious_name_key UNIQUE (name);


--
-- Name: tedious tedious_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.tedious
    ADD CONSTRAINT tedious_pkey PRIMARY KEY (tedious_id);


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

