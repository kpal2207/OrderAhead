--
-- PostgreSQL database cluster dump
--

-- Started on 2026-06-29 22:36:17 IST

\restrict JFB6eeSqKavqeqTeaY25xsZRwOuLJ7FbMgqiMRbdmn8HxAIY8r1UMtVKQg5bEdn

SET default_transaction_read_only = off;

SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;

--
-- Roles
--

CREATE ROLE kanikapal;
ALTER ROLE kanikapal WITH SUPERUSER INHERIT CREATEROLE CREATEDB LOGIN NOREPLICATION NOBYPASSRLS PASSWORD 'SCRAM-SHA-256$4096:8i0gHzoVDkUU+VJevqziyA==$K/5dqlQduyBbPaFhx3coLuWxEyolQG7vqgIolGNDgDk=:66ADqZNDRZzSqxGRTh+cj7segM6X9z9CamcEqADkCkw=';
CREATE ROLE postgres;
ALTER ROLE postgres WITH SUPERUSER INHERIT CREATEROLE CREATEDB LOGIN REPLICATION BYPASSRLS;

--
-- User Configurations
--








\unrestrict JFB6eeSqKavqeqTeaY25xsZRwOuLJ7FbMgqiMRbdmn8HxAIY8r1UMtVKQg5bEdn

--
-- Databases
--

--
-- Database "template1" dump
--

\connect template1

--
-- PostgreSQL database dump
--

\restrict UAnetIFvaRZmEXk7SCfZue3nqUpeZyx7WXIgSkIz5m2Z3WGCmIflysdp0KUkrwX

-- Dumped from database version 18.4 (Postgres.app)
-- Dumped by pg_dump version 18.4

-- Started on 2026-06-29 22:36:17 IST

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

-- Completed on 2026-06-29 22:36:17 IST

--
-- PostgreSQL database dump complete
--

\unrestrict UAnetIFvaRZmEXk7SCfZue3nqUpeZyx7WXIgSkIz5m2Z3WGCmIflysdp0KUkrwX

--
-- Database "OrderAhead" dump
--

--
-- PostgreSQL database dump
--

\restrict AUo0N51ka1kKrXS0pfSKRzaVr9s9aQ6I7DkCGuVkuBXub07btAmuIXWZQdj7USO

-- Dumped from database version 18.4 (Postgres.app)
-- Dumped by pg_dump version 18.4

-- Started on 2026-06-29 22:36:17 IST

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
-- TOC entry 3827 (class 1262 OID 16390)
-- Name: OrderAhead; Type: DATABASE; Schema: -; Owner: kanikapal
--

CREATE DATABASE "OrderAhead" WITH TEMPLATE = template0 ENCODING = 'UTF8' LOCALE_PROVIDER = libc LOCALE = 'en_US.UTF-8';


ALTER DATABASE "OrderAhead" OWNER TO kanikapal;

\unrestrict AUo0N51ka1kKrXS0pfSKRzaVr9s9aQ6I7DkCGuVkuBXub07btAmuIXWZQdj7USO
\connect "OrderAhead"
\restrict AUo0N51ka1kKrXS0pfSKRzaVr9s9aQ6I7DkCGuVkuBXub07btAmuIXWZQdj7USO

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
-- TOC entry 222 (class 1259 OID 16414)
-- Name: categories; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.categories (
    category_id integer NOT NULL,
    category_name character varying(50) NOT NULL,
    description text
);


ALTER TABLE public.categories OWNER TO postgres;

--
-- TOC entry 221 (class 1259 OID 16413)
-- Name: categories_category_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.categories_category_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.categories_category_id_seq OWNER TO postgres;

--
-- TOC entry 3828 (class 0 OID 0)
-- Dependencies: 221
-- Name: categories_category_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.categories_category_id_seq OWNED BY public.categories.category_id;


--
-- TOC entry 231 (class 1259 OID 16503)
-- Name: inventory; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.inventory (
    inventory_id integer NOT NULL,
    item_name character varying(100) NOT NULL,
    quantity_available numeric(10,2) NOT NULL,
    unit character varying(20) NOT NULL,
    minimum_quantity numeric(10,2) NOT NULL,
    last_updated timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT inventory_minimum_quantity_check CHECK ((minimum_quantity >= (0)::numeric)),
    CONSTRAINT inventory_quantity_available_check CHECK ((quantity_available >= (0)::numeric))
);


ALTER TABLE public.inventory OWNER TO postgres;

--
-- TOC entry 230 (class 1259 OID 16502)
-- Name: inventory_inventory_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.inventory_inventory_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.inventory_inventory_id_seq OWNER TO postgres;

--
-- TOC entry 3829 (class 0 OID 0)
-- Dependencies: 230
-- Name: inventory_inventory_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.inventory_inventory_id_seq OWNED BY public.inventory.inventory_id;


--
-- TOC entry 225 (class 1259 OID 16444)
-- Name: menu_item_categories; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.menu_item_categories (
    item_id integer NOT NULL,
    category_id integer NOT NULL
);


ALTER TABLE public.menu_item_categories OWNER TO postgres;

--
-- TOC entry 234 (class 1259 OID 16536)
-- Name: menu_item_ingredients; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.menu_item_ingredients (
    item_id integer NOT NULL,
    inventory_id integer NOT NULL,
    quantity_required numeric(10,2) NOT NULL,
    CONSTRAINT menu_item_ingredients_quantity_required_check CHECK ((quantity_required > (0)::numeric))
);


ALTER TABLE public.menu_item_ingredients OWNER TO postgres;

--
-- TOC entry 224 (class 1259 OID 16428)
-- Name: menu_items; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.menu_items (
    item_id integer NOT NULL,
    item_name character varying(100) NOT NULL,
    description text,
    price numeric(10,2) NOT NULL,
    preparation_time integer NOT NULL,
    is_available boolean DEFAULT true,
    is_preorder boolean DEFAULT true,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    category character varying(50),
    is_veg boolean DEFAULT false,
    is_jain boolean DEFAULT false,
    is_swaminarayan boolean DEFAULT false,
    CONSTRAINT menu_items_price_check CHECK ((price > (0)::numeric))
);


ALTER TABLE public.menu_items OWNER TO postgres;

--
-- TOC entry 223 (class 1259 OID 16427)
-- Name: menu_items_item_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.menu_items_item_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.menu_items_item_id_seq OWNER TO postgres;

--
-- TOC entry 3830 (class 0 OID 0)
-- Dependencies: 223
-- Name: menu_items_item_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.menu_items_item_id_seq OWNED BY public.menu_items.item_id;


--
-- TOC entry 233 (class 1259 OID 16518)
-- Name: notifications; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.notifications (
    notification_id integer NOT NULL,
    user_id integer NOT NULL,
    message text NOT NULL,
    is_read boolean DEFAULT false,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.notifications OWNER TO postgres;

--
-- TOC entry 232 (class 1259 OID 16517)
-- Name: notifications_notification_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.notifications_notification_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.notifications_notification_id_seq OWNER TO postgres;

--
-- TOC entry 3831 (class 0 OID 0)
-- Dependencies: 232
-- Name: notifications_notification_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.notifications_notification_id_seq OWNED BY public.notifications.notification_id;


--
-- TOC entry 229 (class 1259 OID 16480)
-- Name: order_items; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.order_items (
    order_item_id integer NOT NULL,
    order_id integer NOT NULL,
    item_id integer NOT NULL,
    quantity integer NOT NULL,
    item_price numeric(10,2) NOT NULL,
    CONSTRAINT order_items_quantity_check CHECK ((quantity > 0))
);


ALTER TABLE public.order_items OWNER TO postgres;

--
-- TOC entry 228 (class 1259 OID 16479)
-- Name: order_items_order_item_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.order_items_order_item_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.order_items_order_item_id_seq OWNER TO postgres;

--
-- TOC entry 3832 (class 0 OID 0)
-- Dependencies: 228
-- Name: order_items_order_item_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.order_items_order_item_id_seq OWNED BY public.order_items.order_item_id;


--
-- TOC entry 227 (class 1259 OID 16462)
-- Name: orders; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.orders (
    order_id integer NOT NULL,
    user_id integer NOT NULL,
    order_status character varying(20) DEFAULT 'PENDING'::character varying,
    total_amount numeric(10,2) NOT NULL,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT orders_order_status_check CHECK (((order_status)::text = ANY ((ARRAY['PENDING'::character varying, 'PREPARING'::character varying, 'READY'::character varying, 'COMPLETED'::character varying, 'CANCELLED'::character varying])::text[])))
);


ALTER TABLE public.orders OWNER TO postgres;

--
-- TOC entry 226 (class 1259 OID 16461)
-- Name: orders_order_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.orders_order_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.orders_order_id_seq OWNER TO postgres;

--
-- TOC entry 3833 (class 0 OID 0)
-- Dependencies: 226
-- Name: orders_order_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.orders_order_id_seq OWNED BY public.orders.order_id;


--
-- TOC entry 220 (class 1259 OID 16392)
-- Name: users; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.users (
    user_id integer NOT NULL,
    institute_id character varying(20) NOT NULL,
    name character varying(100) NOT NULL,
    email character varying(100) NOT NULL,
    phone character varying(15) NOT NULL,
    password character varying(255) NOT NULL,
    role character varying(20) NOT NULL,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT users_role_check CHECK (((role)::text = ANY ((ARRAY['STUDENT'::character varying, 'FACULTY'::character varying, 'CANTEEN_STAFF'::character varying])::text[])))
);


ALTER TABLE public.users OWNER TO postgres;

--
-- TOC entry 219 (class 1259 OID 16391)
-- Name: users_user_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.users_user_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.users_user_id_seq OWNER TO postgres;

--
-- TOC entry 3834 (class 0 OID 0)
-- Dependencies: 219
-- Name: users_user_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.users_user_id_seq OWNED BY public.users.user_id;


--
-- TOC entry 3603 (class 2604 OID 16417)
-- Name: categories category_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.categories ALTER COLUMN category_id SET DEFAULT nextval('public.categories_category_id_seq'::regclass);


--
-- TOC entry 3615 (class 2604 OID 16506)
-- Name: inventory inventory_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.inventory ALTER COLUMN inventory_id SET DEFAULT nextval('public.inventory_inventory_id_seq'::regclass);


--
-- TOC entry 3604 (class 2604 OID 16431)
-- Name: menu_items item_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.menu_items ALTER COLUMN item_id SET DEFAULT nextval('public.menu_items_item_id_seq'::regclass);


--
-- TOC entry 3617 (class 2604 OID 16521)
-- Name: notifications notification_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.notifications ALTER COLUMN notification_id SET DEFAULT nextval('public.notifications_notification_id_seq'::regclass);


--
-- TOC entry 3614 (class 2604 OID 16483)
-- Name: order_items order_item_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.order_items ALTER COLUMN order_item_id SET DEFAULT nextval('public.order_items_order_item_id_seq'::regclass);


--
-- TOC entry 3611 (class 2604 OID 16465)
-- Name: orders order_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.orders ALTER COLUMN order_id SET DEFAULT nextval('public.orders_order_id_seq'::regclass);


--
-- TOC entry 3601 (class 2604 OID 16395)
-- Name: users user_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users ALTER COLUMN user_id SET DEFAULT nextval('public.users_user_id_seq'::regclass);


--
-- TOC entry 3809 (class 0 OID 16414)
-- Dependencies: 222
-- Data for Name: categories; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.categories (category_id, category_name, description) FROM stdin;
1	Vegetarian	Vegetarian food items
2	Pizza	All types of pizzas
3	Beverages	Hot and cold drinks
4	Snacks	Light snacks and fast food
5	Desserts	Sweet dishes
\.


--
-- TOC entry 3818 (class 0 OID 16503)
-- Dependencies: 231
-- Data for Name: inventory; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.inventory (inventory_id, item_name, quantity_available, unit, minimum_quantity, last_updated) FROM stdin;
1	Bread	100.00	pieces	20.00	2026-06-29 09:49:06.64562
2	Cheese	15.00	kg	5.00	2026-06-29 09:49:06.64562
3	Tomatoes	25.00	kg	10.00	2026-06-29 09:49:06.64562
4	Coffee Powder	8.00	kg	2.00	2026-06-29 09:49:06.64562
5	Milk	30.00	L	10.00	2026-06-29 09:49:06.64562
6	Potatoes	50.00	kg	15.00	2026-06-29 09:49:06.64562
7	Chocolate Syrup	5.00	L	2.00	2026-06-29 09:49:06.64562
\.


--
-- TOC entry 3812 (class 0 OID 16444)
-- Dependencies: 225
-- Data for Name: menu_item_categories; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.menu_item_categories (item_id, category_id) FROM stdin;
1	1
1	2
2	1
2	4
3	3
4	3
5	4
6	5
\.


--
-- TOC entry 3821 (class 0 OID 16536)
-- Dependencies: 234
-- Data for Name: menu_item_ingredients; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.menu_item_ingredients (item_id, inventory_id, quantity_required) FROM stdin;
1	1	1.00
1	2	0.20
1	3	0.15
2	1	2.00
2	3	0.10
3	4	0.02
3	5	0.15
4	4	0.03
4	5	0.25
4	7	0.05
5	6	0.30
6	7	0.08
\.


--
-- TOC entry 3811 (class 0 OID 16428)
-- Dependencies: 224
-- Data for Name: menu_items; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.menu_items (item_id, item_name, description, price, preparation_time, is_available, is_preorder, created_at, category, is_veg, is_jain, is_swaminarayan) FROM stdin;
1	Veg Pizza	Fresh vegetable pizza with mozzarella cheese	180.00	15	t	t	2026-06-29 09:45:12.235503	Pizza	t	f	f
2	Veg Sandwich	Grilled sandwich with fresh vegetables	90.00	8	t	t	2026-06-29 09:45:12.235503	Snacks	t	f	f
3	Coffee	Hot brewed coffee	40.00	2	t	f	2026-06-29 09:45:12.235503	Drinks	t	f	t
4	Cold Coffee	Chilled coffee with ice cream	80.00	5	t	t	2026-06-29 09:45:12.235503	Drinks	t	f	f
5	French Fries	Crispy potato fries	70.00	10	t	t	2026-06-29 09:45:12.235503	Snacks	t	f	f
6	Brownie	Chocolate brownie	60.00	3	t	f	2026-06-29 09:45:12.235503	Desserts	t	f	f
\.


--
-- TOC entry 3820 (class 0 OID 16518)
-- Dependencies: 233
-- Data for Name: notifications; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.notifications (notification_id, user_id, message, is_read, created_at) FROM stdin;
1	1	Your order #1 has been placed successfully.	t	2026-06-29 10:12:29.859898
2	1	Your order #3 has been completed.	f	2026-06-29 10:12:29.859898
3	2	Your order #2 is ready for pickup.	f	2026-06-29 10:12:29.859898
4	4	Cheese inventory is running low.	t	2026-06-29 10:12:29.859898
5	4	Coffee Powder inventory is below minimum level.	f	2026-06-29 10:12:29.859898
\.


--
-- TOC entry 3816 (class 0 OID 16480)
-- Dependencies: 229
-- Data for Name: order_items; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.order_items (order_item_id, order_id, item_id, quantity, item_price) FROM stdin;
1	1	1	1	180.00
2	1	3	1	40.00
3	2	2	1	90.00
4	2	4	1	80.00
5	3	6	1	60.00
6	3	3	1	40.00
7	5	1	2	180.00
8	5	3	1	40.00
9	6	6	1	60.00
10	6	3	1	40.00
11	7	6	1	60.00
12	7	3	1	40.00
13	7	5	1	70.00
14	8	5	1	70.00
15	8	1	1	180.00
16	8	2	1	90.00
17	9	2	6	90.00
18	10	6	1	60.00
19	10	4	1	80.00
20	11	3	1	40.00
21	11	6	2	60.00
\.


--
-- TOC entry 3814 (class 0 OID 16462)
-- Dependencies: 227
-- Data for Name: orders; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.orders (order_id, user_id, order_status, total_amount, created_at) FROM stdin;
1	1	PENDING	220.00	2026-06-29 09:57:15.692063
2	2	READY	150.00	2026-06-29 09:57:15.692063
3	1	COMPLETED	80.00	2026-06-29 09:57:15.692063
5	1	PENDING	400.00	2026-06-29 13:26:53.329856
6	1	PENDING	100.00	2026-06-29 14:01:10.578461
7	1	PENDING	170.00	2026-06-29 14:07:14.90742
8	1	PENDING	340.00	2026-06-29 14:11:18.366202
9	1	PENDING	540.00	2026-06-29 17:17:47.949847
10	1	PENDING	140.00	2026-06-29 18:03:45.556328
11	1	PENDING	160.00	2026-06-29 18:19:55.081746
\.


--
-- TOC entry 3807 (class 0 OID 16392)
-- Dependencies: 220
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.users (user_id, institute_id, name, email, phone, password, role, created_at) FROM stdin;
1	23BCP001	Rahul Sharma	rahul@example.com	9876543210	rahul123	STUDENT	2026-06-29 09:33:56.995386
2	23BCP002	Priya Patel	priya@example.com	9876543211	priya123	STUDENT	2026-06-29 09:33:56.995386
3	FAC001	Dr. Mehta	mehta@example.com	9876543212	faculty123	FACULTY	2026-06-29 09:33:56.995386
4	STAFF001	Amit Kumar	amit@example.com	9876543213	staff123	CANTEEN_STAFF	2026-06-29 09:33:56.995386
\.


--
-- TOC entry 3835 (class 0 OID 0)
-- Dependencies: 221
-- Name: categories_category_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.categories_category_id_seq', 5, true);


--
-- TOC entry 3836 (class 0 OID 0)
-- Dependencies: 230
-- Name: inventory_inventory_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.inventory_inventory_id_seq', 7, true);


--
-- TOC entry 3837 (class 0 OID 0)
-- Dependencies: 223
-- Name: menu_items_item_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.menu_items_item_id_seq', 6, true);


--
-- TOC entry 3838 (class 0 OID 0)
-- Dependencies: 232
-- Name: notifications_notification_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.notifications_notification_id_seq', 5, true);


--
-- TOC entry 3839 (class 0 OID 0)
-- Dependencies: 228
-- Name: order_items_order_item_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.order_items_order_item_id_seq', 21, true);


--
-- TOC entry 3840 (class 0 OID 0)
-- Dependencies: 226
-- Name: orders_order_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.orders_order_id_seq', 11, true);


--
-- TOC entry 3841 (class 0 OID 0)
-- Dependencies: 219
-- Name: users_user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.users_user_id_seq', 4, true);


--
-- TOC entry 3634 (class 2606 OID 16425)
-- Name: categories categories_category_name_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.categories
    ADD CONSTRAINT categories_category_name_key UNIQUE (category_name);


--
-- TOC entry 3636 (class 2606 OID 16423)
-- Name: categories categories_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.categories
    ADD CONSTRAINT categories_pkey PRIMARY KEY (category_id);


--
-- TOC entry 3646 (class 2606 OID 16516)
-- Name: inventory inventory_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.inventory
    ADD CONSTRAINT inventory_pkey PRIMARY KEY (inventory_id);


--
-- TOC entry 3640 (class 2606 OID 16450)
-- Name: menu_item_categories menu_item_categories_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.menu_item_categories
    ADD CONSTRAINT menu_item_categories_pkey PRIMARY KEY (item_id, category_id);


--
-- TOC entry 3650 (class 2606 OID 16544)
-- Name: menu_item_ingredients menu_item_ingredients_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.menu_item_ingredients
    ADD CONSTRAINT menu_item_ingredients_pkey PRIMARY KEY (item_id, inventory_id);


--
-- TOC entry 3638 (class 2606 OID 16443)
-- Name: menu_items menu_items_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.menu_items
    ADD CONSTRAINT menu_items_pkey PRIMARY KEY (item_id);


--
-- TOC entry 3648 (class 2606 OID 16530)
-- Name: notifications notifications_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.notifications
    ADD CONSTRAINT notifications_pkey PRIMARY KEY (notification_id);


--
-- TOC entry 3644 (class 2606 OID 16491)
-- Name: order_items order_items_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.order_items
    ADD CONSTRAINT order_items_pkey PRIMARY KEY (order_item_id);


--
-- TOC entry 3642 (class 2606 OID 16473)
-- Name: orders orders_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT orders_pkey PRIMARY KEY (order_id);


--
-- TOC entry 3628 (class 2606 OID 16412)
-- Name: users users_email_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_email_key UNIQUE (email);


--
-- TOC entry 3630 (class 2606 OID 16410)
-- Name: users users_institute_id_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_institute_id_key UNIQUE (institute_id);


--
-- TOC entry 3632 (class 2606 OID 16408)
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (user_id);


--
-- TOC entry 3651 (class 2606 OID 16456)
-- Name: menu_item_categories menu_item_categories_category_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.menu_item_categories
    ADD CONSTRAINT menu_item_categories_category_id_fkey FOREIGN KEY (category_id) REFERENCES public.categories(category_id) ON DELETE CASCADE;


--
-- TOC entry 3652 (class 2606 OID 16451)
-- Name: menu_item_categories menu_item_categories_item_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.menu_item_categories
    ADD CONSTRAINT menu_item_categories_item_id_fkey FOREIGN KEY (item_id) REFERENCES public.menu_items(item_id) ON DELETE CASCADE;


--
-- TOC entry 3657 (class 2606 OID 16550)
-- Name: menu_item_ingredients menu_item_ingredients_inventory_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.menu_item_ingredients
    ADD CONSTRAINT menu_item_ingredients_inventory_id_fkey FOREIGN KEY (inventory_id) REFERENCES public.inventory(inventory_id) ON DELETE CASCADE;


--
-- TOC entry 3658 (class 2606 OID 16545)
-- Name: menu_item_ingredients menu_item_ingredients_item_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.menu_item_ingredients
    ADD CONSTRAINT menu_item_ingredients_item_id_fkey FOREIGN KEY (item_id) REFERENCES public.menu_items(item_id) ON DELETE CASCADE;


--
-- TOC entry 3656 (class 2606 OID 16531)
-- Name: notifications notifications_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.notifications
    ADD CONSTRAINT notifications_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(user_id) ON DELETE CASCADE;


--
-- TOC entry 3654 (class 2606 OID 16497)
-- Name: order_items order_items_item_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.order_items
    ADD CONSTRAINT order_items_item_id_fkey FOREIGN KEY (item_id) REFERENCES public.menu_items(item_id) ON DELETE CASCADE;


--
-- TOC entry 3655 (class 2606 OID 16492)
-- Name: order_items order_items_order_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.order_items
    ADD CONSTRAINT order_items_order_id_fkey FOREIGN KEY (order_id) REFERENCES public.orders(order_id) ON DELETE CASCADE;


--
-- TOC entry 3653 (class 2606 OID 16474)
-- Name: orders orders_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT orders_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(user_id) ON DELETE CASCADE;


-- Completed on 2026-06-29 22:36:17 IST

--
-- PostgreSQL database dump complete
--

\unrestrict AUo0N51ka1kKrXS0pfSKRzaVr9s9aQ6I7DkCGuVkuBXub07btAmuIXWZQdj7USO

--
-- Database "kanikapal" dump
--

--
-- PostgreSQL database dump
--

\restrict 4SR6Sfo6y3QL5C7HU3Vy8oBa6IRx1tIDcVnKXD2eBEH4wWgIw0THXpPchiNO5S4

-- Dumped from database version 18.4 (Postgres.app)
-- Dumped by pg_dump version 18.4

-- Started on 2026-06-29 22:36:17 IST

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
-- TOC entry 3710 (class 1262 OID 16385)
-- Name: kanikapal; Type: DATABASE; Schema: -; Owner: kanikapal
--

CREATE DATABASE kanikapal WITH TEMPLATE = template0 ENCODING = 'UTF8' LOCALE_PROVIDER = icu LOCALE = 'en_US.UTF-8' ICU_LOCALE = 'en-US';


ALTER DATABASE kanikapal OWNER TO kanikapal;

\unrestrict 4SR6Sfo6y3QL5C7HU3Vy8oBa6IRx1tIDcVnKXD2eBEH4wWgIw0THXpPchiNO5S4
\connect kanikapal
\restrict 4SR6Sfo6y3QL5C7HU3Vy8oBa6IRx1tIDcVnKXD2eBEH4wWgIw0THXpPchiNO5S4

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

-- Completed on 2026-06-29 22:36:17 IST

--
-- PostgreSQL database dump complete
--

\unrestrict 4SR6Sfo6y3QL5C7HU3Vy8oBa6IRx1tIDcVnKXD2eBEH4wWgIw0THXpPchiNO5S4

--
-- Database "postgres" dump
--

\connect postgres

--
-- PostgreSQL database dump
--

\restrict pd85INLeEYsMyVAxbGmDSSWIOiNfSzgHCnfCdGGf0IUWlNfLUyx8JjjasH3bxcI

-- Dumped from database version 18.4 (Postgres.app)
-- Dumped by pg_dump version 18.4

-- Started on 2026-06-29 22:36:17 IST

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

-- Completed on 2026-06-29 22:36:17 IST

--
-- PostgreSQL database dump complete
--

\unrestrict pd85INLeEYsMyVAxbGmDSSWIOiNfSzgHCnfCdGGf0IUWlNfLUyx8JjjasH3bxcI

-- Completed on 2026-06-29 22:36:17 IST

--
-- PostgreSQL database cluster dump complete
--

