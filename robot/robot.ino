#include <WiFi.h>
#include <ESPAsyncWebServer.h>

const int IN1 = 12;
const int IN2 = 14;
const int ENA = 13;
const int IN3 = 27;
const int IN4 = 26;
const int ENB = 25;

const int klaxonPin = 32; 
const int phareAvantPin = 33;
const int phareArrierePin = 15; 

const char* ssid = "ESP32_ROBOT";
const char* password = "";

IPAddress local_IP(192, 168, 1, 1);
IPAddress gateway(192, 168, 1, 1);
IPAddress subnet(255, 255, 255, 0);

const int limite_hote=1;

const int freq = 500; 
const int ledChannelA = 0;  
const int ledChannelB = 1;    
const int resolution = 8; 

int vitesseTranslation=0;
int vitesseRotation=0;
int vitesseRouesGauches=0;
int vitesseRouesDroites=0;

void rouler(int vitesseTranslation, int vitesseRotation) {
  
  if (vitesseTranslation + vitesseRotation > 255) vitesseTranslation = 255 - vitesseRotation;
  if (vitesseTranslation + vitesseRotation < -255) vitesseTranslation = -255 - vitesseRotation;
  if (vitesseTranslation - vitesseRotation > 255) vitesseTranslation = 255 + vitesseRotation;
  if (vitesseTranslation - vitesseRotation < -255) vitesseTranslation = -255 + vitesseRotation;
  
  int vitesseRouesGauches = vitesseTranslation - vitesseRotation;
  int vitesseRouesDroites = vitesseTranslation + vitesseRotation;
  Serial.print("Roues Gauches : ");
  Serial.println(vitesseRouesGauches);
  Serial.print("Roues Droites : ");
  Serial.println(vitesseRouesDroites);
  int vitesseAbsolueRouesGauches = abs(vitesseRouesGauches);
  int vitesseAbsolueRouesDroites = abs(vitesseRouesDroites);
  Serial.print("abs Roues Gauches : ");
  Serial.println(vitesseAbsolueRouesGauches);
  Serial.print("abs Roues Droites : ");
  Serial.println(vitesseAbsolueRouesDroites);
  
  if (vitesseRouesGauches >= 0) {
    digitalWrite(IN3, LOW);
    digitalWrite(IN4, HIGH);
  } else {
    digitalWrite(IN3, HIGH);
    digitalWrite(IN4, LOW);
  }
  ledcWrite(ledChannelB, vitesseAbsolueRouesGauches);
  
  if (vitesseRouesDroites >= 0) {
    digitalWrite(IN1, LOW);
    digitalWrite(IN2, HIGH);
  } else {
    digitalWrite(IN1, HIGH);
    digitalWrite(IN2, LOW);
  }
  ledcWrite(ledChannelA, vitesseAbsolueRouesDroites);
}

AsyncWebServer server(80);

void setup() {
  Serial.begin(115200);
  WiFi.softAP(ssid, password, 1, false, limite_hote);
  WiFi.setSleep(false);
  
  if (!WiFi.softAPConfig(local_IP, gateway, subnet)) {
    Serial.println("Erreur lors de la configuration du réseau");
  } else {
    Serial.println("Configuration du réseau réussie");
  }

  Serial.print("nomWifi : ");
  Serial.println(ssid);
  Serial.print("addresseIP : ");
  Serial.println(WiFi.softAPIP());

  pinMode(IN1, OUTPUT);
  pinMode(IN2, OUTPUT);
  pinMode(ENA, OUTPUT);
  pinMode(IN3, OUTPUT);
  pinMode(IN4, OUTPUT);
  pinMode(ENB, OUTPUT);

  pinMode(klaxonPin, OUTPUT);
  pinMode(phareAvantPin, OUTPUT);
  pinMode(phareArrierePin, OUTPUT);

  digitalWrite(IN1, LOW);
  digitalWrite(IN2, LOW);
  digitalWrite(IN3, LOW);
  digitalWrite(IN4, LOW);

  ledcSetup(ledChannelA, freq, resolution);
  ledcAttachPin(ENA, ledChannelA);

  ledcSetup(ledChannelB, freq, resolution);
  ledcAttachPin(ENB, ledChannelB);
  
  server.on("/rouler", HTTP_GET, [](AsyncWebServerRequest *request) {
    if (request->hasParam("valJoystickTranslation")&&request->hasParam("valJoystickRotation")){ 
      vitesseTranslation = map(-request->getParam("valJoystickTranslation")->value().toInt(), -100, 100, -255, 255);
      vitesseRotation = map(-request->getParam("valJoystickRotation")->value().toInt(), -100, 100, -255, 255);
      
    Serial.print("Commande de rouler reçue avec Translation : ");
    Serial.println(vitesseTranslation);
    Serial.println(request->getParam("valJoystickTranslation")->value());
    Serial.print(", Rotation : ");
    Serial.println(vitesseRotation);
    Serial.println(request->getParam("valJoystickRotation")->value());
    request->send(204);
    rouler(vitesseTranslation, vitesseRotation);
    }
  });

server.on("/klaxon", HTTP_GET, [](AsyncWebServerRequest *request) {
    tone(klaxonPin, 500);
    request->send(204);
    delay(500);
    noTone(klaxonPin);
    Serial.println("Klaxon");
});

  server.on("/phare_avant", HTTP_GET, [](AsyncWebServerRequest *request) {
    digitalWrite(phareAvantPin, !digitalRead(phareAvantPin));
    request->send(204);
    Serial.println("Phare avant");
  });

  server.on("/phare_arriere", HTTP_GET, [](AsyncWebServerRequest *request) {
    digitalWrite(phareArrierePin, !digitalRead(phareArrierePin));
    request->send(204);
    Serial.println("Phare arriere");
  });

  server.begin();
  Serial.println("Serveur web actif!");
}

void loop() {
  
}
