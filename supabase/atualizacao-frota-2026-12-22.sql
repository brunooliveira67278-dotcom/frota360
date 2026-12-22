-- Frota 360 — atualização da distribuição e situação da oficina
-- Confirmado pelo usuário: RNT6H89 na planilha é RTN6H89.
-- Execute no Supabase SQL Editor do projeto Frota 360.
begin;

-- Atualiza a liderança e o grupo das placas da relação oficial.
with roster(plate, leader_name, vehicle_group) as (
  values
('RUC6F45','Rafael','Rafael'),
('RUV2C22','Rafael','Rafael'),
('RUA8H38','Rafael','Rafael'),
('SES7A10','Rafael','Rafael'),
('RTK5127','Rafael','Rafael'),
('SHB1F98','Rafael','Rafael'),
('RTK5I01','Rafael','Rafael'),
('RTN6H74','Rafael','Rafael'),
('RTK5I23','Rafael','Rafael'),
('SIX0A99','Rafael','Rafael'),
('TEJ6G74','Rafael','Rafael'),
('RVB0J16','Rafael','Rafael'),
('SHB1G16','Rafael','Rafael'),
('SIB9C23','Rafael','Rafael'),
('RUV2C45','Rafael','Rafael'),
('RUC6F77','Willian','Willian'),
('RTK5I30','Willian','Willian'),
('SIX0A91','Willian','Willian'),
('SHB1F89','Willian','Willian'),
('RTN9G82','Willian','Willian'),
('RUV2C13','Willian','Willian'),
('SES6J95','Willian','Willian'),
('SIU2B60','Willian','Willian'),
('RUE4F55','Willian','Willian'),
('RTK5I05','Willian','Willian'),
('RUE4F62','Willian','Willian'),
('RUE4F58','Willian','Willian'),
('RTK5I33','Marlon Generoso','Marlon Generoso'),
('RUC6G12','Marlon Generoso','Marlon Generoso'),
('SIU3J60','Marlon Generoso','Marlon Generoso'),
('TEG1G47','Marlon Generoso','Marlon Generoso'),
('SHB1G63','Marlon Generoso','Marlon Generoso'),
('TEH1G99','Marlon Generoso','Marlon Generoso'),
('TXI3C52','Marlon Generoso','Marlon Generoso'),
('SIU2B58','Marlon Generoso','Marlon Generoso'),
('SIU2B57','Marlon Generoso','Marlon Generoso'),
('SIB1J34','Marlon Generoso','Marlon Generoso'),
('RTK5I19','Marlon Generoso','Marlon Generoso'),
('RTG4F23','Marlon Generoso','Marlon Generoso'),
('SIC0J36','Marlon Generoso','Marlon Generoso'),
('SIB1J05','Marlon Generoso','Marlon Generoso'),
('TEH5F01','Emerson','Emerson'),
('RUC6F72','Emerson','Emerson'),
('RUV2C15','Emerson','Emerson'),
('RUC6F82','Emerson','Emerson'),
('RUD1I84','Emerson','Emerson'),
('RTK5I15','Emerson','Emerson'),
('RTN9G67','Emerson','Emerson'),
('SIX0B11','Emerson','Emerson'),
('SIX0A94','Emerson','Emerson'),
('RTN9G66','Emerson','Emerson'),
('SIU3F69','Emerson','Emerson'),
('SIU2B39','Emerson','Emerson'),
('SIB1J11','Emerson','Emerson'),
('RUC6F91','Emerson','Emerson'),
('SEO2H79','Emerson','Emerson'),
('RTN6I27','Ricardo','Ricardo'),
('RTL9I29','Ricardo','Ricardo'),
('RUD6C53','Ricardo','Ricardo'),
('SIU3J42','Ricardo','Ricardo'),
('RUD6C46','Ricardo','Ricardo'),
('SIU2B38','Ricardo','Ricardo'),
('RTN6I23','Ricardo','Ricardo'),
('SIU3F99','Ricardo','Ricardo'),
('RVB0I83','Ricardo','Ricardo'),
('RTN6H82','Ricardo','Ricardo'),
('RTK5H89','Ricardo','Ricardo'),
('TEH5E93','Ricardo','Ricardo'),
('SIV5C05','Daniel','Daniel'),
('SIU3J70','Daniel','Daniel'),
('SIU2B33','Daniel','Daniel'),
('SIU3J38','Daniel','Daniel'),
('RUV1J27','Daniel','Daniel'),
('RTN6H89','Daniel','Daniel'),
('RUC6F76','Daniel','Daniel'),
('SHB1G18','Daniel','Daniel'),
('RTN9G89','Daniel','Daniel'),
('RUC6F70','Daniel','Daniel'),
('RUE4F54','Daniel','Daniel'),
('RTL3J55','Daniel','Daniel'),
('SIC0I56','Daniel','Daniel'),
('SIB1G58','Daniel','Daniel'),
('RTL9I35','Daniel','Daniel')
)
update public.vehicles v
set leader_name = r.leader_name,
    vehicle_group = r.vehicle_group
from roster r
where upper(regexp_replace(v.plate, '[^A-Z0-9]', '', 'g')) = r.plate;

-- Veículos da gestão e veículos próprios dos líderes ficam na seção Gestão.
with management(plate, owner) as (
  values
('SII7G55','Supervisor Alamino'),
('SIJ1G04','Supervisor Ivonildo'),
('SEO5G39','Coordenador Arthur'),
('TEH6G73','Rafael'),
('SIC1C19','Willian'),
('SIC0A83','Marlon Generoso'),
('SII7G60','Emerson'),
('TEJ6F81','Ricardo'),
('TEH1G90','Daniel')
)
update public.vehicles v
set leader_name = m.owner,
    vehicle_group = 'Gestão'
from management m
where upper(regexp_replace(v.plate, '[^A-Z0-9]', '', 'g')) = m.plate;

-- Mantém o veículo de Plantão em grupo próprio, fora dos 9 veículos de Gestão.
update public.vehicles
set leader_name = 'Plantão', vehicle_group = 'Plantão'
where upper(regexp_replace(plate, '[^A-Z0-9]', '', 'g')) = 'SIU2B65';

-- A relação oficial atual contém 15 veículos na oficina.
with workshop(plate, workshop_name, description, sent_date, responsible) as (
  values
('RUV2C15','HOT CAR - CORDOVIL','CHUPETA, SÓ LIGA NO TRANCO, PARTE ELÉTRICA.','2026-11-05','Emerson'),
('RTK5I01','HOT CAR - CORDOVIL','FAROL QUEBRADO','2026-11-09','Rafael'),
('RUE4F58','ANDRÉ ROCHA 1900','MOTOR DE ARRANQUE','2026-11-10','Willian'),
('RUC6F70','HOT CAR - CORDOVIL','BARULHO NO MOTOR','2026-11-11','Daniel'),
('SIU2B39','HOTCART','PASTILHA DE FREIO','2026-11-25','Emerson'),
('RTN6H74','HOT CAR - CORDOVIL','VEÍCULO NÃO LIGA / CABEÇOTE MOTOR','2026-11-25','Rafael'),
('RTK5H89','HOT CAR - CORDOVIL','PARABRISA E HIGIENIZAÇÃO','2026-12-01','Ricardo'),
('RTL3J55','HOT CAR - CORDOVIL','PARACHOQUE SOLTO','2026-12-02','Daniel'),
('RTG4F23','HOT CAR - CORDOVIL','AR CONDICIONADO','2026-12-10','Marlon Generoso'),
('RUD6C53','HOT CAR - CORDOVIL','CARRO NÃO LIGA','2026-12-10','Ricardo'),
('SES7A10','HOTCART','CAPOTA E BOMBA DE COMBUSTÍVEL','2026-11-15','Rafael'),
('TEH5F01','ICAR','VEÍCULO SEM ACELERAÇÃO','2026-12-16','Emerson'),
('RUC6F45','ICAR','VEÍCULO NÃO LIGA / CABEÇOTE','2026-12-21','Rafael'),
('RTN9G82','HOTCART','ELÉTRICA GERAL, CINZEIRO, HIGIENIZAÇÃO, AR CONDICIONADO','2026-12-21','Willian'),
('RTK5I05','SILVAS CAR','EMBREAGEM','2026-12-22','Willian')
)
update public.vehicles v
set status = 'Na oficina',
    workshop_name = w.workshop_name,
    maintenance_description = w.description,
    workshop_reason = w.description,
    sent_to_workshop_at = (w.sent_date || ' 12:00:00-03')::timestamptz,
    status_updated_at = now()
from workshop w
where upper(regexp_replace(v.plate, '[^A-Z0-9]', '', 'g')) = w.plate;

commit;

-- As placas SHB1F98 e SIB1G58 saíram da relação atual de oficina; preserva-se o histórico e atualiza-se apenas a situação atual.
update public.vehicles
set status = 'Apto', workshop_return_at = coalesce(workshop_return_at, now()), status_updated_at = now()
where upper(regexp_replace(plate, '[^A-Z0-9]', '', 'g')) in ('SHB1F98','SIB1G58')
  and status = 'Na oficina';

-- Conferência: placas não encontradas no cadastro
with requested(plate) as (
  values
('RUC6F45'),
('RUV2C22'),
('RUA8H38'),
('SES7A10'),
('RTK5127'),
('RTK5I01'),
('RTN6H74'),
('RTK5I23'),
('SIX0A99'),
('TEJ6G74'),
('RVB0J16'),
('SHB1G16'),
('SIB9C23'),
('RUV2C45'),
('RUC6F77'),
('RTK5I30'),
('SIX0A91'),
('SHB1F89'),
('RTN9G82'),
('RUV2C13'),
('SES6J95'),
('SIU2B60'),
('RUE4F55'),
('RTK5I05'),
('RUE4F62'),
('RUE4F58'),
('RTK5I33'),
('RUC6G12'),
('SIU3J60'),
('TEG1G47'),
('SHB1G63'),
('TEH1G99'),
('TXI3C52'),
('SIU2B58'),
('SIU2B57'),
('SIB1J34'),
('RTK5I19'),
('RTG4F23'),
('SIC0J36'),
('SIB1J05'),
('TEH5F01'),
('RUC6F72'),
('RUV2C15'),
('RUC6F82'),
('RUD1I84'),
('RTK5I15'),
('RTN9G67'),
('SIX0B11'),
('SIX0A94'),
('RTN9G66'),
('SIU3F69'),
('SIU2B39'),
('SIB1J11'),
('RUC6F91'),
('SEO2H79'),
('RTN6I27'),
('RTL9I29'),
('RUD6C53'),
('SIU3J42'),
('RUD6C46'),
('SIU2B38'),
('RTN6I23'),
('SIU3F99'),
('RVB0I83'),
('RTN6H82'),
('RTK5H89'),
('TEH5E93'),
('SIV5C05'),
('SIU3J70'),
('SIU2B33'),
('SIU3J38'),
('RUV1J27'),
('RTN6H89'),
('RUC6F76'),
('SHB1G18'),
('RTN9G89'),
('RUC6F70'),
('RUE4F54'),
('RTL3J55'),
('SIC0I56'),
('RTL9I35'),
('SII7G55'),
('SIJ1G04'),
('SEO5G39'),
('SIU2B65'),
('TEH6G73'),
('SIC1C19'),
('SIC0A83'),
('SII7G60'),
('TEJ6F81'),
('TEH1G90')
)
select r.plate as placa_nao_encontrada
from requested r
left join public.vehicles v
  on upper(regexp_replace(v.plate, '[^A-Z0-9]', '', 'g')) = r.plate
where v.id is null
order by r.plate;
