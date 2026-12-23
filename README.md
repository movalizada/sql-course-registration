# Tələbələrin kurslara qeydiyyatı

Verilənlər bazası fənni üzrə SQL layihəsi, Payız 2026.

Layihə universitetin bir böyük qeydiyyat cədvəlini 3NF-ə gətirilmiş relyasiyalı verilənlər bazası ilə əvəz edir.

## Müəlliflər

| Ad, soyad | Tələbə ID |
|---|---|
| Mahammad Valizada | M2026200709 |
| Rahim Shikhgayibov | M2026200691 |

## Verilənlər bazası sistemi

PostgreSQL 19.0

## Fayllar

| Fayl | Məzmun |
|---|---|
| `normalization.pdf` | Anomaliyalar, 1NF, 2NF və 3NF addımları |
| `er_diagram.png` | ER diaqramı |
| `schema.sql` | Cədvəllərin yaradılması |
| `data.sql` | Nümunə məlumatlar |
| `queries.sql` | Q1–Q12 sorğuları |

## Cədvəllər

| Cədvəl | Məzmun | Birincili açar |
|---|---|---|
| `departments` | Fakültələr və binaları | `dept_id` |
| `instructors` | Müəllimlər | `instructor_id` |
| `courses` | Kurslar | `course_code` |
| `students` | Tələbələr | `student_id` |
| `student_phones` | Tələbələrin telefonları | `student_id, phone` |
| `enrollments` | Qeydiyyatlar və qiymətlər | `student_id, course_code, semester` |

## Necə işlətmək

Faylları boş bazada bu ardıcıllıqla işlədin:

**`schema.sql` → `data.sql` → `queries.sql`**

### pgAdmin ilə

1. `course_registration` adlı yeni baza yaradın.
2. Bazanın üzərində sağ klik → **Query Tool**.
3. `schema.sql`, sonra `data.sql` faylını açıb işlədin (F5).
4. `queries.sql` faylını açın və hər sorğunu ayrıca seçib işlədin (F5).

### Terminal ilə

```bash
createdb -U postgres -E UTF8 -T template0 course_registration
psql -U postgres -d course_registration -f schema.sql
psql -U postgres -d course_registration -f data.sql
psql -U postgres -d course_registration -f queries.sql
```

Windows-da Azərbaycan hərfləri düzgün oxunsun deyə əvvəlcə `set PGCLIENTENCODING=UTF8` əmrini işlədin (Command Prompt).

## Qeyd

Q11 (`UPDATE`) və Q12 (`DELETE`) məlumatı dəyişir. Sorğuları yenidən işlətmək üçün əvvəlcə `schema.sql` və `data.sql` fayllarını təkrar işlədin.
