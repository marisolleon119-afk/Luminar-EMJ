-- =====================================================================
-- LUMINAR · Borrar datos de prueba antes de una entrega o demostración
-- Supabase > SQL Editor > New query > pegar > Run
-- Borra los jugadores de prueba con sus sesiones y partidas.
-- =====================================================================

-- 1) Ver primero qué se va a borrar (revisa la lista antes del paso 2)
select j.alias,
       (select count(*) from public.partidas p where p.id_jugador = j.id_jugador) as partidas,
       (select count(*) from public.sesiones s where s.id_jugador = j.id_jugador) as sesiones
from public.jugadores j
where lower(j.alias) like 'test%'        -- alias que crean las pruebas automáticas (testNNNN)
   or lower(j.alias) like 'prueba%'      -- PruebaPin, PruebaNube, etc.
order by j.alias;

-- 2) Borrar (descomenta las líneas y vuelve a ejecutar).
--    Orden: sesiones y partidas primero, jugadores al final.
-- delete from public.sesiones where id_jugador in (select id_jugador from public.jugadores
--   where lower(alias) like 'test%' or lower(alias) like 'prueba%');
-- delete from public.partidas where id_jugador in (select id_jugador from public.jugadores
--   where lower(alias) like 'test%' or lower(alias) like 'prueba%');
-- delete from public.jugadores where lower(alias) like 'test%' or lower(alias) like 'prueba%';

-- 3) Comprobar que quedó limpio (las tres columnas deben dar 0)
-- select
--   (select count(*) from public.jugadores where lower(alias) like 'test%' or lower(alias) like 'prueba%') as jugadores_prueba,
--   (select count(*) from public.partidas p join public.jugadores j using (id_jugador)
--      where lower(j.alias) like 'test%' or lower(j.alias) like 'prueba%') as partidas_prueba,
--   (select count(*) from public.sesiones s join public.jugadores j using (id_jugador)
--      where lower(j.alias) like 'test%' or lower(j.alias) like 'prueba%') as sesiones_prueba;
