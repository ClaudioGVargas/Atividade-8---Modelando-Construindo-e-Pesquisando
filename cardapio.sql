--
-- PostgreSQL database dump
--

\restrict UsKKGgDRbgfYYj3VnebG7G0GwSRkt55RiSzxufK7heqDAT9b5m2kaKaNYC6nUTs

-- Dumped from database version 17.6
-- Dumped by pg_dump version 17.6

-- Started on 2025-10-28 17:46:34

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
-- TOC entry 218 (class 1259 OID 17052)
-- Name: cardapio; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.cardapio (
    id_cardapio integer NOT NULL,
    nome_item character varying(100) NOT NULL,
    descricao text,
    preco_unitario numeric(10,2) NOT NULL
);


ALTER TABLE public.cardapio OWNER TO postgres;

--
-- TOC entry 4895 (class 0 OID 17052)
-- Dependencies: 218
-- Data for Name: cardapio; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.cardapio (id_cardapio, nome_item, descricao, preco_unitario) FROM stdin;
\.


--
-- TOC entry 4747 (class 2606 OID 17060)
-- Name: cardapio cardapio_nome_item_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cardapio
    ADD CONSTRAINT cardapio_nome_item_key UNIQUE (nome_item);


--
-- TOC entry 4749 (class 2606 OID 17058)
-- Name: cardapio cardapio_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cardapio
    ADD CONSTRAINT cardapio_pkey PRIMARY KEY (id_cardapio);


-- Completed on 2025-10-28 17:46:34

--
-- PostgreSQL database dump complete
--

\unrestrict UsKKGgDRbgfYYj3VnebG7G0GwSRkt55RiSzxufK7heqDAT9b5m2kaKaNYC6nUTs

