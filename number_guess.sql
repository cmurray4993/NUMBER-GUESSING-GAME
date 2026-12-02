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
    guesses integer NOT NULL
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
    username character varying(22) NOT NULL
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

INSERT INTO public.games VALUES (1, 9, 138);
INSERT INTO public.games VALUES (2, 9, 263);
INSERT INTO public.games VALUES (3, 10, 121);
INSERT INTO public.games VALUES (4, 10, 948);
INSERT INTO public.games VALUES (5, 9, 129);
INSERT INTO public.games VALUES (6, 9, 909);
INSERT INTO public.games VALUES (7, 9, 986);
INSERT INTO public.games VALUES (8, 11, 921);
INSERT INTO public.games VALUES (9, 11, 16);
INSERT INTO public.games VALUES (10, 12, 604);
INSERT INTO public.games VALUES (11, 12, 922);
INSERT INTO public.games VALUES (12, 11, 37);
INSERT INTO public.games VALUES (13, 11, 977);
INSERT INTO public.games VALUES (14, 11, 585);
INSERT INTO public.games VALUES (15, 13, 744);
INSERT INTO public.games VALUES (16, 13, 162);
INSERT INTO public.games VALUES (17, 14, 798);
INSERT INTO public.games VALUES (18, 14, 96);
INSERT INTO public.games VALUES (19, 13, 285);
INSERT INTO public.games VALUES (20, 13, 915);
INSERT INTO public.games VALUES (21, 13, 738);
INSERT INTO public.games VALUES (22, 15, 612);
INSERT INTO public.games VALUES (23, 15, 680);
INSERT INTO public.games VALUES (24, 16, 38);
INSERT INTO public.games VALUES (25, 16, 536);
INSERT INTO public.games VALUES (26, 15, 738);
INSERT INTO public.games VALUES (27, 15, 965);
INSERT INTO public.games VALUES (28, 15, 108);
INSERT INTO public.games VALUES (29, 17, 89);
INSERT INTO public.games VALUES (30, 17, 861);
INSERT INTO public.games VALUES (31, 18, 240);
INSERT INTO public.games VALUES (32, 18, 678);
INSERT INTO public.games VALUES (33, 17, 795);
INSERT INTO public.games VALUES (34, 17, 67);
INSERT INTO public.games VALUES (35, 17, 891);


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.users VALUES (1, 'Player1');
INSERT INTO public.users VALUES (2, 'Player 1');
INSERT INTO public.users VALUES (3, 'user_1796232356718');
INSERT INTO public.users VALUES (4, 'user_1796232356717');
INSERT INTO public.users VALUES (5, 'user_1796232360358');
INSERT INTO public.users VALUES (6, 'user_1796232360357');
INSERT INTO public.users VALUES (7, 'user_1796232377501');
INSERT INTO public.users VALUES (8, 'user_1796232377500');
INSERT INTO public.users VALUES (9, 'user_1796232473617');
INSERT INTO public.users VALUES (10, 'user_1796232473616');
INSERT INTO public.users VALUES (11, 'user_1796232533955');
INSERT INTO public.users VALUES (12, 'user_1796232533954');
INSERT INTO public.users VALUES (13, 'user_1796232711303');
INSERT INTO public.users VALUES (14, 'user_1796232711302');
INSERT INTO public.users VALUES (15, 'user_1796232715463');
INSERT INTO public.users VALUES (16, 'user_1796232715462');
INSERT INTO public.users VALUES (17, 'user_1796232736243');
INSERT INTO public.users VALUES (18, 'user_1796232736242');


--
-- Name: games_game_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.games_game_id_seq', 35, true);


--
-- Name: users_user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.users_user_id_seq', 18, true);


--
-- Name: games games_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_pkey PRIMARY KEY (game_id);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (user_id);


--
-- Name: users users_username_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_username_key UNIQUE (username);


--
-- Name: games games_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(user_id);


--
-- PostgreSQL database dump complete
--

