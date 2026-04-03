# Tutorial 7
## Implementasi Movement Lanjutan
### Konsep Dasar
Pada implementasi ini, saya mengubah sistem movement dari berbasis `lerp` menjadi acceleration dan velocity. Sistem ini terinspirasi dari game seperti Counter-Strike, di mana pergerakan memiliki momentum sehingga terasa lebih smooth dan tidak instant.
### Acceleration dan Friction
Saya menggunakan fungsi `accelerate()` untuk menambah kecepatan secara bertahap sesuai arah input, serta `apply_friction()` untuk mengurangi kecepatan saat berada di lantai. Kombinasi ini membuat pergerakan terasa lebih natural dan memungkinkan efek sliding.
### Air Movement dan Bunny Hopping
Saat di udara, player menggunakan `air_acceleration` yang lebih kecil sehingga kontrol tetap ada namun terbatas. Sistem ini memungkinkan air strafing dan bunny hopping, di mana player dapat mempertahankan momentum saat melompat terus-menerus.
### Walk dan Crouch
Saya juga menambahkan fitur:
- Walk (Shift) untuk memperlambat pergerakan
- Crouch (Ctrl) untuk mengurangi tinggi collider dan kecepatan
Crouch diimplementasikan secara smooth menggunakan `lerp` pada `CollisionShape3D`.