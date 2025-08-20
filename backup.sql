--
-- PostgreSQL database dump
--

\restrict YI805yC5TlY2jceq711E6qhaNa6tngSgMXqZMqtMeemMngQDgQC683s1EQVQR9D

-- Dumped from database version 16.10 (Debian 16.10-1.pgdg13+1)
-- Dumped by pg_dump version 16.10 (Debian 16.10-1.pgdg13+1)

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
-- Name: events; Type: TABLE; Schema: public; Owner: app
--

CREATE TABLE public.events (
    id integer NOT NULL,
    payload text NOT NULL,
    created_at timestamp without time zone DEFAULT now()
);


ALTER TABLE public.events OWNER TO app;

--
-- Name: events_id_seq; Type: SEQUENCE; Schema: public; Owner: app
--

CREATE SEQUENCE public.events_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.events_id_seq OWNER TO app;

--
-- Name: events_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: app
--

ALTER SEQUENCE public.events_id_seq OWNED BY public.events.id;


--
-- Name: events id; Type: DEFAULT; Schema: public; Owner: app
--

ALTER TABLE ONLY public.events ALTER COLUMN id SET DEFAULT nextval('public.events_id_seq'::regclass);


--
-- Data for Name: events; Type: TABLE DATA; Schema: public; Owner: app
--

COPY public.events (id, payload, created_at) FROM stdin;
1	hello	2025-08-19 22:55:11.311082
2	hello	2025-08-19 22:55:11.314759
3	hi	2025-08-19 22:55:11.315676
4	one	2025-08-19 22:55:16.446945
5	two	2025-08-19 22:55:16.454747
6	three	2025-08-19 22:55:16.461555
7	one	2025-08-19 22:57:56.652058
8	two	2025-08-19 22:57:56.653864
9	three	2025-08-19 22:57:56.65492
10	hello	2025-08-19 23:01:33.003604
11	hello	2025-08-19 23:01:33.035081
12	hi	2025-08-19 23:01:33.035864
13	one	2025-08-19 23:01:33.036575
14	two	2025-08-19 23:01:33.037206
15	three	2025-08-19 23:01:33.037789
16	one	2025-08-19 23:01:33.038409
17	two	2025-08-19 23:01:33.039215
18	three	2025-08-19 23:01:33.039886
19	hello	2025-08-19 23:02:17.992206
20	hello	2025-08-19 23:02:18.005812
21	hi	2025-08-19 23:02:18.006798
22	one	2025-08-19 23:02:18.00808
23	two	2025-08-19 23:02:18.008911
24	three	2025-08-19 23:02:18.009664
25	one	2025-08-19 23:02:18.010519
26	two	2025-08-19 23:02:18.011241
27	three	2025-08-19 23:02:18.011903
28	hello	2025-08-19 23:10:44.979177
29	hello	2025-08-19 23:10:44.987751
30	hi	2025-08-19 23:10:44.98876
31	one	2025-08-19 23:10:44.989559
32	two	2025-08-19 23:10:44.990716
33	three	2025-08-19 23:10:44.991467
34	one	2025-08-19 23:10:44.992079
35	two	2025-08-19 23:10:44.992993
36	three	2025-08-19 23:10:44.993796
37	msg-1	2025-08-19 23:13:12.471637
38	msg-2	2025-08-19 23:13:12.53051
39	msg-3	2025-08-19 23:13:12.541708
40	msg-4	2025-08-19 23:13:12.557012
41	msg-5	2025-08-19 23:13:12.569149
\.


--
-- Name: events_id_seq; Type: SEQUENCE SET; Schema: public; Owner: app
--

SELECT pg_catalog.setval('public.events_id_seq', 41, true);


--
-- Name: events events_pkey; Type: CONSTRAINT; Schema: public; Owner: app
--

ALTER TABLE ONLY public.events
    ADD CONSTRAINT events_pkey PRIMARY KEY (id);


--
-- PostgreSQL database dump complete
--

\unrestrict YI805yC5TlY2jceq711E6qhaNa6tngSgMXqZMqtMeemMngQDgQC683s1EQVQR9D

