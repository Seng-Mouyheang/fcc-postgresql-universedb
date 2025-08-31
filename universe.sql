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
-- Name: black_holes; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.black_holes (
    black_holes_id integer NOT NULL,
    name character varying(60) NOT NULL,
    age_in_millions_of_years integer,
    galaxy_id integer
);


ALTER TABLE public.black_holes OWNER TO freecodecamp;

--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_type character varying(60),
    galaxy_id integer NOT NULL,
    name character varying(60) NOT NULL,
    age_in_millions_of_years integer,
    size_in_light_years integer,
    distance_from_earth_mly numeric
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_phases character varying(60),
    moon_id integer NOT NULL,
    name character varying(60) NOT NULL,
    age_in_millions_of_years integer,
    size_in_millions_km integer,
    has_life boolean,
    planet_id integer
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_type text,
    planet_id integer NOT NULL,
    name character varying(60) NOT NULL,
    age_in_millions_of_years integer,
    size_in_millions_km integer,
    has_life boolean,
    star_id integer
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    constellations character varying(60),
    star_id integer NOT NULL,
    name character varying(60) NOT NULL,
    age_in_millions_of_years integer,
    size_in_millions_km integer,
    distance_from_earth_ly numeric,
    galaxy_id integer
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Data for Name: black_holes; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.black_holes VALUES (1, 'Sagittarius A*', 13000, 1);
INSERT INTO public.black_holes VALUES (2, 'Messier 87*', 13000, 2);
INSERT INTO public.black_holes VALUES (3, 'Cygnus X-1', 6000, 1);
INSERT INTO public.black_holes VALUES (4, 'TON 618', 10400, 2);
INSERT INTO public.black_holes VALUES (5, 'Ergosphere Prime', 8000, 8);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES ('Spiral', 1, 'Milky Way', 13600, 105000, 0);
INSERT INTO public.galaxy VALUES ('Elliptical', 2, 'Messier 87', 13000, 120000, 53.5);
INSERT INTO public.galaxy VALUES ('Spiral', 3, 'Andromeda', 10000, 220000, 2.5);
INSERT INTO public.galaxy VALUES ('Irregular', 4, 'Large Magellanic', 1100, 14000, 0.163);
INSERT INTO public.galaxy VALUES ('Irregular', 5, 'Small Magellanic', 650, 7000, 0.200);
INSERT INTO public.galaxy VALUES ('Spiral', 6, 'Triangulum', 12000, 60000, 3.0);
INSERT INTO public.galaxy VALUES ('Elliptical', 7, 'Centaurus A', 12000, 60000, 12.0);
INSERT INTO public.galaxy VALUES ('Spiral', 8, 'Whirlpool', 5000, 76000, 23.0);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES ('Full', 1, 'Luna', 4500, 0, false, 1);
INSERT INTO public.moon VALUES ('Crescent', 2, 'Phobos', 4500, 0, false, 2);
INSERT INTO public.moon VALUES ('Gibbous', 3, 'Deimos', 4500, 0, false, 2);
INSERT INTO public.moon VALUES ('Full', 4, 'Io', 4500, 0, false, 3);
INSERT INTO public.moon VALUES ('Crescent', 5, 'Europa', 4500, 0, false, 3);
INSERT INTO public.moon VALUES ('Gibbous', 6, 'Ganymede', 4500, 0, false, 3);
INSERT INTO public.moon VALUES ('Quarter', 7, 'Callisto', 4500, 0, false, 3);
INSERT INTO public.moon VALUES ('Full', 8, 'Triton', 4500, 0, false, 4);
INSERT INTO public.moon VALUES ('Crescent', 9, 'Sirius I-a', 2000, 1, false, 5);
INSERT INTO public.moon VALUES ('Quarter', 10, 'Sirius II-a', 2000, 2, false, 6);
INSERT INTO public.moon VALUES ('Full', 11, 'Sirius II-b', 2000, 1, false, 6);
INSERT INTO public.moon VALUES ('Full', 12, 'Andros I-a', 3000, 3, false, 7);
INSERT INTO public.moon VALUES ('Crescent', 13, 'Andros I-b', 3000, 2, false, 7);
INSERT INTO public.moon VALUES ('Gibbous', 14, 'Andros II-a', 3000, 4, false, 8);
INSERT INTO public.moon VALUES ('Quarter', 15, 'Triangulum I-a', 4000, 1, false, 9);
INSERT INTO public.moon VALUES ('Full', 16, 'Triangulum II-a', 4000, 5, false, 10);
INSERT INTO public.moon VALUES ('Crescent', 17, 'Triangulum II-b', 4000, 4, false, 10);
INSERT INTO public.moon VALUES ('Full', 18, 'Centauri I-a', 5000, 6, false, 11);
INSERT INTO public.moon VALUES ('Gibbous', 19, 'Virgo I-a', 6000, 7, false, 12);
INSERT INTO public.moon VALUES ('Quarter', 20, 'Whirlpool I-a', 4000, 3, false, 13);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES ('Terrestrial', 1, 'Earth', 4500, 0, true, 6);
INSERT INTO public.planet VALUES ('Terrestrial', 2, 'Mars', 4500, 0, false, 6);
INSERT INTO public.planet VALUES ('Gas Giant', 3, 'Jupiter', 4500, 0, false, 6);
INSERT INTO public.planet VALUES ('Ice Giant', 4, 'Neptune', 4500, 0, false, 6);
INSERT INTO public.planet VALUES ('Terrestrial', 5, 'Sirius b-I', 2000, 0, false, 1);
INSERT INTO public.planet VALUES ('Gas Giant', 6, 'Sirius b-II', 2000, 0, false, 1);
INSERT INTO public.planet VALUES ('Gas Giant', 7, 'Andros I', 3000, 200, false, 4);
INSERT INTO public.planet VALUES ('Ice Giant', 8, 'Andros II', 3000, 100, false, 4);
INSERT INTO public.planet VALUES ('Terrestrial', 9, 'Triangulum Prime', 4000, 20, false, 5);
INSERT INTO public.planet VALUES ('Gas Giant', 10, 'Triangulum Major', 4000, 300, false, 5);
INSERT INTO public.planet VALUES ('Gas Giant', 11, 'Centauri Prime', 5000, 250, false, 7);
INSERT INTO public.planet VALUES ('Gas Giant', 12, 'Virgo I', 6000, 400, false, 7);
INSERT INTO public.planet VALUES ('Gas Giant', 13, 'Whirlpool I', 4000, 150, false, 8);
INSERT INTO public.planet VALUES ('Terrestrial', 14, 'Whirlpool II', 4000, 10, false, 8);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES ('Canis Major', 1, 'Sirius', 242, 1, 8.6, 1);
INSERT INTO public.star VALUES ('Orion', 2, 'Betelgeuse', 10, 1200, 642.5, 1);
INSERT INTO public.star VALUES ('Lyra', 3, 'Vega', 455, 2, 25.0, 1);
INSERT INTO public.star VALUES ('Andromeda', 4, 'Almach', 2000, 30, 3500, 3);
INSERT INTO public.star VALUES ('Triangulum', 5, 'M33 Star A', 5000, 8, 3000, 6);
INSERT INTO public.star VALUES ('Centaurus', 6, 'Alpha Centauri A', 6000, 2, 4.37, 1);
INSERT INTO public.star VALUES ('Virgo', 7, 'Messier 87 Star', 10000, 900, 53000000, 2);
INSERT INTO public.star VALUES ('Canes Venatici', 8, 'Whirlpool Star', 7000, 100, 23000000, 8);


--
-- Name: black_holes black_holes_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.black_holes
    ADD CONSTRAINT black_holes_name_key UNIQUE (name);


--
-- Name: black_holes black_holes_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.black_holes
    ADD CONSTRAINT black_holes_pkey PRIMARY KEY (black_holes_id);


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
-- Name: black_holes black_holes_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.black_holes
    ADD CONSTRAINT black_holes_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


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

