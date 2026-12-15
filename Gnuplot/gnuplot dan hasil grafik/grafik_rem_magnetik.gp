
# ============================================
# PROYEK FISTER - REM MAGNETIK
# ============================================

set datafile separator comma
set terminal pngcairo size 1200,800 enhanced font "Arial,12"

set grid
set border linewidth 1.5
set key outside right

# --------------------------------------------
# GRAFIK 1: KECEPATAN SUDUT TERHADAP WAKTU
# --------------------------------------------

set output "../hasil_grafik/grafik_kecepatan_sudut.png"

set title "Kecepatan Sudut Piringan terhadap Waktu"
set xlabel "Waktu (s)"
set ylabel "Kecepatan Sudut (rad/s)"

plot \
"../data/simulasi_omega.csv" every ::1 using 1:($2==2?$5:1/0) with lines lw 2 title "2 mm", \
"../data/simulasi_omega.csv" every ::1 using 1:($2==4?$5:1/0) with lines lw 2 title "4 mm", \
"../data/simulasi_omega.csv" every ::1 using 1:($2==6?$5:1/0) with lines lw 2 title "6 mm", \
"../data/simulasi_omega.csv" every ::1 using 1:($2==8?$5:1/0) with lines lw 2 title "8 mm", \
"../data/simulasi_omega.csv" every ::1 using 1:($2==10?$5:1/0) with lines lw 2 title "10 mm"

unset output

# --------------------------------------------
# GRAFIK 2: RPM TERHADAP WAKTU
# --------------------------------------------

set output "../hasil_grafik/grafik_rpm.png"

set title "Kecepatan Putaran Piringan terhadap Waktu"
set xlabel "Waktu (s)"
set ylabel "RPM"

plot \
"../data/simulasi_omega.csv" every ::1 using 1:($2==2?$6:1/0) with lines lw 2 title "2 mm", \
"../data/simulasi_omega.csv" every ::1 using 1:($2==4?$6:1/0) with lines lw 2 title "4 mm", \
"../data/simulasi_omega.csv" every ::1 using 1:($2==6?$6:1/0) with lines lw 2 title "6 mm", \
"../data/simulasi_omega.csv" every ::1 using 1:($2==8?$6:1/0) with lines lw 2 title "8 mm", \
"../data/simulasi_omega.csv" every ::1 using 1:($2==10?$6:1/0) with lines lw 2 title "10 mm"

unset output

# --------------------------------------------
# GRAFIK 3: PERLAMBATAN TERHADAP WAKTU
# --------------------------------------------

set output "../hasil_grafik/grafik_perlambatan.png"

set title "Perlambatan Sudut Piringan terhadap Waktu"
set xlabel "Waktu (s)"
set ylabel "Besar Perlambatan (rad/s^2)"

plot \
"../data/simulasi_omega.csv" every ::1 using 1:($2==2?$8:1/0) with lines lw 2 title "2 mm", \
"../data/simulasi_omega.csv" every ::1 using 1:($2==4?$8:1/0) with lines lw 2 title "4 mm", \
"../data/simulasi_omega.csv" every ::1 using 1:($2==6?$8:1/0) with lines lw 2 title "6 mm", \
"../data/simulasi_omega.csv" every ::1 using 1:($2==8?$8:1/0) with lines lw 2 title "8 mm", \
"../data/simulasi_omega.csv" every ::1 using 1:($2==10?$8:1/0) with lines lw 2 title "10 mm"

unset output

# --------------------------------------------
# GRAFIK 4: JARAK MAGNET TERHADAP PERLAMBATAN
# --------------------------------------------

set output "../hasil_grafik/grafik_jarak_vs_perlambatan.png"

set title "Pengaruh Jarak Magnet terhadap Perlambatan Awal"
set xlabel "Jarak Magnet (mm)"
set ylabel "Perlambatan Awal (rad/s^2)"

set key off

plot "../data/parameter_jarak.csv" every ::1 using 1:9 with linespoints lw 2 pt 7

unset output

print "Proses pembuatan grafik selesai."
print "Periksa folder hasil_grafik."
