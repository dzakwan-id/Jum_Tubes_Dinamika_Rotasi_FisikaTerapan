
%% VALIDASI SIMULASI REM MAGNETIK
% Perbandingan hasil Python dan MATLAB ode45

clc;
clear;
close all;

%% 1. PARAMETER MODEL

I = 2e-4;
omega0 = 30;

b_bearing = 1e-5;
b0 = 8e-5;
lambda = 3;

jarak = [2 4 6 8 10];

%% 2. BACA DATA PYTHON

data = readtable('simulasi_omega.csv');

% Pastikan nama kolom sesuai dengan CSV
waktu_kolom = 'waktu_s';
jarak_kolom = 'jarak_mm';
omega_kolom = 'omega_rad_s';

% Periksa nama kolom
disp('Nama kolom CSV:');
disp(data.Properties.VariableNames);

% Pastikan kolom yang diperlukan tersedia
namaKolom = data.Properties.VariableNames;

assert(ismember(waktu_kolom, namaKolom), ...
    'Kolom waktu tidak ditemukan.');

assert(ismember(jarak_kolom, namaKolom), ...
    'Kolom jarak tidak ditemukan.');

assert(ismember(omega_kolom, namaKolom), ...
    'Kolom omega tidak ditemukan.');

%% 3. SIAPKAN TABEL HASIL

hasil = table('Size',[0 4], ...
    'VariableTypes', ...
    {'double','double','double','double'}, ...
    'VariableNames', ...
    {'Jarak_mm','RMSE','Galat_Maksimum','Omega_Akhir_MATLAB'});

%% 4. SIAPKAN GRAFIK

figure;
hold on;
grid on;

warna = lines(length(jarak));

%% 5. PROSES SETIAP VARIASI JARAK

for i = 1:length(jarak)

    d = jarak(i);

    % Ambil data Python sesuai jarak
    idx = data.(jarak_kolom) == d;

    waktu = data.(waktu_kolom)(idx);
    omega_python = data.(omega_kolom)(idx);

    % Urutkan data berdasarkan waktu
    [waktu, urutan] = sort(waktu);
    omega_python = omega_python(urutan);

    % Pastikan data tidak kosong
    assert(~isempty(waktu), ...
        'Data untuk jarak %g mm tidak ditemukan.', d);

    % Hitung koefisien redaman
    b_magnet = b0 * exp(-d/lambda);
    b_total = b_bearing + b_magnet;

    % Persamaan diferensial
    fungsi = @(t,w) -(b_total/I)*w;

    % Selesaikan menggunakan ode45
    [t_matlab, omega_matlab] = ode45( ...
        fungsi, waktu, omega0);

    % Hitung selisih kedua hasil
    selisih = omega_python - omega_matlab;

    % Hitung RMSE
    RMSE = sqrt(mean(selisih.^2));

    % Hitung galat absolut maksimum
    galat_maks = max(abs(selisih));

    % Simpan ringkasan hasil
    baris = table(d, RMSE, galat_maks, ...
        omega_matlab(end), ...
        'VariableNames', hasil.Properties.VariableNames);

    hasil = [hasil; baris];

    % Grafik Python
    plot(waktu, omega_python, '-', ...
        'Color', warna(i,:), ...
        'LineWidth', 1.5, ...
        'DisplayName', sprintf('Python %g mm',d));

    % Grafik MATLAB
    plot(t_matlab, omega_matlab, '--', ...
        'Color', warna(i,:), ...
        'LineWidth', 1.5, ...
        'DisplayName', sprintf('MATLAB %g mm',d));

end

%% 6. TAMPILKAN TABEL

disp('HASIL VALIDASI PYTHON DAN MATLAB');
disp(hasil);

%% 7. SIMPAN TABEL HASIL

writetable(hasil, 'hasil_validasi_matlab.csv');

%% 8. ATUR GRAFIK

title('Perbandingan Kecepatan Sudut Python dan MATLAB');
xlabel('Waktu (s)');
ylabel('Kecepatan Sudut (rad/s)');

legend('Location','eastoutside');

hold off;

%% 9. SIMPAN GRAFIK

exportgraphics(gcf, ...
    'grafik_validasi_matlab.png', ...
    'Resolution',300);

disp('Validasi selesai.');
disp('File hasil dan grafik berhasil disimpan.');


