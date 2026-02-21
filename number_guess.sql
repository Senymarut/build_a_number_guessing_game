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

DROP DATABASE number_guess;
--
-- Name: number_guess; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE number_guess WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE number_guess OWNER TO freecodecamp;

\connect number_guess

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
-- Name: games; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.games (
    game_id integer NOT NULL,
    user_id integer NOT NULL,
    num_guesses integer NOT NULL
);


ALTER TABLE public.games OWNER TO freecodecamp;

--
-- Name: games_game_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.games_game_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.games_game_id_seq OWNER TO freecodecamp;

--
-- Name: games_game_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.games_game_id_seq OWNED BY public.games.game_id;


--
-- Name: users; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.users (
    user_id integer NOT NULL,
    name character varying(22) NOT NULL
);


ALTER TABLE public.users OWNER TO freecodecamp;

--
-- Name: users_user_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.users_user_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.users_user_id_seq OWNER TO freecodecamp;

--
-- Name: users_user_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.users_user_id_seq OWNED BY public.users.user_id;


--
-- Name: games game_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games ALTER COLUMN game_id SET DEFAULT nextval('public.games_game_id_seq'::regclass);


--
-- Name: users user_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users ALTER COLUMN user_id SET DEFAULT nextval('public.users_user_id_seq'::regclass);


--
-- Data for Name: games; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.games VALUES (1, 2, 5);
INSERT INTO public.games VALUES (2, 2, 6);
INSERT INTO public.games VALUES (3, 2, 7);
INSERT INTO public.games VALUES (4, 1, 5);
INSERT INTO public.games VALUES (5, 1, 2);
INSERT INTO public.games VALUES (6, 2, 6);
INSERT INTO public.games VALUES (7, 2, 2);
INSERT INTO public.games VALUES (8, 2, 1);
INSERT INTO public.games VALUES (9, 3, 8);
INSERT INTO public.games VALUES (10, 3, 7);
INSERT INTO public.games VALUES (11, 3, 8);
INSERT INTO public.games VALUES (12, 3, 7);
INSERT INTO public.games VALUES (13, 4, 623);
INSERT INTO public.games VALUES (14, 4, 306);
INSERT INTO public.games VALUES (15, 5, 226);
INSERT INTO public.games VALUES (16, 5, 375);
INSERT INTO public.games VALUES (17, 4, 781);
INSERT INTO public.games VALUES (18, 4, 462);
INSERT INTO public.games VALUES (19, 4, 929);
INSERT INTO public.games VALUES (20, 6, 382);
INSERT INTO public.games VALUES (21, 6, 313);
INSERT INTO public.games VALUES (22, 7, 491);
INSERT INTO public.games VALUES (23, 7, 400);
INSERT INTO public.games VALUES (24, 6, 43);
INSERT INTO public.games VALUES (25, 6, 311);
INSERT INTO public.games VALUES (26, 6, 257);
INSERT INTO public.games VALUES (27, 8, 7);
INSERT INTO public.games VALUES (28, 9, 1);
INSERT INTO public.games VALUES (29, 10, 381);
INSERT INTO public.games VALUES (30, 10, 477);
INSERT INTO public.games VALUES (31, 11, 960);
INSERT INTO public.games VALUES (32, 11, 840);
INSERT INTO public.games VALUES (33, 10, 863);
INSERT INTO public.games VALUES (34, 10, 317);
INSERT INTO public.games VALUES (35, 10, 392);


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.users VALUES (4, 'user_1771715741365');
INSERT INTO public.users VALUES (5, 'user_1771715741364');
INSERT INTO public.users VALUES (6, 'user_1771715918377');
INSERT INTO public.users VALUES (7, 'user_1771715918376');
INSERT INTO public.users VALUES (8, 'John');
INSERT INTO public.users VALUES (9, 'Jan');
INSERT INTO public.users VALUES (1, 'Petr');
INSERT INTO public.users VALUES (2, 'Adam');
INSERT INTO public.users VALUES (3, 'Charles');
INSERT INTO public.users VALUES (10, 'user_1771716323520');
INSERT INTO public.users VALUES (11, 'user_1771716323519');


--
-- Name: games_game_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.games_game_id_seq', 35, true);


--
-- Name: users_user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.users_user_id_seq', 11, true);


--
-- Name: games games_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_pkey PRIMARY KEY (game_id);


--
-- Name: users users_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_name_key UNIQUE (name);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (user_id);


--
-- Name: games games_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(user_id);


--
-- PostgreSQL database dump complete
--

