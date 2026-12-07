-- B12 S15–S16: vârsta la cana gradată (b12-s15-m2, b12-s16-m2).
-- O notă de lucru ajunsese în text. Schimbăm doar textul vechi exact;
-- dacă nu e cel așteptat, ne oprim.
do $$
declare n int;
begin
  update public.materiale
     set varsta = 'de la 1 an, cu adultul alături (articol de bucătărie)',
         detaliu_pret = 'Preț văzut: 8,99 lei. Stoc: „În stoc”. Vârsta: de la 1 an, cu adultul alături (articol de bucătărie).'
   where id in ('b12-s15-m2', 'b12-s16-m2')
     and varsta = 'pagina nu dă o vârstă (articol de bucătărie)'
     and detaliu_pret = 'Preț văzut: 8,99 lei. Stoc: „În stoc”. Vârsta: pagina nu dă o vârstă (articol de bucătărie).';
  get diagnostics n = row_count;
  if n = 0 and (select count(*) from public.materiale
                 where id in ('b12-s15-m2', 'b12-s16-m2')
                   and varsta = 'de la 1 an, cu adultul alături (articol de bucătărie)') = 2 then
    return; -- deja aplicată
  end if;
  if n <> 2 then
    raise exception 'B12 S15–S16 vârsta cană: așteptam 2 rânduri cu textul vechi, am găsit %', n;
  end if;
end $$;
