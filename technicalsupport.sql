--
-- PostgreSQL database dump
--

\restrict Rcmkgz0aDnDDkY41EBc0Z1z1WhJ7hVQyXN6qBseGAXzEPFm20smLpnNeImLPMBC

-- Dumped from database version 18.0
-- Dumped by pg_dump version 18.0

-- Started on 2026-06-04 12:45:56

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

--
-- TOC entry 5 (class 2615 OID 82932)
-- Name: technicalsupport; Type: SCHEMA; Schema: -; Owner: postgres
--

CREATE SCHEMA technicalsupport;


ALTER SCHEMA technicalsupport OWNER TO postgres;

--
-- TOC entry 233 (class 1255 OID 115699)
-- Name: image_post(character varying, character varying, integer); Type: FUNCTION; Schema: technicalsupport; Owner: postgres
--

CREATE FUNCTION technicalsupport.image_post(in_file_name character varying, in_file_ext character varying, in_fk_techsupport integer) RETURNS TABLE(pk_image integer)
    LANGUAGE plpgsql
    AS $$
BEGIN
    INSERT INTO technicalsupport.image (file_name,
        file_ext,
        fk_techsupport)
    VALUES (in_file_name,
        in_file_ext,
        in_fk_techsupport);

    RETURN QUERY SELECT 
        MAX(technicalsupport.image.pk_image)
    FROM technicalsupport.image;
END;
$$;


ALTER FUNCTION technicalsupport.image_post(in_file_name character varying, in_file_ext character varying, in_fk_techsupport integer) OWNER TO postgres;

--
-- TOC entry 234 (class 1255 OID 115700)
-- Name: status_get(); Type: FUNCTION; Schema: technicalsupport; Owner: postgres
--

CREATE FUNCTION technicalsupport.status_get() RETURNS TABLE(pk_status smallint, title character varying)
    LANGUAGE plpgsql
    AS $$
BEGIN
    RETURN QUERY SELECT 
        technicalsupport.status.pk_status,
        technicalsupport.status.title
    FROM technicalsupport.status
    ORDER BY technicalsupport.status.pk_status;
END;
$$;


ALTER FUNCTION technicalsupport.status_get() OWNER TO postgres;

--
-- TOC entry 252 (class 1255 OID 115887)
-- Name: techsupport_create(character varying, integer, smallint, integer); Type: FUNCTION; Schema: technicalsupport; Owner: postgres
--

CREATE FUNCTION technicalsupport.techsupport_create(in_destription character varying, in_fk_issuecategory integer, in_fk_status smallint, in_fk_user integer) RETURNS TABLE(pk_techsupport integer)
    LANGUAGE plpgsql
    AS $$
BEGIN
    INSERT INTO technicalsupport.techsupport(destription, fk_issuecategory, fk_status, fk_user)
    VALUES (in_destription, in_fk_issuecategory, in_fk_status, in_fk_user);
    RETURN QUERY 
    SELECT MAX(technicalsupport.techsupport.pk_techsupport) 
    FROM technicalsupport.techsupport;
END;
$$;


ALTER FUNCTION technicalsupport.techsupport_create(in_destription character varying, in_fk_issuecategory integer, in_fk_status smallint, in_fk_user integer) OWNER TO postgres;

--
-- TOC entry 246 (class 1255 OID 115701)
-- Name: techsupport_get(integer); Type: FUNCTION; Schema: technicalsupport; Owner: postgres
--

CREATE FUNCTION technicalsupport.techsupport_get(in_pk_user integer) RETURNS TABLE(pk_techsupport integer, destription character varying, fk_status smallint, status_title character varying, fk_issuecategory integer, category_title character varying, fk_user integer, username character varying)
    LANGUAGE plpgsql
    AS $$
BEGIN
    RETURN QUERY 
    SELECT 
        technicalsupport.techsupport.pk_techsupport,
        technicalsupport.techsupport.destription,
        technicalsupport.techsupport.fk_status,
        technicalsupport.status.title,
        technicalsupport.techsupport.fk_issuecategory,
        technicalsupport.issuecategory.title,
        technicalsupport.techsupport.fk_user,
        technicalsupport.user.username
    FROM technicalsupport.techsupport
    INNER JOIN technicalsupport.status 
        ON technicalsupport.status.pk_status = technicalsupport.techsupport.fk_status
    INNER JOIN technicalsupport.user 
        ON technicalsupport.user.pk_user = technicalsupport.techsupport.fk_user
    LEFT JOIN technicalsupport.issuecategory 
        ON technicalsupport.issuecategory."pk_issue category" = technicalsupport.techsupport.fk_issuecategory
    WHERE technicalsupport.techsupport.fk_user = in_pk_user;
END;
$$;


ALTER FUNCTION technicalsupport.techsupport_get(in_pk_user integer) OWNER TO postgres;

--
-- TOC entry 247 (class 1255 OID 115702)
-- Name: techsupport_get_v2(integer); Type: FUNCTION; Schema: technicalsupport; Owner: postgres
--

CREATE FUNCTION technicalsupport.techsupport_get_v2(in_pk_user integer) RETURNS TABLE(pk_techsupport integer, destription character varying, fk_status smallint, status_title character varying, fk_issuecategory integer, category_title character varying, fk_user integer, username character varying)
    LANGUAGE plpgsql
    AS $$
BEGIN
    RETURN QUERY 
    SELECT 
        technicalsupport.techsupport.pk_techsupport,
        technicalsupport.techsupport.destription,
        technicalsupport.techsupport.fk_status,
        technicalsupport.status.title,
        technicalsupport.techsupport.fk_issuecategory,
        technicalsupport.issuecategory.title,
        technicalsupport.techsupport.fk_user,
        technicalsupport.user.username
    FROM technicalsupport.techsupport
    INNER JOIN technicalsupport.status 
        ON technicalsupport.status.pk_status = technicalsupport.techsupport.fk_status
    INNER JOIN technicalsupport.user 
        ON technicalsupport.user.pk_user = technicalsupport.techsupport.fk_user
    LEFT JOIN technicalsupport.issuecategory 
        ON technicalsupport.issuecategory."pk_issue category" = technicalsupport.techsupport.fk_issuecategory
    WHERE 
        CASE 
            WHEN in_pk_user IS NULL THEN 
                technicalsupport.techsupport.fk_user IN (SELECT technicalsupport.user.pk_user FROM technicalsupport.user)
            ELSE 
                technicalsupport.techsupport.fk_user = in_pk_user
        END
    ORDER BY technicalsupport.techsupport.pk_techsupport;
END;
$$;


ALTER FUNCTION technicalsupport.techsupport_get_v2(in_pk_user integer) OWNER TO postgres;

--
-- TOC entry 248 (class 1255 OID 115703)
-- Name: techsupport_patch(integer, smallint); Type: FUNCTION; Schema: technicalsupport; Owner: postgres
--

CREATE FUNCTION technicalsupport.techsupport_patch(in_pk_techsupport integer, in_fk_status smallint) RETURNS TABLE(confirm boolean)
    LANGUAGE plpgsql
    AS $$
BEGIN
    UPDATE technicalsupport.techsupport
    SET fk_status = in_fk_status
    WHERE technicalsupport.techsupport.pk_techsupport = in_pk_techsupport;

    RETURN QUERY SELECT (
        CASE WHEN(SELECT technicalsupport.techsupport.fk_status 
             FROM technicalsupport.techsupport 
             WHERE technicalsupport.techsupport.pk_techsupport = in_pk_techsupport 
             LIMIT 1) = in_fk_status
        THEN True
        ELSE False
        END);
END;
$$;


ALTER FUNCTION technicalsupport.techsupport_patch(in_pk_techsupport integer, in_fk_status smallint) OWNER TO postgres;

--
-- TOC entry 249 (class 1255 OID 115704)
-- Name: techsupport_post(character varying, integer, integer); Type: FUNCTION; Schema: technicalsupport; Owner: postgres
--

CREATE FUNCTION technicalsupport.techsupport_post(in_destription character varying, in_fk_issuecategory integer, in_fk_user integer) RETURNS TABLE(pk_techsupport integer)
    LANGUAGE plpgsql
    AS $$
BEGIN
    INSERT INTO technicalsupport.techsupport (
        destription,
        fk_issuecategory,
        fk_status,
        fk_user)
    VALUES (in_destription,
        in_fk_issuecategory,
        (SELECT MIN(technicalsupport.status.pk_status) FROM technicalsupport.status),
        in_fk_user );

    RETURN QUERY SELECT 
        MAX(technicalsupport.techsupport.pk_techsupport)
    FROM technicalsupport.techsupport;
END;
$$;


ALTER FUNCTION technicalsupport.techsupport_post(in_destription character varying, in_fk_issuecategory integer, in_fk_user integer) OWNER TO postgres;

--
-- TOC entry 250 (class 1255 OID 115705)
-- Name: user_activate(integer); Type: FUNCTION; Schema: technicalsupport; Owner: postgres
--

CREATE FUNCTION technicalsupport.user_activate(in_pk_user integer) RETURNS TABLE(confirm boolean)
    LANGUAGE plpgsql
    AS $$
BEGIN
    UPDATE technicalsupport.user
    SET is_active = True
    WHERE technicalsupport.user.pk_user = in_pk_user;

    RETURN QUERY SELECT 
        technicalsupport.user.is_active = True
    FROM technicalsupport.user
    WHERE technicalsupport.user.pk_user = in_pk_user;
END;
$$;


ALTER FUNCTION technicalsupport.user_activate(in_pk_user integer) OWNER TO postgres;

--
-- TOC entry 251 (class 1255 OID 115706)
-- Name: user_get(character varying); Type: FUNCTION; Schema: technicalsupport; Owner: postgres
--

CREATE FUNCTION technicalsupport.user_get(in_search_value character varying) RETURNS TABLE(pk_user integer, lastname character varying, firstname character varying, username character varying, password character varying, is_admin boolean, is_active boolean)
    LANGUAGE plpgsql
    AS $$
BEGIN
    RETURN QUERY SELECT 
        technicalsupport.user.pk_user,
        technicalsupport.user.lastname,
        technicalsupport.user.firstname,
        technicalsupport.user.username,
        technicalsupport.user.password,
        technicalsupport.user.is_admin,
        technicalsupport.user.is_active
    FROM technicalsupport.user
    WHERE technicalsupport.user.username ILIKE in_search_value;
END;
$$;


ALTER FUNCTION technicalsupport.user_get(in_search_value character varying) OWNER TO postgres;

--
-- TOC entry 232 (class 1255 OID 115707)
-- Name: user_post(character varying, character varying, character varying, character varying, character varying, character varying, character varying); Type: FUNCTION; Schema: technicalsupport; Owner: postgres
--

CREATE FUNCTION technicalsupport.user_post(in_lastname character varying, in_firstname character varying, in_middlename character varying, in_username character varying, in_password character varying, in_email character varying, in_phone character varying) RETURNS TABLE(pk_user integer)
    LANGUAGE plpgsql
    AS $$
BEGIN
    INSERT INTO technicalsupport.user(lastname,
        firstname,
        middlename,
        username,
        password,
        email,
        phone,
        is_admin,
        is_active)
    VALUES(in_lastname,
        in_firstname,
        in_middlename,
        in_username,
        in_password,
        in_email,
        in_phone,
        False,
        False);

    RETURN QUERY SELECT MAX(technicalsupport.user.pk_user) FROM technicalsupport.user;
END;
$$;


ALTER FUNCTION technicalsupport.user_post(in_lastname character varying, in_firstname character varying, in_middlename character varying, in_username character varying, in_password character varying, in_email character varying, in_phone character varying) OWNER TO postgres;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- TOC entry 222 (class 1259 OID 82954)
-- Name: department; Type: TABLE; Schema: technicalsupport; Owner: postgres
--

CREATE TABLE technicalsupport.department (
    pk_department integer NOT NULL,
    title character varying(255) NOT NULL,
    fk_user integer NOT NULL
);


ALTER TABLE technicalsupport.department OWNER TO postgres;

--
-- TOC entry 221 (class 1259 OID 82953)
-- Name: department_pk_department_seq; Type: SEQUENCE; Schema: technicalsupport; Owner: postgres
--

CREATE SEQUENCE technicalsupport.department_pk_department_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE technicalsupport.department_pk_department_seq OWNER TO postgres;

--
-- TOC entry 5006 (class 0 OID 0)
-- Dependencies: 221
-- Name: department_pk_department_seq; Type: SEQUENCE OWNED BY; Schema: technicalsupport; Owner: postgres
--

ALTER SEQUENCE technicalsupport.department_pk_department_seq OWNED BY technicalsupport.department.pk_department;


--
-- TOC entry 231 (class 1259 OID 115775)
-- Name: image; Type: TABLE; Schema: technicalsupport; Owner: postgres
--

CREATE TABLE technicalsupport.image (
    pk_image integer NOT NULL,
    file_name character varying(60) NOT NULL,
    file_ext character varying(5) NOT NULL,
    fk_techsupport integer NOT NULL
);


ALTER TABLE technicalsupport.image OWNER TO postgres;

--
-- TOC entry 230 (class 1259 OID 115774)
-- Name: image_pk_image_seq; Type: SEQUENCE; Schema: technicalsupport; Owner: postgres
--

CREATE SEQUENCE technicalsupport.image_pk_image_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE technicalsupport.image_pk_image_seq OWNER TO postgres;

--
-- TOC entry 5007 (class 0 OID 0)
-- Dependencies: 230
-- Name: image_pk_image_seq; Type: SEQUENCE OWNED BY; Schema: technicalsupport; Owner: postgres
--

ALTER SEQUENCE technicalsupport.image_pk_image_seq OWNED BY technicalsupport.image.pk_image;


--
-- TOC entry 224 (class 1259 OID 82967)
-- Name: issuecategory; Type: TABLE; Schema: technicalsupport; Owner: postgres
--

CREATE TABLE technicalsupport.issuecategory (
    "pk_issue category" integer NOT NULL,
    title character varying(255) NOT NULL
);


ALTER TABLE technicalsupport.issuecategory OWNER TO postgres;

--
-- TOC entry 223 (class 1259 OID 82966)
-- Name: issuecategory_pk_issue category_seq; Type: SEQUENCE; Schema: technicalsupport; Owner: postgres
--

CREATE SEQUENCE technicalsupport."issuecategory_pk_issue category_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE technicalsupport."issuecategory_pk_issue category_seq" OWNER TO postgres;

--
-- TOC entry 5008 (class 0 OID 0)
-- Dependencies: 223
-- Name: issuecategory_pk_issue category_seq; Type: SEQUENCE OWNED BY; Schema: technicalsupport; Owner: postgres
--

ALTER SEQUENCE technicalsupport."issuecategory_pk_issue category_seq" OWNED BY technicalsupport.issuecategory."pk_issue category";


--
-- TOC entry 228 (class 1259 OID 82986)
-- Name: status; Type: TABLE; Schema: technicalsupport; Owner: postgres
--

CREATE TABLE technicalsupport.status (
    pk_status smallint NOT NULL,
    title character varying(60) NOT NULL
);


ALTER TABLE technicalsupport.status OWNER TO postgres;

--
-- TOC entry 227 (class 1259 OID 82985)
-- Name: status_pk_status_seq; Type: SEQUENCE; Schema: technicalsupport; Owner: postgres
--

CREATE SEQUENCE technicalsupport.status_pk_status_seq
    AS smallint
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE technicalsupport.status_pk_status_seq OWNER TO postgres;

--
-- TOC entry 5009 (class 0 OID 0)
-- Dependencies: 227
-- Name: status_pk_status_seq; Type: SEQUENCE OWNED BY; Schema: technicalsupport; Owner: postgres
--

ALTER SEQUENCE technicalsupport.status_pk_status_seq OWNED BY technicalsupport.status.pk_status;


--
-- TOC entry 226 (class 1259 OID 82976)
-- Name: techsupport; Type: TABLE; Schema: technicalsupport; Owner: postgres
--

CREATE TABLE technicalsupport.techsupport (
    pk_techsupport integer NOT NULL,
    destription character varying(255) NOT NULL,
    fk_status smallint NOT NULL,
    fk_issuecategory integer NOT NULL,
    fk_user integer NOT NULL,
    fk_image integer
);


ALTER TABLE technicalsupport.techsupport OWNER TO postgres;

--
-- TOC entry 229 (class 1259 OID 82995)
-- Name: techsupport_fk_user_seq; Type: SEQUENCE; Schema: technicalsupport; Owner: postgres
--

CREATE SEQUENCE technicalsupport.techsupport_fk_user_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE technicalsupport.techsupport_fk_user_seq OWNER TO postgres;

--
-- TOC entry 5010 (class 0 OID 0)
-- Dependencies: 229
-- Name: techsupport_fk_user_seq; Type: SEQUENCE OWNED BY; Schema: technicalsupport; Owner: postgres
--

ALTER SEQUENCE technicalsupport.techsupport_fk_user_seq OWNED BY technicalsupport.techsupport.fk_user;


--
-- TOC entry 225 (class 1259 OID 82975)
-- Name: techsupport_pk_techsupport_seq; Type: SEQUENCE; Schema: technicalsupport; Owner: postgres
--

CREATE SEQUENCE technicalsupport.techsupport_pk_techsupport_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE technicalsupport.techsupport_pk_techsupport_seq OWNER TO postgres;

--
-- TOC entry 5011 (class 0 OID 0)
-- Dependencies: 225
-- Name: techsupport_pk_techsupport_seq; Type: SEQUENCE OWNED BY; Schema: technicalsupport; Owner: postgres
--

ALTER SEQUENCE technicalsupport.techsupport_pk_techsupport_seq OWNED BY technicalsupport.techsupport.pk_techsupport;


--
-- TOC entry 220 (class 1259 OID 82934)
-- Name: user; Type: TABLE; Schema: technicalsupport; Owner: postgres
--

CREATE TABLE technicalsupport."user" (
    pk_user integer NOT NULL,
    lastname character varying(255) NOT NULL,
    firstname character varying(255) NOT NULL,
    middlename character varying(255),
    phone character varying(12) NOT NULL,
    email character varying(120) NOT NULL,
    username character varying(60) NOT NULL,
    password character varying(255) NOT NULL,
    is_admin boolean DEFAULT false NOT NULL,
    is_active boolean DEFAULT false NOT NULL,
    fk_department integer
);


ALTER TABLE technicalsupport."user" OWNER TO postgres;

--
-- TOC entry 219 (class 1259 OID 82933)
-- Name: user_pk_user_seq; Type: SEQUENCE; Schema: technicalsupport; Owner: postgres
--

CREATE SEQUENCE technicalsupport.user_pk_user_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE technicalsupport.user_pk_user_seq OWNER TO postgres;

--
-- TOC entry 5012 (class 0 OID 0)
-- Dependencies: 219
-- Name: user_pk_user_seq; Type: SEQUENCE OWNED BY; Schema: technicalsupport; Owner: postgres
--

ALTER SEQUENCE technicalsupport.user_pk_user_seq OWNED BY technicalsupport."user".pk_user;


--
-- TOC entry 4794 (class 2604 OID 82957)
-- Name: department pk_department; Type: DEFAULT; Schema: technicalsupport; Owner: postgres
--

ALTER TABLE ONLY technicalsupport.department ALTER COLUMN pk_department SET DEFAULT nextval('technicalsupport.department_pk_department_seq'::regclass);


--
-- TOC entry 4799 (class 2604 OID 115778)
-- Name: image pk_image; Type: DEFAULT; Schema: technicalsupport; Owner: postgres
--

ALTER TABLE ONLY technicalsupport.image ALTER COLUMN pk_image SET DEFAULT nextval('technicalsupport.image_pk_image_seq'::regclass);


--
-- TOC entry 4795 (class 2604 OID 82970)
-- Name: issuecategory pk_issue category; Type: DEFAULT; Schema: technicalsupport; Owner: postgres
--

ALTER TABLE ONLY technicalsupport.issuecategory ALTER COLUMN "pk_issue category" SET DEFAULT nextval('technicalsupport."issuecategory_pk_issue category_seq"'::regclass);


--
-- TOC entry 4798 (class 2604 OID 82989)
-- Name: status pk_status; Type: DEFAULT; Schema: technicalsupport; Owner: postgres
--

ALTER TABLE ONLY technicalsupport.status ALTER COLUMN pk_status SET DEFAULT nextval('technicalsupport.status_pk_status_seq'::regclass);


--
-- TOC entry 4796 (class 2604 OID 82979)
-- Name: techsupport pk_techsupport; Type: DEFAULT; Schema: technicalsupport; Owner: postgres
--

ALTER TABLE ONLY technicalsupport.techsupport ALTER COLUMN pk_techsupport SET DEFAULT nextval('technicalsupport.techsupport_pk_techsupport_seq'::regclass);


--
-- TOC entry 4797 (class 2604 OID 82996)
-- Name: techsupport fk_user; Type: DEFAULT; Schema: technicalsupport; Owner: postgres
--

ALTER TABLE ONLY technicalsupport.techsupport ALTER COLUMN fk_user SET DEFAULT nextval('technicalsupport.techsupport_fk_user_seq'::regclass);


--
-- TOC entry 4791 (class 2604 OID 82937)
-- Name: user pk_user; Type: DEFAULT; Schema: technicalsupport; Owner: postgres
--

ALTER TABLE ONLY technicalsupport."user" ALTER COLUMN pk_user SET DEFAULT nextval('technicalsupport.user_pk_user_seq'::regclass);


--
-- TOC entry 4991 (class 0 OID 82954)
-- Dependencies: 222
-- Data for Name: department; Type: TABLE DATA; Schema: technicalsupport; Owner: postgres
--

COPY technicalsupport.department (pk_department, title, fk_user) FROM stdin;
1	Орлово	1
\.


--
-- TOC entry 5000 (class 0 OID 115775)
-- Dependencies: 231
-- Data for Name: image; Type: TABLE DATA; Schema: technicalsupport; Owner: postgres
--

COPY technicalsupport.image (pk_image, file_name, file_ext, fk_techsupport) FROM stdin;
1	Принтер	.png	1
2	Операционка	.png	2
4	Операционка	.png	2
5	Операционка	.png	2
\.


--
-- TOC entry 4993 (class 0 OID 82967)
-- Dependencies: 224
-- Data for Name: issuecategory; Type: TABLE DATA; Schema: technicalsupport; Owner: postgres
--

COPY technicalsupport.issuecategory ("pk_issue category", title) FROM stdin;
1	Технические проблемы
2	Проблемы информационной безопасности
3	Операционные проблемы
4	Организационные проблемы
5	Проблемы взаимодействия 
\.


--
-- TOC entry 4997 (class 0 OID 82986)
-- Dependencies: 228
-- Data for Name: status; Type: TABLE DATA; Schema: technicalsupport; Owner: postgres
--

COPY technicalsupport.status (pk_status, title) FROM stdin;
1	Новое
2	В процессе
3	Выполнено
4	Отменено
\.


--
-- TOC entry 4995 (class 0 OID 82976)
-- Dependencies: 226
-- Data for Name: techsupport; Type: TABLE DATA; Schema: technicalsupport; Owner: postgres
--

COPY technicalsupport.techsupport (pk_techsupport, destription, fk_status, fk_issuecategory, fk_user, fk_image) FROM stdin;
93	fdhh	1	2	2	\N
2	Система вышла из троя	2	3	2	\N
94	бубубу	1	5	1	\N
95	бубубу	1	5	1	\N
1	Сломался принтер	1	1	1	\N
\.


--
-- TOC entry 4989 (class 0 OID 82934)
-- Dependencies: 220
-- Data for Name: user; Type: TABLE DATA; Schema: technicalsupport; Owner: postgres
--

COPY technicalsupport."user" (pk_user, lastname, firstname, middlename, phone, email, username, password, is_admin, is_active, fk_department) FROM stdin;
1	Орлов	Денис	Сергеевич	79219992233	OrlovDen@mail.ru	Orel	1233124	f	f	\N
2	Шулимов	Александр	Андреевич	+79219776777	ShulimovAA@mail.ru	Shulimovv	1233432	f	t	\N
3	Иванов	Иван	Иванович	+79991234567	ivan@email.com	ivan_pro	password123	f	f	\N
\.


--
-- TOC entry 5013 (class 0 OID 0)
-- Dependencies: 221
-- Name: department_pk_department_seq; Type: SEQUENCE SET; Schema: technicalsupport; Owner: postgres
--

SELECT pg_catalog.setval('technicalsupport.department_pk_department_seq', 1, true);


--
-- TOC entry 5014 (class 0 OID 0)
-- Dependencies: 230
-- Name: image_pk_image_seq; Type: SEQUENCE SET; Schema: technicalsupport; Owner: postgres
--

SELECT pg_catalog.setval('technicalsupport.image_pk_image_seq', 5, true);


--
-- TOC entry 5015 (class 0 OID 0)
-- Dependencies: 223
-- Name: issuecategory_pk_issue category_seq; Type: SEQUENCE SET; Schema: technicalsupport; Owner: postgres
--

SELECT pg_catalog.setval('technicalsupport."issuecategory_pk_issue category_seq"', 5, true);


--
-- TOC entry 5016 (class 0 OID 0)
-- Dependencies: 227
-- Name: status_pk_status_seq; Type: SEQUENCE SET; Schema: technicalsupport; Owner: postgres
--

SELECT pg_catalog.setval('technicalsupport.status_pk_status_seq', 4, true);


--
-- TOC entry 5017 (class 0 OID 0)
-- Dependencies: 229
-- Name: techsupport_fk_user_seq; Type: SEQUENCE SET; Schema: technicalsupport; Owner: postgres
--

SELECT pg_catalog.setval('technicalsupport.techsupport_fk_user_seq', 1, false);


--
-- TOC entry 5018 (class 0 OID 0)
-- Dependencies: 225
-- Name: techsupport_pk_techsupport_seq; Type: SEQUENCE SET; Schema: technicalsupport; Owner: postgres
--

SELECT pg_catalog.setval('technicalsupport.techsupport_pk_techsupport_seq', 95, true);


--
-- TOC entry 5019 (class 0 OID 0)
-- Dependencies: 219
-- Name: user_pk_user_seq; Type: SEQUENCE SET; Schema: technicalsupport; Owner: postgres
--

SELECT pg_catalog.setval('technicalsupport.user_pk_user_seq', 3, true);


--
-- TOC entry 4803 (class 2606 OID 82962)
-- Name: department department_pkey; Type: CONSTRAINT; Schema: technicalsupport; Owner: postgres
--

ALTER TABLE ONLY technicalsupport.department
    ADD CONSTRAINT department_pkey PRIMARY KEY (pk_department);


--
-- TOC entry 4811 (class 2606 OID 115784)
-- Name: image image_pkey; Type: CONSTRAINT; Schema: technicalsupport; Owner: postgres
--

ALTER TABLE ONLY technicalsupport.image
    ADD CONSTRAINT image_pkey PRIMARY KEY (pk_image);


--
-- TOC entry 4805 (class 2606 OID 82974)
-- Name: issuecategory issuecategory_pkey; Type: CONSTRAINT; Schema: technicalsupport; Owner: postgres
--

ALTER TABLE ONLY technicalsupport.issuecategory
    ADD CONSTRAINT issuecategory_pkey PRIMARY KEY ("pk_issue category");


--
-- TOC entry 4809 (class 2606 OID 82993)
-- Name: status status_pkey; Type: CONSTRAINT; Schema: technicalsupport; Owner: postgres
--

ALTER TABLE ONLY technicalsupport.status
    ADD CONSTRAINT status_pkey PRIMARY KEY (pk_status);


--
-- TOC entry 4807 (class 2606 OID 82984)
-- Name: techsupport techsupport_pkey; Type: CONSTRAINT; Schema: technicalsupport; Owner: postgres
--

ALTER TABLE ONLY technicalsupport.techsupport
    ADD CONSTRAINT techsupport_pkey PRIMARY KEY (pk_techsupport);


--
-- TOC entry 4801 (class 2606 OID 82952)
-- Name: user user_pkey; Type: CONSTRAINT; Schema: technicalsupport; Owner: postgres
--

ALTER TABLE ONLY technicalsupport."user"
    ADD CONSTRAINT user_pkey PRIMARY KEY (pk_user);


--
-- TOC entry 4813 (class 2606 OID 99322)
-- Name: department department_fk_user_fkey; Type: FK CONSTRAINT; Schema: technicalsupport; Owner: postgres
--

ALTER TABLE ONLY technicalsupport.department
    ADD CONSTRAINT department_fk_user_fkey FOREIGN KEY (fk_user) REFERENCES technicalsupport."user"(pk_user) NOT VALID;


--
-- TOC entry 4814 (class 2606 OID 115785)
-- Name: department department_fk_user_fkey2; Type: FK CONSTRAINT; Schema: technicalsupport; Owner: postgres
--

ALTER TABLE ONLY technicalsupport.department
    ADD CONSTRAINT department_fk_user_fkey2 FOREIGN KEY (fk_user) REFERENCES technicalsupport."user"(pk_user) NOT VALID;


--
-- TOC entry 4815 (class 2606 OID 115810)
-- Name: department department_fk_user_fkey3; Type: FK CONSTRAINT; Schema: technicalsupport; Owner: postgres
--

ALTER TABLE ONLY technicalsupport.department
    ADD CONSTRAINT department_fk_user_fkey3 FOREIGN KEY (fk_user) REFERENCES technicalsupport."user"(pk_user) NOT VALID;


--
-- TOC entry 4816 (class 2606 OID 115835)
-- Name: department department_fk_user_fkey4; Type: FK CONSTRAINT; Schema: technicalsupport; Owner: postgres
--

ALTER TABLE ONLY technicalsupport.department
    ADD CONSTRAINT department_fk_user_fkey4 FOREIGN KEY (fk_user) REFERENCES technicalsupport."user"(pk_user) NOT VALID;


--
-- TOC entry 4817 (class 2606 OID 115860)
-- Name: department department_fk_user_fkey5; Type: FK CONSTRAINT; Schema: technicalsupport; Owner: postgres
--

ALTER TABLE ONLY technicalsupport.department
    ADD CONSTRAINT department_fk_user_fkey5 FOREIGN KEY (fk_user) REFERENCES technicalsupport."user"(pk_user) NOT VALID;


--
-- TOC entry 4837 (class 2606 OID 115805)
-- Name: image image_fk_techsupport_fkey; Type: FK CONSTRAINT; Schema: technicalsupport; Owner: postgres
--

ALTER TABLE ONLY technicalsupport.image
    ADD CONSTRAINT image_fk_techsupport_fkey FOREIGN KEY (fk_techsupport) REFERENCES technicalsupport.techsupport(pk_techsupport) NOT VALID;


--
-- TOC entry 4838 (class 2606 OID 115830)
-- Name: image image_fk_techsupport_fkey1; Type: FK CONSTRAINT; Schema: technicalsupport; Owner: postgres
--

ALTER TABLE ONLY technicalsupport.image
    ADD CONSTRAINT image_fk_techsupport_fkey1 FOREIGN KEY (fk_techsupport) REFERENCES technicalsupport.techsupport(pk_techsupport) NOT VALID;


--
-- TOC entry 4839 (class 2606 OID 115855)
-- Name: image image_fk_techsupport_fkey2; Type: FK CONSTRAINT; Schema: technicalsupport; Owner: postgres
--

ALTER TABLE ONLY technicalsupport.image
    ADD CONSTRAINT image_fk_techsupport_fkey2 FOREIGN KEY (fk_techsupport) REFERENCES technicalsupport.techsupport(pk_techsupport) NOT VALID;


--
-- TOC entry 4840 (class 2606 OID 115880)
-- Name: image image_fk_techsupport_fkey3; Type: FK CONSTRAINT; Schema: technicalsupport; Owner: postgres
--

ALTER TABLE ONLY technicalsupport.image
    ADD CONSTRAINT image_fk_techsupport_fkey3 FOREIGN KEY (fk_techsupport) REFERENCES technicalsupport.techsupport(pk_techsupport) NOT VALID;


--
-- TOC entry 4818 (class 2606 OID 123911)
-- Name: techsupport techsupport_fk_image_fkey; Type: FK CONSTRAINT; Schema: technicalsupport; Owner: postgres
--

ALTER TABLE ONLY technicalsupport.techsupport
    ADD CONSTRAINT techsupport_fk_image_fkey FOREIGN KEY (fk_image) REFERENCES technicalsupport.image(pk_image);


--
-- TOC entry 4819 (class 2606 OID 99337)
-- Name: techsupport techsupport_fk_issuecategory_fkey; Type: FK CONSTRAINT; Schema: technicalsupport; Owner: postgres
--

ALTER TABLE ONLY technicalsupport.techsupport
    ADD CONSTRAINT techsupport_fk_issuecategory_fkey FOREIGN KEY (fk_issuecategory) REFERENCES technicalsupport.issuecategory("pk_issue category") NOT VALID;


--
-- TOC entry 4820 (class 2606 OID 99357)
-- Name: techsupport techsupport_fk_issuecategory_fkey1; Type: FK CONSTRAINT; Schema: technicalsupport; Owner: postgres
--

ALTER TABLE ONLY technicalsupport.techsupport
    ADD CONSTRAINT techsupport_fk_issuecategory_fkey1 FOREIGN KEY (fk_issuecategory) REFERENCES technicalsupport.issuecategory("pk_issue category") NOT VALID;


--
-- TOC entry 4821 (class 2606 OID 115800)
-- Name: techsupport techsupport_fk_issuecategory_fkey2; Type: FK CONSTRAINT; Schema: technicalsupport; Owner: postgres
--

ALTER TABLE ONLY technicalsupport.techsupport
    ADD CONSTRAINT techsupport_fk_issuecategory_fkey2 FOREIGN KEY (fk_issuecategory) REFERENCES technicalsupport.issuecategory("pk_issue category") NOT VALID;


--
-- TOC entry 4822 (class 2606 OID 115825)
-- Name: techsupport techsupport_fk_issuecategory_fkey3; Type: FK CONSTRAINT; Schema: technicalsupport; Owner: postgres
--

ALTER TABLE ONLY technicalsupport.techsupport
    ADD CONSTRAINT techsupport_fk_issuecategory_fkey3 FOREIGN KEY (fk_issuecategory) REFERENCES technicalsupport.issuecategory("pk_issue category") NOT VALID;


--
-- TOC entry 4823 (class 2606 OID 115850)
-- Name: techsupport techsupport_fk_issuecategory_fkey4; Type: FK CONSTRAINT; Schema: technicalsupport; Owner: postgres
--

ALTER TABLE ONLY technicalsupport.techsupport
    ADD CONSTRAINT techsupport_fk_issuecategory_fkey4 FOREIGN KEY (fk_issuecategory) REFERENCES technicalsupport.issuecategory("pk_issue category") NOT VALID;


--
-- TOC entry 4824 (class 2606 OID 115875)
-- Name: techsupport techsupport_fk_issuecategory_fkey5; Type: FK CONSTRAINT; Schema: technicalsupport; Owner: postgres
--

ALTER TABLE ONLY technicalsupport.techsupport
    ADD CONSTRAINT techsupport_fk_issuecategory_fkey5 FOREIGN KEY (fk_issuecategory) REFERENCES technicalsupport.issuecategory("pk_issue category") NOT VALID;


--
-- TOC entry 4825 (class 2606 OID 99332)
-- Name: techsupport techsupport_fk_status_fkey; Type: FK CONSTRAINT; Schema: technicalsupport; Owner: postgres
--

ALTER TABLE ONLY technicalsupport.techsupport
    ADD CONSTRAINT techsupport_fk_status_fkey FOREIGN KEY (fk_status) REFERENCES technicalsupport.status(pk_status) NOT VALID;


--
-- TOC entry 4826 (class 2606 OID 99352)
-- Name: techsupport techsupport_fk_status_fkey1; Type: FK CONSTRAINT; Schema: technicalsupport; Owner: postgres
--

ALTER TABLE ONLY technicalsupport.techsupport
    ADD CONSTRAINT techsupport_fk_status_fkey1 FOREIGN KEY (fk_status) REFERENCES technicalsupport.status(pk_status) NOT VALID;


--
-- TOC entry 4827 (class 2606 OID 115790)
-- Name: techsupport techsupport_fk_status_fkey2; Type: FK CONSTRAINT; Schema: technicalsupport; Owner: postgres
--

ALTER TABLE ONLY technicalsupport.techsupport
    ADD CONSTRAINT techsupport_fk_status_fkey2 FOREIGN KEY (fk_status) REFERENCES technicalsupport.status(pk_status) NOT VALID;


--
-- TOC entry 4828 (class 2606 OID 115815)
-- Name: techsupport techsupport_fk_status_fkey3; Type: FK CONSTRAINT; Schema: technicalsupport; Owner: postgres
--

ALTER TABLE ONLY technicalsupport.techsupport
    ADD CONSTRAINT techsupport_fk_status_fkey3 FOREIGN KEY (fk_status) REFERENCES technicalsupport.status(pk_status) NOT VALID;


--
-- TOC entry 4829 (class 2606 OID 115840)
-- Name: techsupport techsupport_fk_status_fkey4; Type: FK CONSTRAINT; Schema: technicalsupport; Owner: postgres
--

ALTER TABLE ONLY technicalsupport.techsupport
    ADD CONSTRAINT techsupport_fk_status_fkey4 FOREIGN KEY (fk_status) REFERENCES technicalsupport.status(pk_status) NOT VALID;


--
-- TOC entry 4830 (class 2606 OID 115865)
-- Name: techsupport techsupport_fk_status_fkey5; Type: FK CONSTRAINT; Schema: technicalsupport; Owner: postgres
--

ALTER TABLE ONLY technicalsupport.techsupport
    ADD CONSTRAINT techsupport_fk_status_fkey5 FOREIGN KEY (fk_status) REFERENCES technicalsupport.status(pk_status) NOT VALID;


--
-- TOC entry 4831 (class 2606 OID 99327)
-- Name: techsupport techsupport_fk_user_fkey; Type: FK CONSTRAINT; Schema: technicalsupport; Owner: postgres
--

ALTER TABLE ONLY technicalsupport.techsupport
    ADD CONSTRAINT techsupport_fk_user_fkey FOREIGN KEY (fk_user) REFERENCES technicalsupport."user"(pk_user) NOT VALID;


--
-- TOC entry 4832 (class 2606 OID 99347)
-- Name: techsupport techsupport_fk_user_fkey1; Type: FK CONSTRAINT; Schema: technicalsupport; Owner: postgres
--

ALTER TABLE ONLY technicalsupport.techsupport
    ADD CONSTRAINT techsupport_fk_user_fkey1 FOREIGN KEY (fk_user) REFERENCES technicalsupport."user"(pk_user) NOT VALID;


--
-- TOC entry 4833 (class 2606 OID 115795)
-- Name: techsupport techsupport_fk_user_fkey2; Type: FK CONSTRAINT; Schema: technicalsupport; Owner: postgres
--

ALTER TABLE ONLY technicalsupport.techsupport
    ADD CONSTRAINT techsupport_fk_user_fkey2 FOREIGN KEY (fk_user) REFERENCES technicalsupport."user"(pk_user) NOT VALID;


--
-- TOC entry 4834 (class 2606 OID 115820)
-- Name: techsupport techsupport_fk_user_fkey3; Type: FK CONSTRAINT; Schema: technicalsupport; Owner: postgres
--

ALTER TABLE ONLY technicalsupport.techsupport
    ADD CONSTRAINT techsupport_fk_user_fkey3 FOREIGN KEY (fk_user) REFERENCES technicalsupport."user"(pk_user) NOT VALID;


--
-- TOC entry 4835 (class 2606 OID 115845)
-- Name: techsupport techsupport_fk_user_fkey4; Type: FK CONSTRAINT; Schema: technicalsupport; Owner: postgres
--

ALTER TABLE ONLY technicalsupport.techsupport
    ADD CONSTRAINT techsupport_fk_user_fkey4 FOREIGN KEY (fk_user) REFERENCES technicalsupport."user"(pk_user) NOT VALID;


--
-- TOC entry 4836 (class 2606 OID 115870)
-- Name: techsupport techsupport_fk_user_fkey5; Type: FK CONSTRAINT; Schema: technicalsupport; Owner: postgres
--

ALTER TABLE ONLY technicalsupport.techsupport
    ADD CONSTRAINT techsupport_fk_user_fkey5 FOREIGN KEY (fk_user) REFERENCES technicalsupport."user"(pk_user) NOT VALID;


--
-- TOC entry 4812 (class 2606 OID 123906)
-- Name: user user_fk_department_fkey; Type: FK CONSTRAINT; Schema: technicalsupport; Owner: postgres
--

ALTER TABLE ONLY technicalsupport."user"
    ADD CONSTRAINT user_fk_department_fkey FOREIGN KEY (fk_department) REFERENCES technicalsupport.department(pk_department);


-- Completed on 2026-06-04 12:45:56

--
-- PostgreSQL database dump complete
--

\unrestrict Rcmkgz0aDnDDkY41EBc0Z1z1WhJ7hVQyXN6qBseGAXzEPFm20smLpnNeImLPMBC

