# Build & Deployment Anleitung

## Automatische Übersetzung Feature

Dieses Plugin wurde erweitert, um **automatische Übersetzung** zu unterstützen. Nachrichten werden nun automatisch für Benutzer übersetzt, die das Feature aktiviert haben - ohne manuelle Aktion für jede Nachricht.

## Voraussetzungen

- **Go** 1.15 oder höher
- **Node.js** 14.x oder höher
- **npm** 6.x oder höher
- **Make**
- **Git**

## Build-Schritte

### 1. Repository klonen (falls noch nicht geschehen)

```bash
git clone https://github.com/Torben4/mattermost-plugin-autotranslate.git
cd mattermost-plugin-autotranslate
```

### 2. Zur Feature-Branch wechseln

```bash
git fetch origin
git checkout claude/refactor-plugin-messages-01LNknGRNQW6NjEokd1nM2EA
```

### 3. Plugin bauen

```bash
make dist
```

Dieser Befehl führt folgende Schritte aus:
1. **Apply**: Propagiert Manifest-Informationen
2. **Server**: Kompiliert Go-Binaries für:
   - Linux (amd64)
   - macOS (amd64)
   - Windows (amd64)
3. **Webapp**: Bündelt das React-Frontend
4. **Bundle**: Packt alles in ein `.tar.gz` Archiv

### 4. Ausgabe prüfen

Das fertige Plugin findest du hier:
```
dist/autotranslate-0.4.0.tar.gz
```

## Deployment auf Mattermost Server

### Option 1: Web-UI (empfohlen)

1. Öffne deine Mattermost-Instanz
2. Gehe zu **System Console** → **Plugins** → **Plugin Management**
3. Klicke auf **"Choose File"**
4. Wähle `dist/autotranslate-0.4.0.tar.gz`
5. Klicke **"Upload"**
6. Aktiviere das Plugin in der Plugin-Liste

### Option 2: Command Line

```bash
# Plugin hochladen und installieren
./bin/mattermost plugin add /pfad/zu/autotranslate-0.4.0.tar.gz

# Plugin aktivieren
./bin/mattermost plugin enable autotranslate

# Mattermost neu starten (optional, aber empfohlen)
sudo systemctl restart mattermost
```

## Konfiguration

### AWS Credentials einrichten

Nach der Installation muss das Plugin konfiguriert werden:

1. Gehe zu **System Console** → **Plugins** → **Autotranslate**
2. Trage folgende Informationen ein:
   - **AWS Access Key ID**: Dein AWS Access Key
   - **AWS Secret Access Key**: Dein AWS Secret Key
   - **AWS Region**: z.B. `us-east-1`, `eu-central-1`, etc.
3. Klicke **"Save"**

### AWS Translate Service

Du benötigst einen AWS Account mit aktiviertem AWS Translate Service:

1. Erstelle einen AWS IAM User
2. Weise die Policy `TranslateReadOnly` zu:
   ```json
   {
     "Version": "2012-10-17",
     "Statement": [
       {
         "Effect": "Allow",
         "Action": [
           "translate:TranslateText"
         ],
         "Resource": "*"
       }
     ]
   }
   ```
3. Erstelle Access Keys für den User

## Nutzung für End-User

### Auto-Translation aktivieren

```bash
# Feature aktivieren
/autotranslate on

# Zielsprache festlegen (z.B. Deutsch)
/autotranslate target de

# Quellsprache festlegen (optional, Standard: auto)
/autotranslate source auto

# Status prüfen
/autotranslate info

# Feature deaktivieren
/autotranslate off
```

### Unterstützte Sprachen

Das Plugin unterstützt über 50 Sprachen, darunter:

- `de` - Deutsch
- `en` - Englisch
- `es` - Spanisch
- `fr` - Französisch
- `it` - Italienisch
- `ja` - Japanisch
- `ko` - Koreanisch
- `pt` - Portugiesisch
- `ru` - Russisch
- `zh` - Chinesisch
- ... und viele mehr

Vollständige Liste mit `/autotranslate info`

### Wie es funktioniert

1. User aktiviert Auto-Translation mit `/autotranslate on`
2. User setzt Zielsprache mit `/autotranslate target de`
3. **Automatisch**: Alle eingehenden Nachrichten werden übersetzt
4. Übersetzungen erscheinen als **Ephemeral-Posts** (nur für den User sichtbar)
5. Übersetzungen werden direkt unter der Originalnachricht angezeigt

### Features

✅ **Automatische Übersetzung**: Keine manuelle Aktion mehr nötig
✅ **Ephemeral Posts**: Übersetzungen sind nur für den Empfänger sichtbar
✅ **Intelligentes Filtering**:
  - Eigene Nachrichten werden nicht übersetzt
  - System- und Bot-Nachrichten werden ignoriert
  - Leere Nachrichten werden übersprungen
✅ **Parallelisiert**: Übersetzungen laufen asynchron (keine Verzögerung)
✅ **Per-User Konfiguration**: Jeder User kann eigene Sprachen wählen

## Troubleshooting

### Plugin lädt nicht

```bash
# Logs prüfen
tail -f /opt/mattermost/logs/mattermost.log | grep autotranslate

# Plugin-Status prüfen
./bin/mattermost plugin list
```

### AWS Credentials ungültig

- Prüfe ob Access Key und Secret korrekt sind
- Prüfe ob der IAM User die `translate:TranslateText` Berechtigung hat
- Prüfe ob die Region korrekt ist

### Übersetzungen erscheinen nicht

- Prüfe mit `/autotranslate info` ob Feature aktiviert ist
- Prüfe ob Zielsprache gesetzt ist
- Prüfe Mattermost Server-Logs auf Fehler
- Stelle sicher, dass AWS Translate in deiner Region verfügbar ist

## Entwicklung

### Änderungen testen

```bash
# Build und Deploy auf lokalen Entwicklungsserver
make deploy

# Logs beobachten
make watch
```

### Code-Qualität

```bash
# Style-Check
make check-style

# Tests ausführen
make test

# Coverage-Report
make coverage
```

## Technische Details

### Implementierte Änderungen

**server/plugin.go**:
- `MessageHasBeenPosted()`: Hook für eingehende Nachrichten
- `translateAndNotifyUser()`: Übersetzt und sendet Ephemeral-Post

**server/api.go**:
- `translateText()`: Wiederverwendbare AWS Translate Integration

### Architektur

```
Neue Nachricht
    ↓
MessageHasBeenPosted Hook
    ↓
Für jeden Channel-Member:
  ↓
  Auto-Translate aktiviert? → Nein → Skip
  ↓ Ja
  translateText() via AWS Translate
  ↓
  SendEphemeralPost() → User sieht Übersetzung
```

## Support

Bei Problemen:
1. Prüfe Mattermost Server-Logs
2. Prüfe AWS CloudWatch Logs
3. Erstelle ein Issue im GitHub Repository

## License

Siehe LICENSE-Datei im Repository.
