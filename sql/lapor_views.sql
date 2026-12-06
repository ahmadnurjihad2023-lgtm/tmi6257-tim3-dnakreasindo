--
-- PostgreSQL database dump
--

\restrict 97Mf2d1wn866zQW2Rs8XQGv6djCWCzx4mkf2fT7R1OnLHdnP3oKH6lSM35Ug9I8

-- Dumped from database version 17.11
-- Dumped by pg_dump version 17.11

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
-- Name: lapor; Type: SCHEMA; Schema: -; Owner: -
--

CREATE SCHEMA lapor;


--
-- Name: v_nilai_persediaan; Type: VIEW; Schema: lapor; Owner: -
--

CREATE VIEW lapor.v_nilai_persediaan AS
 SELECT c.name AS perusahaan,
    round(COALESCE(sum(svl.value), (0)::numeric), 2) AS nilai_persediaan
   FROM (public.res_company c
     LEFT JOIN public.stock_valuation_layer svl ON ((svl.company_id = c.id)))
  WHERE (c.id = 2)
  GROUP BY c.name;


--
-- Name: v_pembelian_pemasok; Type: VIEW; Schema: lapor; Owner: -
--

CREATE VIEW lapor.v_pembelian_pemasok AS
 SELECT rp.name AS pemasok,
    count(*) AS jumlah_po,
    sum(po.amount_total) AS nilai
   FROM (public.purchase_order po
     JOIN public.res_partner rp ON ((rp.id = po.partner_id)))
  WHERE ((po.company_id = 2) AND ((po.state)::text = ANY ((ARRAY['purchase'::character varying, 'done'::character varying])::text[])))
  GROUP BY rp.name
  ORDER BY (sum(po.amount_total)) DESC;


--
-- Name: v_penjualan_bulanan; Type: VIEW; Schema: lapor; Owner: -
--

CREATE VIEW lapor.v_penjualan_bulanan AS
 SELECT to_char(date_trunc('month'::text, date_order), 'YYYY-MM'::text) AS bulan,
    count(*) AS jumlah_pesanan,
    sum(amount_total) AS nilai
   FROM public.sale_order
  WHERE ((company_id = 2) AND ((state)::text = ANY ((ARRAY['sale'::character varying, 'done'::character varying])::text[])))
  GROUP BY (to_char(date_trunc('month'::text, date_order), 'YYYY-MM'::text))
  ORDER BY (to_char(date_trunc('month'::text, date_order), 'YYYY-MM'::text));


--
-- Name: v_stok; Type: VIEW; Schema: lapor; Owner: -
--

CREATE VIEW lapor.v_stok AS
 SELECT (pt.name ->> 'en_US'::text) AS produk,
    sl.complete_name AS lokasi,
    sum(sq.quantity) AS saldo
   FROM (((public.stock_quant sq
     JOIN public.stock_location sl ON ((sl.id = sq.location_id)))
     JOIN public.product_product pp ON ((pp.id = sq.product_id)))
     JOIN public.product_template pt ON ((pt.id = pp.product_tmpl_id)))
  WHERE (((sl.usage)::text = 'internal'::text) AND (sq.company_id = 2))
  GROUP BY (pt.name ->> 'en_US'::text), sl.complete_name
  ORDER BY (pt.name ->> 'en_US'::text);


--
-- PostgreSQL database dump complete
--

\unrestrict 97Mf2d1wn866zQW2Rs8XQGv6djCWCzx4mkf2fT7R1OnLHdnP3oKH6lSM35Ug9I8

