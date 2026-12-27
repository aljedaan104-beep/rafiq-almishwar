-- رفيق المشوار: جداول Supabase (مشروع gjxdervzhoyekezwequb) — تصدير 2026-12-27

create sequence if not exists public.rafiq_feedback_id_seq;
create sequence if not exists public.rafiq_usage_id_seq;

create table if not exists public.rafiq_feedback (
  id bigint not null default nextval('rafiq_feedback_id_seq'::regclass),
  txt text not null,
  kind text not null default 'idea'::text,
  contact text,
  dev text,
  v text,
  created_at timestamp with time zone not null default now()
);
alter table public.rafiq_feedback enable row level security;
create table if not exists public.rafiq_usage (
  id bigint not null default nextval('rafiq_usage_id_seq'::regclass),
  day date not null,
  dev text not null,
  c jsonb not null,
  v text,
  created_at timestamp with time zone not null default now()
);
alter table public.rafiq_usage enable row level security;
alter table public.rafiq_feedback add CHECK ((char_length(contact) <= 80));
alter table public.rafiq_feedback add CHECK ((char_length(dev) <= 40));
alter table public.rafiq_feedback add CHECK ((kind = ANY (ARRAY['idea'::text, 'bug'::text, 'other'::text])));
alter table public.rafiq_feedback add PRIMARY KEY (id);
alter table public.rafiq_feedback add CHECK (((char_length(txt) >= 3) AND (char_length(txt) <= 2000)));
alter table public.rafiq_feedback add CHECK ((char_length(v) <= 20));
alter table public.rafiq_usage add CHECK (((jsonb_typeof(c) = 'object'::text) AND (pg_column_size(c) < 4000)));
alter table public.rafiq_usage add CHECK (((char_length(dev) >= 6) AND (char_length(dev) <= 40)));
alter table public.rafiq_usage add PRIMARY KEY (id);
alter table public.rafiq_usage add CHECK ((char_length(v) <= 20));
create policy "rafiq_feedback_insert" on public.rafiq_feedback for INSERT to anon with check (true);
create policy "rafiq_usage_insert" on public.rafiq_usage for INSERT to anon with check (((day >= (CURRENT_DATE - 2)) AND (day <= (CURRENT_DATE + 1))));
insert into public.rafiq_usage (id,day,dev,c,v,created_at) values (2,'2026-12-22','c8ruuguh8pe7','{"watch_open": 1}','web-1','2026-12-22T16:36:26.382434+00:00');
insert into public.rafiq_usage (id,day,dev,c,v,created_at) values (3,'2026-12-22','xea32axkscxe','{"watch_open": 1}','web-1','2026-12-22T16:38:38.858719+00:00');
insert into public.rafiq_usage (id,day,dev,c,v,created_at) values (5,'2026-12-22','xea32axkscxe','{"v_grp": 1, "v_home": 1, "v_sugg": 1, "watch_mini": 1, "watch_open": 3, "watch_size": 5, "watch_restore": 1}','web-1','2026-12-22T16:53:14.596672+00:00');
insert into public.rafiq_usage (id,day,dev,c,v,created_at) values (6,'2026-12-22','xea32axkscxe','{"ai": 1, "v_measure": 1}','web-1','2026-12-22T17:11:14.300306+00:00');
insert into public.rafiq_usage (id,day,dev,c,v,created_at) values (7,'2026-12-22','zfk8pkpw96c9','{"watch_open": 1, "watch_size": 2}','web-1','2026-12-22T17:13:07.373789+00:00');
insert into public.rafiq_usage (id,day,dev,c,v,created_at) values (8,'2026-12-22','w6r9r3j5p8s2','{"ai": 1, "voice": 4, "v_measure": 1}','web-1','2026-12-22T17:15:07.143662+00:00');
insert into public.rafiq_usage (id,day,dev,c,v,created_at) values (9,'2026-12-22','7gqgjkpt7h3a','{"watch_open": 1, "watch_size": 7}','web-1','2026-12-22T18:16:45.473365+00:00');
insert into public.rafiq_usage (id,day,dev,c,v,created_at) values (10,'2026-12-22','im6d3xsv24yj','{"v_wait": 1, "watch_mini": 1, "watch_open": 1, "watch_restore": 1}','web-1','2026-12-22T18:44:11.052935+00:00');
insert into public.rafiq_usage (id,day,dev,c,v,created_at) values (11,'2026-12-22','7gqgjkpt7h3a','{"ai": 1, "v_w0": 1, "v_w3": 1, "v_bsl": 2, "v_plc": 1, "voice": 1, "v_home": 1, "v_trip": 1, "bs_target_pt": 1, "places_near_all": 1}','web-1','2026-12-22T18:54:44.618132+00:00');
insert into public.rafiq_usage (id,day,dev,c,v,created_at) values (12,'2026-12-22','cq7dry9p6ngn','{"v_grp": 1, "v_plc": 1, "v_home": 1, "menu_open": 2}','web-1','2026-12-22T19:54:21.899362+00:00');
insert into public.rafiq_usage (id,day,dev,c,v,created_at) values (13,'2026-12-22','cq7dry9p6ngn','{"ai": 5, "v_w0": 1, "v_w3": 1, "v_bsl": 1, "voice": 3, "walkie": 3, "camp_save": 1, "menu_open": 2, "watch_mini": 1, "watch_open": 2, "watch_size": 3, "camp_check_ok": 2}','web-1','2026-12-22T20:07:43.693137+00:00');
insert into public.rafiq_usage (id,day,dev,c,v,created_at) values (14,'2026-12-22','cq7dry9p6ngn','{"v_w3": 1, "v_wx": 3, "v_bsl": 4, "v_plc": 3, "v_rul": 1, "v_set": 1, "tab_wx": 2, "v_barr": 4, "v_home": 12, "v_trip": 2, "tab_bsl": 2, "tab_plc": 3, "tab_barr": 4, "tab_home": 2, "menu_open": 3, "v_measure": 1, "camp_check_ok": 1, "bs_target_camp": 1}','web-1','2026-12-22T20:28:09.954109+00:00');
insert into public.rafiq_usage (id,day,dev,c,v,created_at) values (15,'2026-12-22','e97jyxf729ey','{"v_trip": 1}','web-1','2026-12-22T20:32:29.317036+00:00');
insert into public.rafiq_usage (id,day,dev,c,v,created_at) values (16,'2026-12-22','cq7dry9p6ngn','{"ai": 1, "v_wx": 2, "v_bsl": 1, "v_plc": 1, "voice": 1, "tab_wx": 2, "v_barr": 2, "v_home": 4, "barr_fq": 1, "barr_fy": 1, "tab_bsl": 1, "tab_plc": 1, "wx_days": 1, "wx_rain": 1, "wx_wind": 1, "tab_barr": 2, "tab_home": 1, "menu_open": 1, "barr_tools": 1}','web-1','2026-12-22T20:39:07.280945+00:00');
insert into public.rafiq_usage (id,day,dev,c,v,created_at) values (17,'2026-12-22','77se9em4ad76','{"v_trip": 1}','web-1','2026-12-22T21:47:26.508547+00:00');
insert into public.rafiq_usage (id,day,dev,c,v,created_at) values (18,'2026-12-23','aqiz2vp6kwt7','{"menu_open": 1}','web-1','2026-12-23T04:54:02.705391+00:00');
insert into public.rafiq_usage (id,day,dev,c,v,created_at) values (19,'2026-12-23','rj7nqdk3ggtc','{"watch_open": 1, "watch_size": 7}','web-1','2026-12-23T09:37:32.890454+00:00');
insert into public.rafiq_usage (id,day,dev,c,v,created_at) values (20,'2026-12-23','rj7nqdk3ggtc','{"watch_resize": 1}','web-1','2026-12-23T09:49:03.882219+00:00');
insert into public.rafiq_usage (id,day,dev,c,v,created_at) values (21,'2026-12-23','rj7nqdk3ggtc','{"v_pray": 1, "pr_pill": 1}','web-1','2026-12-23T10:08:02.900198+00:00');
insert into public.rafiq_usage (id,day,dev,c,v,created_at) values (22,'2026-12-23','rj7nqdk3ggtc','{"pr_ics": 1, "v_pray": 1, "pr_pill": 1, "card_move": 2, "watch_open": 1, "watch_resize": 2}','web-1','2026-12-23T10:19:00.711385+00:00');
insert into public.rafiq_usage (id,day,dev,c,v,created_at) values (23,'2026-12-22','qdatqfxkrh5u','{"v_pray": 1, "pr_pill": 1}','web-1','2026-12-23T10:37:50.793227+00:00');
insert into public.rafiq_usage (id,day,dev,c,v,created_at) values (24,'2026-12-23','ayywcvbehuwb','{"v_grp": 1, "menu_open": 1}','web-1','2026-12-23T10:41:26.255218+00:00');
insert into public.rafiq_usage (id,day,dev,c,v,created_at) values (25,'2026-12-23','ayywcvbehuwb','{"ai": 3, "voice": 2, "act_speaker_on": 1}','web-1','2026-12-23T12:00:05.904718+00:00');
insert into public.rafiq_usage (id,day,dev,c,v,created_at) values (26,'2026-12-23','ayywcvbehuwb','{"ai": 2, "drive": 1, "voice": 2, "watch_resize": 1, "act_drive_start": 1}','web-1','2026-12-23T12:11:06.128025+00:00');
insert into public.rafiq_usage (id,day,dev,c,v,created_at) values (27,'2026-12-23','6mzhg9jnn3ih','{"drive": 1}','web-1','2026-12-23T12:53:02.509074+00:00');
insert into public.rafiq_usage (id,day,dev,c,v,created_at) values (28,'2026-12-23','kj5rcckggx9r','{"drive": 1}','web-1','2026-12-23T13:14:28.002159+00:00');
insert into public.rafiq_usage (id,day,dev,c,v,created_at) values (29,'2026-12-23','cecurgrbc5cf','{"v_trip": 1, "v_wait": 1}','web-1','2026-12-23T15:37:58.277134+00:00');
insert into public.rafiq_usage (id,day,dev,c,v,created_at) values (30,'2026-12-23','hixa432wpwgh','{"v_wait": 1, "watch_mini": 1, "watch_resize": 1, "watch_restore": 1}','web-1','2026-12-23T15:47:46.128251+00:00');
insert into public.rafiq_usage (id,day,dev,c,v,created_at) values (31,'2026-12-23','q8bvg88s7eg6','{"v_wait": 1}','web-1','2026-12-23T15:48:21.101736+00:00');
insert into public.rafiq_usage (id,day,dev,c,v,created_at) values (32,'2026-12-22','e97jyxf729ey','{"v_home": 1, "v_trip": 1}','web-1','2026-12-23T15:50:49.456416+00:00');
insert into public.rafiq_usage (id,day,dev,c,v,created_at) values (33,'2026-12-23','diqqktmcjk6v','{"watch_resize": 1}','web-1','2026-12-23T16:01:45.749533+00:00');
insert into public.rafiq_usage (id,day,dev,c,v,created_at) values (34,'2026-12-23','hixa432wpwgh','{"v_wx": 7, "v_bsl": 6, "v_plc": 10, "voice": 4, "tab_wx": 7, "v_barr": 2, "v_home": 8, "v_trip": 4, "tab_bsl": 6, "tab_plc": 10, "wx_days": 1, "wx_rain": 1, "wx_wind": 2, "tab_barr": 2, "tab_home": 7}','web-1','2026-12-23T16:01:59.201602+00:00');
insert into public.rafiq_usage (id,day,dev,c,v,created_at) values (35,'2026-12-23','kj5rcckggx9r','{"drive": 3}','web-1','2026-12-23T16:06:01.865574+00:00');
insert into public.rafiq_usage (id,day,dev,c,v,created_at) values (36,'2026-12-23','zqy6974rt556','{"v_wx": 2, "v_bsl": 4, "v_plc": 3, "tab_wx": 2, "v_barr": 1, "v_home": 2, "v_wait": 1, "barr_fq": 2, "barr_fy": 1, "tab_bsl": 3, "tab_plc": 3, "wx_days": 1, "wx_rain": 1, "wx_wind": 1, "tab_barr": 1, "tab_home": 1, "barr_tools": 1, "bs_target_pt": 1, "places_near_all": 1, "places_near_fuel": 2, "places_near_water": 2}','web-1','2026-12-23T16:12:27.829539+00:00');
insert into public.rafiq_usage (id,day,dev,c,v,created_at) values (37,'2026-12-23','ef2q2scc83i2','{"ai": 1}','web-1','2026-12-23T16:21:32.569972+00:00');
insert into public.rafiq_usage (id,day,dev,c,v,created_at) values (38,'2026-12-23','e97jyxf729ey','{"ai": 1, "v_bsl": 1, "v_trip": 1, "v_wait": 1, "tab_bsl": 1}','web-1','2026-12-23T16:25:41.104885+00:00');
insert into public.rafiq_usage (id,day,dev,c,v,created_at) values (39,'2026-12-23','zqy6974rt556','{"v_wx": 1, "v_bsl": 1, "tab_wx": 1, "v_barr": 1, "v_home": 1, "tab_bsl": 1, "tab_barr": 1, "tab_home": 1}','web-1','2026-12-23T16:26:10.190084+00:00');
insert into public.rafiq_usage (id,day,dev,c,v,created_at) values (40,'2026-12-23','ef2q2scc83i2','{"v_bsl": 1, "v_plc": 1, "v_set": 1, "v_home": 2, "tab_bsl": 1, "tab_plc": 1, "tab_home": 1, "camp_save": 1, "menu_open": 2, "quake_load": 1, "watch_mini": 1, "watch_resize": 2, "camp_check_ok": 1, "places_near_all": 1}','web-1','2026-12-23T16:43:24.113949+00:00');
insert into public.rafiq_usage (id,day,dev,c,v,created_at) values (41,'2026-12-23','q8bvg88s7eg6','{"v_trip": 1}','web-1','2026-12-23T17:15:28.089283+00:00');
insert into public.rafiq_usage (id,day,dev,c,v,created_at) values (42,'2026-12-23','vsq9x964vazt','{"ai": 2, "v_grp": 1, "v_set": 1, "voice": 2, "v_home": 2, "menu_open": 2}','web-1','2026-12-23T17:20:10.909838+00:00');
insert into public.rafiq_usage (id,day,dev,c,v,created_at) values (43,'2026-12-23','hixa432wpwgh','{"v_wx": 1, "v_bsl": 1, "v_plc": 3, "tab_wx": 1, "v_barr": 1, "v_home": 4, "wx_now": 1, "tab_bsl": 1, "tab_plc": 3, "wx_days": 1, "tab_barr": 1, "watch_open": 2, "places_near_all": 1}','web-1','2026-12-23T17:34:49.879036+00:00');
insert into public.rafiq_usage (id,day,dev,c,v,created_at) values (44,'2026-12-23','vsq9x964vazt','{"ai": 1, "v_set": 2, "v_home": 2, "menu_open": 3}','web-1','2026-12-23T17:34:59.138134+00:00');
insert into public.rafiq_usage (id,day,dev,c,v,created_at) values (45,'2026-12-23','vsq9x964vazt','{"ai": 5, "wake": 1, "voice": 1}','web-1','2026-12-23T17:53:30.397932+00:00');
insert into public.rafiq_usage (id,day,dev,c,v,created_at) values (46,'2026-12-23','ef2q2scc83i2','{"ai": 4, "drive": 1, "v_plc": 2, "v_home": 1, "tab_plc": 1, "v_measure": 1, "quake_load": 1, "places_near_all": 1, "places_near_mosque": 2}','web-1','2026-12-23T18:22:49.014497+00:00');
insert into public.rafiq_usage (id,day,dev,c,v,created_at) values (47,'2026-12-23','y6n6366gpy8n','{"ai": 1}','web-1','2026-12-23T18:40:19.926471+00:00');
insert into public.rafiq_usage (id,day,dev,c,v,created_at) values (48,'2026-12-23','y6n6366gpy8n','{"v_w0": 1, "v_w3": 1, "v_grp": 3, "v_trip": 4, "menu_open": 1, "trip_to_grp": 3, "watch_resize": 1}','web-1','2026-12-23T18:51:30.714868+00:00');
insert into public.rafiq_usage (id,day,dev,c,v,created_at) values (49,'2026-12-23','y6n6366gpy8n','{"ai": 2, "v_home": 2, "v_pray": 1, "v_trip": 1, "pr_pill": 1, "watch_mini": 1, "watch_open": 1, "watch_resize": 1}','web-1','2026-12-23T19:27:59.321145+00:00');
insert into public.rafiq_usage (id,day,dev,c,v,created_at) values (50,'2026-12-23','vsq9x964vazt','{"v_w0": 3, "v_w3": 4, "v_grp": 5, "v_set": 1, "v_back": 1, "v_home": 9, "v_trip": 9, "card_move": 4, "menu_open": 11, "v_measure": 1, "trip_to_grp": 4, "watch_resize": 2}','web-1','2026-12-23T19:45:09.603003+00:00');
insert into public.rafiq_usage (id,day,dev,c,v,created_at) values (51,'2026-12-23','y6n6366gpy8n','{"v_bsl": 1, "v_plc": 1, "v_home": 1, "tab_plc": 1, "bs_target_pt": 1, "places_near_all": 1}','web-1','2026-12-23T19:58:27.371192+00:00');
insert into public.rafiq_usage (id,day,dev,c,v,created_at) values (52,'2026-12-23','vsq9x964vazt','{"v_w3": 2, "v_bsl": 1, "v_grp": 3, "v_set": 2, "backup": 1, "v_home": 4, "v_trip": 2, "menu_open": 3, "trip_to_grp": 2, "bs_target_pt": 1, "watch_resize": 1}','web-1','2026-12-24T15:00:02.839981+00:00');
insert into public.rafiq_usage (id,day,dev,c,v,created_at) values (53,'2026-12-24','vsq9x964vazt','{"v_w3": 1, "v_wx": 1, "v_bsl": 1, "v_grp": 1, "v_plc": 1, "tab_wx": 1, "v_barr": 1, "v_home": 6, "v_trip": 2, "barr_fq": 1, "barr_fy": 1, "tab_bsl": 1, "tab_plc": 1, "tab_barr": 1, "menu_open": 4, "v_measure": 1, "watch_resize": 5, "places_near_all": 1}','web-1','2026-12-24T15:12:56.70699+00:00');
insert into public.rafiq_usage (id,day,dev,c,v,created_at) values (54,'2026-12-24','vsq9x964vazt','{"v_w3": 1, "v_grp": 1, "v_set": 1, "v_home": 4, "v_trip": 1, "menu_open": 5, "v_measure": 1}','web-1','2026-12-24T15:23:42.299913+00:00');
insert into public.rafiq_usage (id,day,dev,c,v,created_at) values (55,'2026-12-24','vsq9x964vazt','{"ai": 1, "v_w0": 1, "wake": 1, "v_grp": 1, "v_home": 1, "menu_open": 2}','web-1','2026-12-24T16:32:47.493772+00:00');
insert into public.rafiq_usage (id,day,dev,c,v,created_at) values (56,'2026-12-24','4fh9tr3pv5z3','{"v_w0": 1, "v_w3": 1, "v_grp": 2, "v_set": 1, "v_home": 1, "v_invq": 1, "v_trip": 1, "grp_add": 1, "menu_open": 2, "watch_mini": 1, "trip_to_grp": 1, "watch_resize": 2, "grp_trip_batch": 1}','web-1','2026-12-24T16:33:46.093732+00:00');
insert into public.rafiq_usage (id,day,dev,c,v,created_at) values (57,'2026-12-24','4fh9tr3pv5z3','{"v_wx": 1, "tab_wx": 1, "v_back": 3, "v_barr": 1, "v_home": 5, "v_trip": 4, "walkie": 1, "tab_barr": 1, "tab_home": 2, "menu_open": 3}','web-1','2026-12-24T16:45:28.478773+00:00');
insert into public.rafiq_usage (id,day,dev,c,v,created_at) values (58,'2026-12-23','cecurgrbc5cf','{"ai": 1, "voice": 3, "v_trip": 1}','web-1','2026-12-24T16:50:40.863342+00:00');
insert into public.rafiq_usage (id,day,dev,c,v,created_at) values (59,'2026-12-24','4fh9tr3pv5z3','{"v_w3": 1, "v_grp": 1, "v_back": 2, "v_home": 4, "v_invq": 1, "v_trip": 1, "grp_add": 1, "menu_open": 4, "grp_trip_batch": 1}','web-1','2026-12-24T17:25:09.741452+00:00');
insert into public.rafiq_usage (id,day,dev,c,v,created_at) values (60,'2026-12-24','vsq9x964vazt','{"v_w0": 1, "v_grp": 1, "v_home": 2, "menu_open": 2, "watch_mini": 2, "watch_resize": 6, "watch_restore": 1}','web-1','2026-12-24T17:36:41.381939+00:00');
insert into public.rafiq_usage (id,day,dev,c,v,created_at) values (61,'2026-12-24','cecurgrbc5cf','{"tour": 1, "v_wx": 2, "v_plc": 1, "tab_wx": 1, "v_home": 2, "v_trip": 1, "v_wait": 1, "tab_plc": 1, "menu_open": 1, "places_near_all": 1, "places_near_food": 2}','web-1','2026-12-24T20:13:41.507546+00:00');
insert into public.rafiq_usage (id,day,dev,c,v,created_at) values (62,'2026-12-24','4fh9tr3pv5z3','{"v_home": 1, "v_trip": 1}','web-1','2026-12-25T04:55:41.941948+00:00');
insert into public.rafiq_usage (id,day,dev,c,v,created_at) values (63,'2026-12-25','4fh9tr3pv5z3','{"v_back": 1, "v_home": 2, "v_trip": 1, "menu_open": 1}','web-1','2026-12-25T05:36:23.879363+00:00');
insert into public.rafiq_usage (id,day,dev,c,v,created_at) values (64,'2026-12-25','5dkq4fis7zqk','{"ai": 1, "drive": 1, "voice": 1}','web-1','2026-12-25T05:49:21.832454+00:00');
insert into public.rafiq_usage (id,day,dev,c,v,created_at) values (65,'2026-12-25','puvw6uc7wyqt','{"ai": 2, "v_w0": 1, "drive": 1, "v_plc": 1, "voice": 2, "v_home": 5, "tab_plc": 1, "menu_open": 4, "v_measure": 3, "places_near_all": 1}','web-1','2026-12-25T06:02:05.842005+00:00');
insert into public.rafiq_usage (id,day,dev,c,v,created_at) values (66,'2026-12-25','b6c37rufkkfa','{"ai": 1}','web-1','2026-12-25T09:44:11.322273+00:00');
insert into public.rafiq_usage (id,day,dev,c,v,created_at) values (67,'2026-12-25','vwsxxrbkq7dm','{"ai": 1}','web-1','2026-12-25T09:46:19.949829+00:00');
insert into public.rafiq_usage (id,day,dev,c,v,created_at) values (68,'2026-12-25','5iuj7nqbpmrb','{"v_w3": 1, "v_grp": 1, "v_set": 1, "v_home": 2, "menu_open": 3}','web-1','2026-12-25T14:38:35.284565+00:00');
insert into public.rafiq_usage (id,day,dev,c,v,created_at) values (69,'2026-12-25','5iuj7nqbpmrb','{"v_grp": 2, "v_set": 1, "v_home": 1, "v_trip": 2, "menu_open": 1, "trip_to_grp": 1}','web-1','2026-12-25T14:50:38.408916+00:00');
insert into public.rafiq_usage (id,day,dev,c,v,created_at) values (70,'2026-12-23','zqy6974rt556','{"v_wx": 2, "v_bsl": 2, "v_plc": 2, "tab_wx": 2, "v_barr": 2, "v_home": 3, "tab_bsl": 2, "tab_plc": 2, "tab_barr": 2, "tab_home": 2, "watch_open": 1}','web-1','2026-12-25T15:20:32.242317+00:00');
insert into public.rafiq_usage (id,day,dev,c,v,created_at) values (71,'2026-12-25','5iuj7nqbpmrb','{"v_home": 1, "watch_resize": 1}','web-1','2026-12-25T15:21:59.782766+00:00');
insert into public.rafiq_usage (id,day,dev,c,v,created_at) values (72,'2026-12-25','vwsxxrbkq7dm','{"ai": 1, "wake": 1, "backtrack": 1, "watch_resize": 1, "act_back_track": 1}','web-1','2026-12-25T16:00:53.580651+00:00');
insert into public.rafiq_usage (id,day,dev,c,v,created_at) values (73,'2026-12-24','wzhpfgky4drf','{"v_trip": 1, "v_wait": 1}','web-1','2026-12-25T17:09:46.796686+00:00');
select setval('public.rafiq_usage_id_seq',coalesce((select max(id) from public.rafiq_usage),1));
