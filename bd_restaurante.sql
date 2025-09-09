--
-- PostgreSQL database dump
--

-- Dumped from database version 17.6 (Debian 17.6-1.pgdg13+1)
-- Dumped by pg_dump version 17.5

-- Started on 2025-09-09 00:13:16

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
-- TOC entry 230 (class 1255 OID 24581)
-- Name: descontar_stock(); Type: FUNCTION; Schema: public; Owner: admin
--

CREATE FUNCTION public.descontar_stock() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
    UPDATE producto
    SET stock = stock - NEW.cantidad
    WHERE idproducto = NEW.idproducto;
    RETURN NEW;
END;
$$;


ALTER FUNCTION public.descontar_stock() OWNER TO admin;

--
-- TOC entry 232 (class 1255 OID 24585)
-- Name: insertar_cliente(character varying, character varying, character varying, character varying); Type: PROCEDURE; Schema: public; Owner: admin
--

CREATE PROCEDURE public.insertar_cliente(IN p_nombre character varying, IN p_correo character varying, IN p_telefono character varying, IN p_direccion character varying)
    LANGUAGE plpgsql
    AS $$
BEGIN
    INSERT INTO cliente (nombre, correo, telefono, direccion)
    VALUES (p_nombre, p_correo, p_telefono, p_direccion);
END;
$$;


ALTER PROCEDURE public.insertar_cliente(IN p_nombre character varying, IN p_correo character varying, IN p_telefono character varying, IN p_direccion character varying) OWNER TO admin;

--
-- TOC entry 231 (class 1255 OID 24583)
-- Name: set_fecha_pedido(); Type: FUNCTION; Schema: public; Owner: admin
--

CREATE FUNCTION public.set_fecha_pedido() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
    NEW.fecha := CURRENT_DATE;
    RETURN NEW;
END;
$$;


ALTER FUNCTION public.set_fecha_pedido() OWNER TO admin;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- TOC entry 217 (class 1259 OID 16389)
-- Name: administrador; Type: TABLE; Schema: public; Owner: admin
--

CREATE TABLE public.administrador (
    idadministrador integer NOT NULL,
    nombre character varying(100) NOT NULL,
    correo character varying(100) NOT NULL,
    contrasena character varying(200) NOT NULL
);


ALTER TABLE public.administrador OWNER TO admin;

--
-- TOC entry 218 (class 1259 OID 16396)
-- Name: cliente; Type: TABLE; Schema: public; Owner: admin
--

CREATE TABLE public.cliente (
    idcliente integer NOT NULL,
    nombre character varying(100) NOT NULL,
    correo character varying(100) NOT NULL,
    telefono character varying(20),
    direccion character varying(200)
);


ALTER TABLE public.cliente OWNER TO admin;

--
-- TOC entry 222 (class 1259 OID 16427)
-- Name: detallepedido; Type: TABLE; Schema: public; Owner: admin
--

CREATE TABLE public.detallepedido (
    iddetalle integer NOT NULL,
    idpedido integer NOT NULL,
    idproducto integer NOT NULL,
    cantidad integer NOT NULL,
    precio numeric(10,2) NOT NULL
);


ALTER TABLE public.detallepedido OWNER TO admin;

--
-- TOC entry 224 (class 1259 OID 16457)
-- Name: detalleventa; Type: TABLE; Schema: public; Owner: admin
--

CREATE TABLE public.detalleventa (
    iddetalleventa integer NOT NULL,
    idventa integer NOT NULL,
    idproducto integer NOT NULL,
    cantidad integer NOT NULL,
    precio numeric(10,2) NOT NULL
);


ALTER TABLE public.detalleventa OWNER TO admin;

--
-- TOC entry 229 (class 1259 OID 16518)
-- Name: factura; Type: TABLE; Schema: public; Owner: admin
--

CREATE TABLE public.factura (
    idfactura integer NOT NULL,
    idventa integer NOT NULL,
    fecha date NOT NULL,
    iddetalleventa integer NOT NULL,
    total numeric(10,2) NOT NULL
);


ALTER TABLE public.factura OWNER TO admin;

--
-- TOC entry 221 (class 1259 OID 16417)
-- Name: pedido; Type: TABLE; Schema: public; Owner: admin
--

CREATE TABLE public.pedido (
    idpedido integer NOT NULL,
    idcliente integer NOT NULL,
    fecha date NOT NULL,
    estado character varying(50)
);


ALTER TABLE public.pedido OWNER TO admin;

--
-- TOC entry 220 (class 1259 OID 16410)
-- Name: producto; Type: TABLE; Schema: public; Owner: admin
--

CREATE TABLE public.producto (
    idproducto integer NOT NULL,
    nombre character varying(100) NOT NULL,
    descripcion text,
    precio numeric(10,2) NOT NULL,
    stock integer NOT NULL
);


ALTER TABLE public.producto OWNER TO admin;

--
-- TOC entry 225 (class 1259 OID 16487)
-- Name: rol; Type: TABLE; Schema: public; Owner: admin
--

CREATE TABLE public.rol (
    idrol integer NOT NULL,
    nombrerol character varying(50) NOT NULL
);


ALTER TABLE public.rol OWNER TO admin;

--
-- TOC entry 228 (class 1259 OID 16508)
-- Name: sesion; Type: TABLE; Schema: public; Owner: admin
--

CREATE TABLE public.sesion (
    idsesion integer NOT NULL,
    idusuario integer NOT NULL,
    fechainicio timestamp without time zone,
    fechafin timestamp without time zone
);


ALTER TABLE public.sesion OWNER TO admin;

--
-- TOC entry 227 (class 1259 OID 16495)
-- Name: usuario; Type: TABLE; Schema: public; Owner: admin
--

CREATE TABLE public.usuario (
    idusuario integer NOT NULL,
    nombreusuario character varying(100) NOT NULL,
    correo character varying(100) NOT NULL,
    "contraseña" character varying(200) NOT NULL,
    idrol integer NOT NULL
);


ALTER TABLE public.usuario OWNER TO admin;

--
-- TOC entry 226 (class 1259 OID 16494)
-- Name: usuario_idusuario_seq; Type: SEQUENCE; Schema: public; Owner: admin
--

CREATE SEQUENCE public.usuario_idusuario_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.usuario_idusuario_seq OWNER TO admin;

--
-- TOC entry 3532 (class 0 OID 0)
-- Dependencies: 226
-- Name: usuario_idusuario_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: admin
--

ALTER SEQUENCE public.usuario_idusuario_seq OWNED BY public.usuario.idusuario;


--
-- TOC entry 219 (class 1259 OID 16403)
-- Name: vendedor; Type: TABLE; Schema: public; Owner: admin
--

CREATE TABLE public.vendedor (
    idvendedor integer NOT NULL,
    nombre character varying(100) NOT NULL,
    correo character varying(100) NOT NULL,
    telefono character varying(20)
);


ALTER TABLE public.vendedor OWNER TO admin;

--
-- TOC entry 223 (class 1259 OID 16442)
-- Name: venta; Type: TABLE; Schema: public; Owner: admin
--

CREATE TABLE public.venta (
    idventa integer NOT NULL,
    idvendedor integer NOT NULL,
    idcliente integer NOT NULL,
    fecha date NOT NULL,
    total numeric(10,2)
);


ALTER TABLE public.venta OWNER TO admin;

--
-- TOC entry 3321 (class 2604 OID 16498)
-- Name: usuario idusuario; Type: DEFAULT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.usuario ALTER COLUMN idusuario SET DEFAULT nextval('public.usuario_idusuario_seq'::regclass);


--
-- TOC entry 3514 (class 0 OID 16389)
-- Dependencies: 217
-- Data for Name: administrador; Type: TABLE DATA; Schema: public; Owner: admin
--

COPY public.administrador (idadministrador, nombre, correo, contrasena) FROM stdin;
\.


--
-- TOC entry 3515 (class 0 OID 16396)
-- Dependencies: 218
-- Data for Name: cliente; Type: TABLE DATA; Schema: public; Owner: admin
--

COPY public.cliente (idcliente, nombre, correo, telefono, direccion) FROM stdin;
1	Juan Perez	juan.perez@gmail.com	3101234567	Calle 10 #20-30, Bogotá
2	Maria Gomez	maria.gomez@gmail.com	3119876543	Carrera 15 #45-12, Medellín
\.


--
-- TOC entry 3519 (class 0 OID 16427)
-- Dependencies: 222
-- Data for Name: detallepedido; Type: TABLE DATA; Schema: public; Owner: admin
--

COPY public.detallepedido (iddetalle, idpedido, idproducto, cantidad, precio) FROM stdin;
1	1	1	1	3500000.00
2	1	2	2	700000.00
3	2	3	1	280000.00
4	2	4	1	950000.00
\.


--
-- TOC entry 3521 (class 0 OID 16457)
-- Dependencies: 224
-- Data for Name: detalleventa; Type: TABLE DATA; Schema: public; Owner: admin
--

COPY public.detalleventa (iddetalleventa, idventa, idproducto, cantidad, precio) FROM stdin;
1	1	1	1	3500000.00
2	1	2	2	700000.00
3	2	3	1	280000.00
4	2	4	1	950000.00
\.


--
-- TOC entry 3526 (class 0 OID 16518)
-- Dependencies: 229
-- Data for Name: factura; Type: TABLE DATA; Schema: public; Owner: admin
--

COPY public.factura (idfactura, idventa, fecha, iddetalleventa, total) FROM stdin;
1	2	2025-08-27	1	4200000.00
2	1	2025-08-28	2	1230000.00
\.


--
-- TOC entry 3518 (class 0 OID 16417)
-- Dependencies: 221
-- Data for Name: pedido; Type: TABLE DATA; Schema: public; Owner: admin
--

COPY public.pedido (idpedido, idcliente, fecha, estado) FROM stdin;
1	2	2025-08-27	Pendiente
2	2	2025-08-28	Entregado
\.


--
-- TOC entry 3517 (class 0 OID 16410)
-- Dependencies: 220
-- Data for Name: producto; Type: TABLE DATA; Schema: public; Owner: admin
--

COPY public.producto (idproducto, nombre, descripcion, precio, stock) FROM stdin;
1	Hamburguesa Clásica	Carne de res 150g, queso cheddar, lechuga, tomate y salsa de la casa	25000.00	30
2	Pizza Margarita	Pizza artesanal con salsa de tomate, mozzarella fresca y albahaca	32000.00	15
3	Ensalada César	Lechuga romana, pollo a la parrilla, crutones y aderezo César	22000.00	20
4	Sopa del Día	Preparación especial del chef con ingredientes frescos	18000.00	12
5	Lomo al Trapo	Corte de res madurado a la brasa con acompañamiento de papa criolla	48000.00	10
6	Jugo Natural de Naranja	Jugo 100% natural sin azúcar añadida	8000.00	50
7	Gaseosa Coca-Cola 350ml	Bebida gaseosa en botella	6000.00	40
8	Cerveza Club Colombia	Cerveza dorada tipo lager 330ml	9000.00	25
9	Limonada de Coco	Refrescante limonada con leche de coco y hielo frappé	12000.00	20
10	Brownie con Helado	Brownie de chocolate artesanal acompañado de helado de vainilla	15000.00	18
11	Cheesecake de Maracuyá	Postre frío de queso crema con salsa de maracuyá	16000.00	15
12	Helado Artesanal	Helado de vainilla, fresa o chocolate	10000.00	25
\.


--
-- TOC entry 3522 (class 0 OID 16487)
-- Dependencies: 225
-- Data for Name: rol; Type: TABLE DATA; Schema: public; Owner: admin
--

COPY public.rol (idrol, nombrerol) FROM stdin;
1	Administrador
2	Cliente
3	Vendedor
\.


--
-- TOC entry 3525 (class 0 OID 16508)
-- Dependencies: 228
-- Data for Name: sesion; Type: TABLE DATA; Schema: public; Owner: admin
--

COPY public.sesion (idsesion, idusuario, fechainicio, fechafin) FROM stdin;
\.


--
-- TOC entry 3524 (class 0 OID 16495)
-- Dependencies: 227
-- Data for Name: usuario; Type: TABLE DATA; Schema: public; Owner: admin
--

COPY public.usuario (idusuario, nombreusuario, correo, "contraseña", idrol) FROM stdin;
2	admin1	admin@empresa.com	admin123	1
3	juanperez	juan.perez@gmail.com	clave123	2
4	maria.gomez	maria.gomez@gmail.com	clave456	2
5	carlosv	carlos.vendedor@empresa.com	ventas123	3
6	lauraq	laura.vendedor@empresa.com	ventas456	3
\.


--
-- TOC entry 3516 (class 0 OID 16403)
-- Dependencies: 219
-- Data for Name: vendedor; Type: TABLE DATA; Schema: public; Owner: admin
--

COPY public.vendedor (idvendedor, nombre, correo, telefono) FROM stdin;
1	Carlos Vargas	carlos.vendedor@empresa.com	3205551234
2	Laura Quintero	laura.vendedor@empresa.com	3218885678
\.


--
-- TOC entry 3520 (class 0 OID 16442)
-- Dependencies: 223
-- Data for Name: venta; Type: TABLE DATA; Schema: public; Owner: admin
--

COPY public.venta (idventa, idvendedor, idcliente, fecha, total) FROM stdin;
1	1	1	2025-08-27	4200000.00
2	2	2	2025-08-28	1230000.00
\.


--
-- TOC entry 3533 (class 0 OID 0)
-- Dependencies: 226
-- Name: usuario_idusuario_seq; Type: SEQUENCE SET; Schema: public; Owner: admin
--

SELECT pg_catalog.setval('public.usuario_idusuario_seq', 6, true);


--
-- TOC entry 3323 (class 2606 OID 16395)
-- Name: administrador administrador_correo_key; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.administrador
    ADD CONSTRAINT administrador_correo_key UNIQUE (correo);


--
-- TOC entry 3325 (class 2606 OID 16393)
-- Name: administrador administrador_pkey; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.administrador
    ADD CONSTRAINT administrador_pkey PRIMARY KEY (idadministrador);


--
-- TOC entry 3327 (class 2606 OID 16402)
-- Name: cliente cliente_correo_key; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.cliente
    ADD CONSTRAINT cliente_correo_key UNIQUE (correo);


--
-- TOC entry 3329 (class 2606 OID 16400)
-- Name: cliente cliente_pkey; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.cliente
    ADD CONSTRAINT cliente_pkey PRIMARY KEY (idcliente);


--
-- TOC entry 3339 (class 2606 OID 16431)
-- Name: detallepedido detallepedido_pkey; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.detallepedido
    ADD CONSTRAINT detallepedido_pkey PRIMARY KEY (iddetalle);


--
-- TOC entry 3343 (class 2606 OID 16461)
-- Name: detalleventa detalleventa_pkey; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.detalleventa
    ADD CONSTRAINT detalleventa_pkey PRIMARY KEY (iddetalleventa);


--
-- TOC entry 3355 (class 2606 OID 16522)
-- Name: factura factura_pkey; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.factura
    ADD CONSTRAINT factura_pkey PRIMARY KEY (idfactura);


--
-- TOC entry 3337 (class 2606 OID 16421)
-- Name: pedido pedido_pkey; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.pedido
    ADD CONSTRAINT pedido_pkey PRIMARY KEY (idpedido);


--
-- TOC entry 3335 (class 2606 OID 16416)
-- Name: producto producto_pkey; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.producto
    ADD CONSTRAINT producto_pkey PRIMARY KEY (idproducto);


--
-- TOC entry 3345 (class 2606 OID 16493)
-- Name: rol rol_nombrerol_key; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.rol
    ADD CONSTRAINT rol_nombrerol_key UNIQUE (nombrerol);


--
-- TOC entry 3347 (class 2606 OID 16491)
-- Name: rol rol_pkey; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.rol
    ADD CONSTRAINT rol_pkey PRIMARY KEY (idrol);


--
-- TOC entry 3353 (class 2606 OID 16512)
-- Name: sesion sesion_pkey; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.sesion
    ADD CONSTRAINT sesion_pkey PRIMARY KEY (idsesion);


--
-- TOC entry 3349 (class 2606 OID 16502)
-- Name: usuario usuario_correo_key; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.usuario
    ADD CONSTRAINT usuario_correo_key UNIQUE (correo);


--
-- TOC entry 3351 (class 2606 OID 16500)
-- Name: usuario usuario_pkey; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.usuario
    ADD CONSTRAINT usuario_pkey PRIMARY KEY (idusuario);


--
-- TOC entry 3331 (class 2606 OID 16409)
-- Name: vendedor vendedor_correo_key; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.vendedor
    ADD CONSTRAINT vendedor_correo_key UNIQUE (correo);


--
-- TOC entry 3333 (class 2606 OID 16407)
-- Name: vendedor vendedor_pkey; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.vendedor
    ADD CONSTRAINT vendedor_pkey PRIMARY KEY (idvendedor);


--
-- TOC entry 3341 (class 2606 OID 16446)
-- Name: venta venta_pkey; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.venta
    ADD CONSTRAINT venta_pkey PRIMARY KEY (idventa);


--
-- TOC entry 3368 (class 2620 OID 24582)
-- Name: detalleventa trg_descontar_stock; Type: TRIGGER; Schema: public; Owner: admin
--

CREATE TRIGGER trg_descontar_stock AFTER INSERT ON public.detalleventa FOR EACH ROW EXECUTE FUNCTION public.descontar_stock();


--
-- TOC entry 3367 (class 2620 OID 24584)
-- Name: pedido trg_set_fecha_pedido; Type: TRIGGER; Schema: public; Owner: admin
--

CREATE TRIGGER trg_set_fecha_pedido BEFORE INSERT ON public.pedido FOR EACH ROW EXECUTE FUNCTION public.set_fecha_pedido();


--
-- TOC entry 3357 (class 2606 OID 16432)
-- Name: detallepedido detallepedido_idpedido_fkey; Type: FK CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.detallepedido
    ADD CONSTRAINT detallepedido_idpedido_fkey FOREIGN KEY (idpedido) REFERENCES public.pedido(idpedido);


--
-- TOC entry 3358 (class 2606 OID 16437)
-- Name: detallepedido detallepedido_idproducto_fkey; Type: FK CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.detallepedido
    ADD CONSTRAINT detallepedido_idproducto_fkey FOREIGN KEY (idproducto) REFERENCES public.producto(idproducto);


--
-- TOC entry 3361 (class 2606 OID 16467)
-- Name: detalleventa detalleventa_idproducto_fkey; Type: FK CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.detalleventa
    ADD CONSTRAINT detalleventa_idproducto_fkey FOREIGN KEY (idproducto) REFERENCES public.producto(idproducto);


--
-- TOC entry 3362 (class 2606 OID 16462)
-- Name: detalleventa detalleventa_idventa_fkey; Type: FK CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.detalleventa
    ADD CONSTRAINT detalleventa_idventa_fkey FOREIGN KEY (idventa) REFERENCES public.venta(idventa);


--
-- TOC entry 3365 (class 2606 OID 16528)
-- Name: factura factura_iddetalleventa_fkey; Type: FK CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.factura
    ADD CONSTRAINT factura_iddetalleventa_fkey FOREIGN KEY (iddetalleventa) REFERENCES public.detalleventa(iddetalleventa);


--
-- TOC entry 3366 (class 2606 OID 16523)
-- Name: factura factura_idventa_fkey; Type: FK CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.factura
    ADD CONSTRAINT factura_idventa_fkey FOREIGN KEY (idventa) REFERENCES public.venta(idventa);


--
-- TOC entry 3356 (class 2606 OID 16422)
-- Name: pedido pedido_idcliente_fkey; Type: FK CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.pedido
    ADD CONSTRAINT pedido_idcliente_fkey FOREIGN KEY (idcliente) REFERENCES public.cliente(idcliente);


--
-- TOC entry 3364 (class 2606 OID 16513)
-- Name: sesion sesion_idusuario_fkey; Type: FK CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.sesion
    ADD CONSTRAINT sesion_idusuario_fkey FOREIGN KEY (idusuario) REFERENCES public.usuario(idusuario);


--
-- TOC entry 3363 (class 2606 OID 16503)
-- Name: usuario usuario_idrol_fkey; Type: FK CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.usuario
    ADD CONSTRAINT usuario_idrol_fkey FOREIGN KEY (idrol) REFERENCES public.rol(idrol);


--
-- TOC entry 3359 (class 2606 OID 16452)
-- Name: venta venta_idcliente_fkey; Type: FK CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.venta
    ADD CONSTRAINT venta_idcliente_fkey FOREIGN KEY (idcliente) REFERENCES public.cliente(idcliente);


--
-- TOC entry 3360 (class 2606 OID 16447)
-- Name: venta venta_idvendedor_fkey; Type: FK CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.venta
    ADD CONSTRAINT venta_idvendedor_fkey FOREIGN KEY (idvendedor) REFERENCES public.vendedor(idvendedor);


-- Completed on 2025-09-09 00:13:17

--
-- PostgreSQL database dump complete
--

