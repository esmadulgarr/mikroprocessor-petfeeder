  #include <Servo.h>
#include <Wire.h>
#include <RTClib.h>

RTC_DS3231 rtc;
Servo servoMotor;

int servoPin = 9;  // Servo motorun baðlý olduðu pin
int openHour = 8;   // Servo motorun açýlma saati (24 saat formatýnda)
int closeHour = 20; // Servo motorun kapanma saati (24 saat formatýnda)
boolean servoOpen = false;

void setup() {
  Serial.begin(9600);
  Wire.begin();
  rtc.begin();
 
  if (!rtc.isrunning()) {
    Serial.println("RTC modülü baþlatýlamadý!");
    while (1);
  }

  servoMotor.attach(servoPin);
  servoMotor.write(0);  // Servo motoru baþlangýçta kapalý konumda tut
}

void loop() {
  DateTime now = rtc.now();
  int currentHour = now.hour();

  if (currentHour == openHour && !servoOpen) {
    servoMotor.write(90);  // Servo motoru aç (90 derece)
    servoOpen = true;
    delay(5000);  // 5 saniye bekle
  }
  else if (currentHour == closeHour && servoOpen) {
    servoMotor.write(0);  // Servo motoru kapat
    servoOpen = false;
  }
}