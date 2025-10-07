--
-- PostgreSQL database dump
--

\restrict bTcoJATemlsVunjkU2tpVLApM4MEtTgXYMhlH01llTVgeyyJAH0CEoiBFPqFDOx

-- Dumped from database version 18.0
-- Dumped by pg_dump version 18.0

-- Started on 2025-10-07 17:14:08

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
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
-- TOC entry 222 (class 1259 OID 16438)
-- Name: courses; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.courses (
    course_id integer NOT NULL,
    course_name character varying(100) NOT NULL,
    credits integer,
    department character varying(100),
    CONSTRAINT courses_credits_check CHECK ((credits > 0))
);


ALTER TABLE public.courses OWNER TO postgres;

--
-- TOC entry 221 (class 1259 OID 16437)
-- Name: courses_course_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.courses_course_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.courses_course_id_seq OWNER TO postgres;

--
-- TOC entry 5047 (class 0 OID 0)
-- Dependencies: 221
-- Name: courses_course_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.courses_course_id_seq OWNED BY public.courses.course_id;


--
-- TOC entry 226 (class 1259 OID 16459)
-- Name: enrollments; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.enrollments (
    enrollment_id integer NOT NULL,
    student_id integer,
    course_id integer,
    semester character varying(10),
    year integer,
    grade character varying(2),
    CONSTRAINT enrollments_year_check CHECK ((year >= 2000))
);


ALTER TABLE public.enrollments OWNER TO postgres;

--
-- TOC entry 225 (class 1259 OID 16458)
-- Name: enrollments_enrollment_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.enrollments_enrollment_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.enrollments_enrollment_id_seq OWNER TO postgres;

--
-- TOC entry 5048 (class 0 OID 0)
-- Dependencies: 225
-- Name: enrollments_enrollment_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.enrollments_enrollment_id_seq OWNED BY public.enrollments.enrollment_id;


--
-- TOC entry 224 (class 1259 OID 16448)
-- Name: instructors; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.instructors (
    instructor_id integer NOT NULL,
    first_name character varying(50) NOT NULL,
    last_name character varying(50) NOT NULL,
    hire_date date NOT NULL,
    department character varying(100)
);


ALTER TABLE public.instructors OWNER TO postgres;

--
-- TOC entry 223 (class 1259 OID 16447)
-- Name: instructors_instructor_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.instructors_instructor_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.instructors_instructor_id_seq OWNER TO postgres;

--
-- TOC entry 5049 (class 0 OID 0)
-- Dependencies: 223
-- Name: instructors_instructor_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.instructors_instructor_id_seq OWNED BY public.instructors.instructor_id;


--
-- TOC entry 220 (class 1259 OID 16426)
-- Name: students; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.students (
    student_id integer NOT NULL,
    first_name character varying(50) NOT NULL,
    last_name character varying(50) NOT NULL,
    date_of_birth date NOT NULL,
    enrollment_date date NOT NULL,
    major character varying(100)
);


ALTER TABLE public.students OWNER TO postgres;

--
-- TOC entry 219 (class 1259 OID 16425)
-- Name: students_student_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.students_student_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.students_student_id_seq OWNER TO postgres;

--
-- TOC entry 5050 (class 0 OID 0)
-- Dependencies: 219
-- Name: students_student_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.students_student_id_seq OWNED BY public.students.student_id;


--
-- TOC entry 4872 (class 2604 OID 16441)
-- Name: courses course_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.courses ALTER COLUMN course_id SET DEFAULT nextval('public.courses_course_id_seq'::regclass);


--
-- TOC entry 4874 (class 2604 OID 16462)
-- Name: enrollments enrollment_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.enrollments ALTER COLUMN enrollment_id SET DEFAULT nextval('public.enrollments_enrollment_id_seq'::regclass);


--
-- TOC entry 4873 (class 2604 OID 16451)
-- Name: instructors instructor_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.instructors ALTER COLUMN instructor_id SET DEFAULT nextval('public.instructors_instructor_id_seq'::regclass);


--
-- TOC entry 4871 (class 2604 OID 16429)
-- Name: students student_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.students ALTER COLUMN student_id SET DEFAULT nextval('public.students_student_id_seq'::regclass);


--
-- TOC entry 5037 (class 0 OID 16438)
-- Dependencies: 222
-- Data for Name: courses; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.courses (course_id, course_name, credits, department) FROM stdin;
1	Database Systems	4	Computer Science
2	Web Development	3	Information Technology
3	Network Security	4	Cyber Security
4	Software Engineering	3	Computer Science
5	Machine Learning	4	Data Science
6	Operating Systems	3	Computer Engineering
7	AI Fundamentals	5	Artificial Intelligence
8	Ethical Hacking	4	Cyber Security
\.


--
-- TOC entry 5041 (class 0 OID 16459)
-- Dependencies: 226
-- Data for Name: enrollments; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.enrollments (enrollment_id, student_id, course_id, semester, year, grade) FROM stdin;
1	1	1	Fall	2020	A
2	1	2	Spring	2021	B
3	2	1	Fall	2021	A
4	2	5	Spring	2022	B
5	3	3	Fall	2019	A
6	3	8	Spring	2020	B
7	4	4	Fall	2020	A
8	4	6	Spring	2021	A
9	5	1	Fall	2018	B
10	5	6	Spring	2019	A
11	6	5	Fall	2021	A
12	6	2	Spring	2022	B
13	7	7	Fall	2022	A
14	7	5	Spring	2023	A
15	8	2	Fall	2020	B
16	8	4	Spring	2021	A
17	9	3	Fall	2019	C
18	9	8	Spring	2020	B
19	10	1	Fall	2018	A
20	10	5	Spring	2019	A
\.


--
-- TOC entry 5039 (class 0 OID 16448)
-- Dependencies: 224
-- Data for Name: instructors; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.instructors (instructor_id, first_name, last_name, hire_date, department) FROM stdin;
1	David	Clark	2015-03-12	Computer Science
2	Susan	Adams	2017-07-23	Information Technology
3	Thomas	Lee	2018-05-14	Cyber Security
4	Karen	White	2016-08-30	Data Science
5	Charles	Harris	2014-11-11	Artificial Intelligence
\.


--
-- TOC entry 5035 (class 0 OID 16426)
-- Dependencies: 220
-- Data for Name: students; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.students (student_id, first_name, last_name, date_of_birth, enrollment_date, major) FROM stdin;
1	John	Doe	2001-04-15	2020-09-01	Computer Science
2	Mary	Smith	2002-07-10	2021-09-01	Information Technology
3	James	Brown	2000-11-22	2019-09-01	Cyber Security
4	Linda	Johnson	2001-02-05	2020-09-01	Software Engineering
5	Michael	Davis	1999-09-09	2018-09-01	Computer Engineering
6	Patricia	Wilson	2002-12-17	2021-09-01	Data Science
7	Robert	Miller	2003-01-10	2022-09-01	Artificial Intelligence
8	Jennifer	Taylor	2001-06-30	2020-09-01	Computer Science
9	William	Anderson	2000-03-15	2019-09-01	Networking
10	Elizabeth	Thomas	1999-10-25	2018-09-01	Information Systems
\.


--
-- TOC entry 5051 (class 0 OID 0)
-- Dependencies: 221
-- Name: courses_course_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.courses_course_id_seq', 8, true);


--
-- TOC entry 5052 (class 0 OID 0)
-- Dependencies: 225
-- Name: enrollments_enrollment_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.enrollments_enrollment_id_seq', 20, true);


--
-- TOC entry 5053 (class 0 OID 0)
-- Dependencies: 223
-- Name: instructors_instructor_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.instructors_instructor_id_seq', 5, true);


--
-- TOC entry 5054 (class 0 OID 0)
-- Dependencies: 219
-- Name: students_student_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.students_student_id_seq', 10, true);


--
-- TOC entry 4880 (class 2606 OID 16446)
-- Name: courses courses_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.courses
    ADD CONSTRAINT courses_pkey PRIMARY KEY (course_id);


--
-- TOC entry 4884 (class 2606 OID 16466)
-- Name: enrollments enrollments_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.enrollments
    ADD CONSTRAINT enrollments_pkey PRIMARY KEY (enrollment_id);


--
-- TOC entry 4882 (class 2606 OID 16457)
-- Name: instructors instructors_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.instructors
    ADD CONSTRAINT instructors_pkey PRIMARY KEY (instructor_id);


--
-- TOC entry 4878 (class 2606 OID 16436)
-- Name: students students_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.students
    ADD CONSTRAINT students_pkey PRIMARY KEY (student_id);


--
-- TOC entry 4885 (class 2606 OID 16472)
-- Name: enrollments enrollments_course_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.enrollments
    ADD CONSTRAINT enrollments_course_id_fkey FOREIGN KEY (course_id) REFERENCES public.courses(course_id) ON DELETE CASCADE;


--
-- TOC entry 4886 (class 2606 OID 16467)
-- Name: enrollments enrollments_student_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.enrollments
    ADD CONSTRAINT enrollments_student_id_fkey FOREIGN KEY (student_id) REFERENCES public.students(student_id) ON DELETE CASCADE;


-- Completed on 2025-10-07 17:14:09

--
-- PostgreSQL database dump complete
--

\unrestrict bTcoJATemlsVunjkU2tpVLApM4MEtTgXYMhlH01llTVgeyyJAH0CEoiBFPqFDOx

