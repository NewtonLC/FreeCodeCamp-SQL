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
-- Name: black_hole; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.black_hole (
    black_hole_id integer NOT NULL,
    mass_in_mill_kg integer DEFAULT 0 NOT NULL,
    diameter_in_km integer DEFAULT 0 NOT NULL,
    name character varying(30) NOT NULL
);


ALTER TABLE public.black_hole OWNER TO freecodecamp;

--
-- Name: black_hole_black_hole_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.black_hole_black_hole_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.black_hole_black_hole_id_seq OWNER TO freecodecamp;

--
-- Name: black_hole_black_hole_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.black_hole_black_hole_id_seq OWNED BY public.black_hole.black_hole_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(30),
    description text,
    temperature_c numeric,
    has_life boolean DEFAULT false,
    is_spherical boolean DEFAULT true,
    is_solid boolean DEFAULT true,
    num_moons integer DEFAULT 0 NOT NULL,
    num_planets integer DEFAULT 0 NOT NULL
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: galaxy_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.galaxy_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galaxy_id_seq OWNER TO freecodecamp;

--
-- Name: galaxy_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.galaxy_id_seq OWNED BY public.galaxy.galaxy_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(30),
    description text,
    temperature_c numeric,
    has_life boolean DEFAULT false,
    is_spherical boolean DEFAULT true,
    is_solid boolean DEFAULT true,
    num_moons integer DEFAULT 0 NOT NULL,
    num_planets integer DEFAULT 0 NOT NULL,
    planet_id integer
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: moon_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.moon_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.moon_id_seq OWNER TO freecodecamp;

--
-- Name: moon_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.moon_id_seq OWNED BY public.moon.moon_id;


--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(30),
    description text,
    temperature_c numeric,
    has_life boolean DEFAULT false,
    is_spherical boolean DEFAULT true,
    is_solid boolean DEFAULT true,
    num_moons integer DEFAULT 0 NOT NULL,
    num_planets integer DEFAULT 0 NOT NULL,
    star_id integer
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: planet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.planet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planet_id_seq OWNER TO freecodecamp;

--
-- Name: planet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.planet_id_seq OWNED BY public.planet.planet_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(30),
    description text,
    temperature_c numeric,
    has_life boolean DEFAULT false,
    is_spherical boolean DEFAULT true,
    is_solid boolean DEFAULT true,
    num_moons integer DEFAULT 0 NOT NULL,
    num_planets integer DEFAULT 0 NOT NULL,
    galaxy_id integer
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Name: star_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.star_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.star_id_seq OWNER TO freecodecamp;

--
-- Name: star_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.star_id_seq OWNED BY public.star.star_id;


--
-- Name: black_hole black_hole_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.black_hole ALTER COLUMN black_hole_id SET DEFAULT nextval('public.black_hole_black_hole_id_seq'::regclass);


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_id_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_id_seq'::regclass);


--
-- Data for Name: black_hole; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.black_hole VALUES (1, 0, 0, 'Sagittarius A*');
INSERT INTO public.black_hole VALUES (2, 0, 0, 'Cygnus X-1');
INSERT INTO public.black_hole VALUES (3, 0, 0, 'M87*');


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way Galaxy', NULL, NULL, false, true, true, 0, 0);
INSERT INTO public.galaxy VALUES (2, 'Sombrero', NULL, NULL, false, true, true, 0, 0);
INSERT INTO public.galaxy VALUES (3, 'Hand of God', NULL, NULL, false, true, true, 0, 0);
INSERT INTO public.galaxy VALUES (4, 'Heart', NULL, NULL, false, true, true, 0, 0);
INSERT INTO public.galaxy VALUES (5, 'Soul', NULL, NULL, false, true, true, 0, 0);
INSERT INTO public.galaxy VALUES (6, 'Andromeda', NULL, NULL, false, true, true, 0, 0);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', NULL, NULL, false, true, true, 0, 0, 3);
INSERT INTO public.moon VALUES (2, 'Io', NULL, NULL, false, true, true, 0, 0, 5);
INSERT INTO public.moon VALUES (3, 'Europa', NULL, NULL, false, true, true, 0, 0, 5);
INSERT INTO public.moon VALUES (4, 'Ganymede', NULL, NULL, false, true, true, 0, 0, 5);
INSERT INTO public.moon VALUES (5, 'Callisto', NULL, NULL, false, true, true, 0, 0, 5);
INSERT INTO public.moon VALUES (6, 'Amalthea', NULL, NULL, false, true, true, 0, 0, 5);
INSERT INTO public.moon VALUES (7, 'Thebe', NULL, NULL, false, true, true, 0, 0, 5);
INSERT INTO public.moon VALUES (8, 'Adrastea', NULL, NULL, false, true, true, 0, 0, 5);
INSERT INTO public.moon VALUES (9, 'Metis', NULL, NULL, false, true, true, 0, 0, 5);
INSERT INTO public.moon VALUES (10, 'Himalia', NULL, NULL, false, true, true, 0, 0, 5);
INSERT INTO public.moon VALUES (11, 'Elara', NULL, NULL, false, true, true, 0, 0, 5);
INSERT INTO public.moon VALUES (12, 'Lysithea', NULL, NULL, false, true, true, 0, 0, 5);
INSERT INTO public.moon VALUES (13, 'Leda', NULL, NULL, false, true, true, 0, 0, 5);
INSERT INTO public.moon VALUES (14, 'Pasiphae', NULL, NULL, false, true, true, 0, 0, 5);
INSERT INTO public.moon VALUES (15, 'Sinope', NULL, NULL, false, true, true, 0, 0, 5);
INSERT INTO public.moon VALUES (16, 'Carme', NULL, NULL, false, true, true, 0, 0, 5);
INSERT INTO public.moon VALUES (17, 'Ananke', NULL, NULL, false, true, true, 0, 0, 5);
INSERT INTO public.moon VALUES (18, 'Themisto', NULL, NULL, false, true, true, 0, 0, 5);
INSERT INTO public.moon VALUES (19, 'Callirrhoe', NULL, NULL, false, true, true, 0, 0, 5);
INSERT INTO public.moon VALUES (20, 'Megaclite', NULL, NULL, false, true, true, 0, 0, 5);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', NULL, NULL, false, true, true, 0, 0, 1);
INSERT INTO public.planet VALUES (2, 'Venus', NULL, NULL, false, true, true, 0, 0, 1);
INSERT INTO public.planet VALUES (3, 'Earth', NULL, NULL, false, true, true, 0, 0, 1);
INSERT INTO public.planet VALUES (4, 'Mars', NULL, NULL, false, true, true, 0, 0, 1);
INSERT INTO public.planet VALUES (5, 'Jupiter', NULL, NULL, false, true, true, 0, 0, 1);
INSERT INTO public.planet VALUES (6, 'Saturn', NULL, NULL, false, true, true, 0, 0, 1);
INSERT INTO public.planet VALUES (7, 'Uranus', NULL, NULL, false, true, true, 0, 0, 1);
INSERT INTO public.planet VALUES (8, 'Neptune', NULL, NULL, false, true, true, 0, 0, 1);
INSERT INTO public.planet VALUES (9, 'Proxima b', NULL, NULL, false, true, true, 0, 0, 4);
INSERT INTO public.planet VALUES (10, 'Proxima c', NULL, NULL, false, true, true, 0, 0, 4);
INSERT INTO public.planet VALUES (11, 'Proxima d', NULL, NULL, false, true, true, 0, 0, 4);
INSERT INTO public.planet VALUES (12, 'Pluto', NULL, NULL, false, true, true, 0, 0, 1);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', NULL, NULL, false, true, true, 0, 0, 1);
INSERT INTO public.star VALUES (2, 'Sirius', NULL, NULL, false, true, true, 0, 0, 1);
INSERT INTO public.star VALUES (3, 'Betelgeuse', NULL, NULL, false, true, true, 0, 0, 1);
INSERT INTO public.star VALUES (4, 'Proxima Centauri', NULL, NULL, false, true, true, 0, 0, 1);
INSERT INTO public.star VALUES (5, 'Alpha Centauri', NULL, NULL, false, true, true, 0, 0, 1);
INSERT INTO public.star VALUES (6, 'Vega', NULL, NULL, false, true, true, 0, 0, 1);


--
-- Name: black_hole_black_hole_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.black_hole_black_hole_id_seq', 3, true);


--
-- Name: galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_id_seq', 6, true);


--
-- Name: moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_id_seq', 20, true);


--
-- Name: planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_id_seq', 12, true);


--
-- Name: star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_id_seq', 6, true);


--
-- Name: black_hole black_hole_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.black_hole
    ADD CONSTRAINT black_hole_name_key UNIQUE (name);


--
-- Name: black_hole black_hole_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.black_hole
    ADD CONSTRAINT black_hole_pkey PRIMARY KEY (black_hole_id);


--
-- Name: galaxy galaxy_name; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_name UNIQUE (name);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moon_name; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_name UNIQUE (name);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: planet planet_name; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_name UNIQUE (name);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: star star_name; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_name UNIQUE (name);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: moon moon_planet_fk; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_planet_fk FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: moon moon_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet planet_star_fk; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_star_fk FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: planet planet_star_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_star_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: star star_galaxy_fk; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_galaxy_fk FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- Name: star star_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- PostgreSQL database dump complete
--

