
#define CLK_PIN 2
#define DT_PIN 3

// Jumlah hitungan encoder per putaran.
// Nilai 40 adalah asumsi awal dan perlu dikalibrasi.
const float COUNTS_PER_REV = 40.0;

// Interval pembacaan data (milidetik)
const unsigned long SAMPLE_MS = 200;

// Variabel encoder
volatile long encoderCount = 0;

long previousCount = 0;
unsigned long lastSample = 0;

// Membaca perubahan sinyal encoder
void readEncoder() {
  if (digitalRead(DT_PIN) == HIGH) {
    encoderCount++;
  } else {
    encoderCount--;
  }
}

void setup() {
  Serial.begin(115200);

  pinMode(CLK_PIN, INPUT_PULLUP);
  pinMode(DT_PIN, INPUT_PULLUP);

  attachInterrupt(
    digitalPinToInterrupt(CLK_PIN),
    readEncoder,
    FALLING
  );

  lastSample = millis();

  // Header data Serial Monitor
  Serial.println("time_ms,count,rpm,omega_rad_s");
}

void loop() {
  unsigned long now = millis();

  if (now - lastSample >= SAMPLE_MS) {

    // Mengambil data encoder dengan aman
    noInterrupts();
    long countNow = encoderCount;
    interrupts();

    unsigned long elapsed = now - lastSample;

    // Perubahan hitungan encoder
    long delta = countNow - previousCount;

    // Menghitung kecepatan putaran (RPM)
    float rpm =
      ((float)delta / COUNTS_PER_REV) *
      (60000.0 / elapsed);

    // Mengubah RPM menjadi kecepatan sudut (rad/s)
    float omega =
      rpm * (2.0 * PI / 60.0);

    // Mengirim data ke Serial Monitor
    Serial.print(now);
    Serial.print(",");

    Serial.print(countNow);
    Serial.print(",");

    Serial.print(rpm, 3);
    Serial.print(",");

    Serial.println(omega, 4);

    // Memperbarui data sebelumnya
    previousCount = countNow;
    lastSample = now;
  }
}
