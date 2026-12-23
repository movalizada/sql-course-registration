# Tələbələrin kurslara qeydiyyatı

Verilənlər bazası fənni üzrə fərdi SQL layihəsi (Payız 2026).

- **Ad, soyad:** TODO
- **Tələbə ID:** TODO
- **DBMS:** PostgreSQL (TODO: versiyanı yazın; MySQL 8 seçsəniz, buranı və aşağıdakı əmrləri dəyişin)

## Fayllar

| Fayl | Məzmun |
|---|---|
| `normalization.pdf` | Hissə 1: anomaliyalar, 1NF, 2NF, 3NF (hələ əlavə edilməyib) |
| `er_diagram.png` | Hissə 2: ER diaqramı (hələ əlavə edilməyib) |
| `schema.sql` | Hissə 3: cədvəllərin yaradılması |
| `data.sql` | Hissə 4: nümunə məlumatlar |
| `queries.sql` | Hissə 5: Q1–Q12 sorğuları |

## Necə işlətmək

Faylları boş bazada bu ardıcıllıqla işlədin: `schema.sql` → `data.sql` → `queries.sql`.

```bash
createdb -U postgres course_registration
psql -U postgres -d course_registration -v ON_ERROR_STOP=1 -f schema.sql
psql -U postgres -d course_registration -v ON_ERROR_STOP=1 -f data.sql
psql -U postgres -d course_registration -v ON_ERROR_STOP=1 -f queries.sql
```

pgAdmin-də: bazanı yaradın, **Query Tool** açın və faylları eyni ardıcıllıqla işlədin.

`queries.sql` məlumatı dəyişir (Q11 UPDATE, Q12 DELETE). Yenidən işlətməzdən əvvəl `schema.sql` və `data.sql` fayllarını təkrar işlədin.

