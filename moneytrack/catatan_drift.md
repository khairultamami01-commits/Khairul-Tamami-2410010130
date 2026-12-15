# Catatan Drift — Telaah `app_database.g.dart` (Tugas 3)

## 1. Apa perbedaan `AppProfile` (data class) dengan `AppProfilesCompanion`?

| | `AppProfile` | `AppProfilesCompanion` |
|---|---|---|
| Fungsi | Merepresentasikan **satu baris yang dibaca** dari tabel | Membawa data untuk **insert / update** |
| Dipakai oleh | hasil `select(...).get()` / `.watch()` | `into(...).insert(...)`, `update(...).write(...)` |
| Field | Bertipe langsung (`String id`, `String? pinHash`, `DateTime createdAt`) — lengkap, mengikuti skema | Setiap field dibungkus `Value<T>` — boleh "tidak diisi" (partial) |
| Sifat | Immutable, punya `copyWith`, `==`, `hashCode`, `toJson` | Juga immutable, tetapi tiap kolom punya status *present* / *absent* |

Intinya: `AppProfile` = "data yang sudah ada di database", `AppProfilesCompanion` = "instruksi
apa yang ingin ditulis ke database". Satu baris hasil query selalu lengkap, sedangkan saat
menulis kita sering hanya ingin mengisi atau mengubah sebagian kolom.

## 2. Kapan kita pakai `Value()` dalam Companion?

- Pada constructor `AppProfilesCompanion.insert(...)`, kolom **wajib** (non-null, tanpa default:
  `id`, `displayName`, `createdAt`) diisi langsung tanpa `Value`. Kolom **opsional** (nullable
  atau punya default, seperti `pinHash`, `pinSalt`) dibungkus `Value(...)` bila ingin diisi,
  misalnya `icon: Value(cat.icon)` atau `isSystem: const Value(true)`.
- Pada constructor biasa `AppProfilesCompanion(...)` (dipakai untuk `update`), semua kolom
  bertipe `Value`.
- `Value.absent()` (default) berarti *jangan sentuh kolom ini*: saat insert dipakai nilai default
  / NULL, saat update kolom dibiarkan seperti semula.
- `Value(null)` pada kolom nullable berarti *set eksplisit ke NULL* — berbeda dari `absent`.

Contoh update sebagian: `update(appProfiles).write(AppProfilesCompanion(pinHash: Value('abc')))`
hanya mengubah `pin_hash`, kolom lain tidak berubah.

## 3. Mengapa `.g.dart` tidak boleh diedit manual?

- File itu **hasil generate** `build_runner` dari definisi tabel dan `@DriftDatabase` di file sumber.
  Setiap `dart run build_runner build` file ditulis ulang, sehingga edit manual **hilang**
  (apalagi dengan `--delete-conflicting-outputs`).
- Isinya harus selalu sinkron dengan skema. Kalau diedit tangan, kode bisa tidak cocok dengan
  tabel sebenarnya dan menimbulkan bug yang sulit dilacak.
- Perubahan yang benar dilakukan di **sumber**: file `tables/*.dart` atau `app_database.dart`,
  lalu generate ulang.
- Biasanya file `.g.dart` juga tidak ikut di-commit atau dikecualikan dari analisis
  (lihat `analysis_options.yaml`).
