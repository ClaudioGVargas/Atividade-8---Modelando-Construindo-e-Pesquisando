--
-- PostgreSQL database dump
--

\restrict 2UKruI4EzalwESLkSiA8yJ054LFnahqUlJ51jOVlgKPSC1uIwBG01LdtvGttnbP

-- Dumped from database version 17.6
-- Dumped by pg_dump version 17.6

-- Started on 2025-10-28 17:19:32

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
-- TOC entry 218 (class 1259 OID 17081)
-- Name: cardapio; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.cardapio (
    id_cardapio integer NOT NULL,
    nome_item character varying(100) NOT NULL,
    descricao text,
    preco_unitario numeric(10,2)
);


ALTER TABLE public.cardapio OWNER TO postgres;

--
-- TOC entry 217 (class 1259 OID 17076)
-- Name: comanda; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.comanda (
    id_comanda integer NOT NULL,
    data date NOT NULL,
    nr_mesa integer NOT NULL,
    nome_cliente character varying(100) NOT NULL
);


ALTER TABLE public.comanda OWNER TO postgres;

--
-- TOC entry 219 (class 1259 OID 17090)
-- Name: item_comanda; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.item_comanda (
    id_item_comanda integer NOT NULL,
    quantidade integer NOT NULL,
    id_comanda integer NOT NULL,
    id_cardapio integer NOT NULL
);


ALTER TABLE public.item_comanda OWNER TO postgres;

--
-- TOC entry 4903 (class 0 OID 17081)
-- Dependencies: 218
-- Data for Name: cardapio; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.cardapio (id_cardapio, nome_item, descricao, preco_unitario) FROM stdin;
1	Cafe Expresso	forte	15.00
2	Capuccino	vaporizado	10.00
3	Cafe com Leite	cafe com espuma	19.00
4	Pão de Queijo	pão feito com queijo	2.50
5	Misto Quente	queijo e presunto	15.60
\.


--
-- TOC entry 4902 (class 0 OID 17076)
-- Dependencies: 217
-- Data for Name: comanda; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.comanda (id_comanda, data, nr_mesa, nome_cliente) FROM stdin;
1	2025-10-02	5	Ronaldo
2	2025-10-02	2	Diego
3	2024-10-06	3	Gerald
4	2024-10-06	1	Yennefer
5	2024-10-03	7	Dandelion
10	2025-10-06	3	Peter
\.


--
-- TOC entry 4904 (class 0 OID 17090)
-- Dependencies: 219
-- Data for Name: item_comanda; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.item_comanda (id_item_comanda, quantidade, id_comanda, id_cardapio) FROM stdin;
1	2	1	3
2	4	4	5
3	5	3	3
4	62	5	2
5	99	3	4
\.


--
-- TOC entry 4752 (class 2606 OID 17089)
-- Name: cardapio cardapio_nome_item_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cardapio
    ADD CONSTRAINT cardapio_nome_item_key UNIQUE (nome_item);


--
-- TOC entry 4754 (class 2606 OID 17087)
-- Name: cardapio cardapio_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cardapio
    ADD CONSTRAINT cardapio_pkey PRIMARY KEY (id_cardapio);


--
-- TOC entry 4750 (class 2606 OID 17080)
-- Name: comanda comanda_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.comanda
    ADD CONSTRAINT comanda_pkey PRIMARY KEY (id_comanda);


--
-- TOC entry 4756 (class 2606 OID 17094)
-- Name: item_comanda item_comanda_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.item_comanda
    ADD CONSTRAINT item_comanda_pkey PRIMARY KEY (id_item_comanda);


-- Completed on 2025-10-28 17:19:32

--
-- PostgreSQL database dump complete
--

\unrestrict 2UKruI4EzalwESLkSiA8yJ054LFnahqUlJ51jOVlgKPSC1uIwBG01LdtvGttnbP

