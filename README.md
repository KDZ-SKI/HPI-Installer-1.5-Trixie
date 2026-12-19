# HPI-Installer 1.5 (Debian Trixie / Bookworm + `libgpiod` v2.x)

*(Polska wersja instrukcji znajduje się poniżej / Polish instructions below)*

Modified installer for **HaierPi / NanoHPi 1.5** adapted for modern **DietPi / Debian 13 (Trixie, Python 3.13)** releases and newer Linux kernels where the legacy `/sys/class/gpio` (`sysfs`) interface has been removed.

## Key Changes Compared to the Original Installer
* **Native GPIO via `/dev/gpiochip*` (`libgpiod` 2.x):** Replaced legacy `sysfs` GPIO handling with the official `gpiod` (`>=2.2.0`) Python bindings, ensuring full compatibility with Linux kernels 6.12 / 6.18+.
* **Update-Safe Systemd Drop-In:** Added a `systemd` drop-in (`99-trixie-libgpiod.conf` using `ExecStartPre`) so future upstream application updates (e.g., `alpha5`, `alpha8`, and newer) do not overwrite GPIO compatibility.
* **Debian Trixie (Python 3.13) & Bookworm (Python 3.11) Support:** Resolved Python dependency conflicts (`Flask 2.2.3`, `pymodbus 2.5.3`, `smmap`) and increased `/tmp` size during installation for 512 MB RAM boards.
* **Automatic Board Detection:** Added direct detection for **Raspberry Pi Zero / Zero 2 / 2 / 3 / 4** (alongside **NanoPi NEO**).

## Supported Hardware
* **Raspberry Pi:** Zero W, Zero 2 W, 2B, 3B/3B+, 4B *(both 32-bit and 64-bit ARMv8)*
* **NanoPi:** NanoPi NEO (Allwinner H3)

## Step-by-Step Installation Guide

### 1. Prepare DietPi OS
1. Flash the **DietPi** image onto your microSD card (for RPi Zero 2 W / RPi 3 / RPi 4, use the **ARMv8** image).
2. *(Optional for Wi-Fi)* Before first boot, edit `dietpi.txt` on the boot partition (`AUTO_SETUP_NET_WIFI_ENABLED=1`) and enter your Wi-Fi SSID and password in `dietpi-wifi.txt`.
3. On first SSH login, change the default password, disable the serial/UART console when prompted (**`<Yes>`**), and confirm **`Install`**.

### 2. Auto-Detect Timezone & Sync System Clock
*(Alternatively, you can select your timezone manually via `dietpi-config` -> `Language/Regional Options` -> `Timezone`)*:
```bash
TZ_URL=\$(echo "aHR0cDovL2lwLWFwaS5jb20vbGluZS8/ZmllbGRzPXRpbWV6b25l" | base64 -d)
TZ=(curl -fsSL "TZ_URL" 2>/dev/null || echo "UTC")
[ -f "/usr/share/zoneinfo/\$TZ" ] || TZ="UTC"
ln -sf "/usr/share/zoneinfo/\(TZ" /etc/localtime && echo "\)TZ" > /etc/timezone
systemctl restart systemd-timesyncd 2>/dev/null || true
date
```

### 3. Base Installation of HaierPi 1.5
```bash
URL=\$(echo "aHR0cHM6Ly9yYXcuZ2l0aHVidXNlcmNvbnRlbnQuY29tL0tEWi1TS0kvSFBJLUluc3RhbGxlci0xLjUtVHJpeGllL21haW4vaW5zdGFsbC5zaA==" | base64 -d)
curl -fsSL "\$URL" | sudo bash
```
* In the menu, select **`1` (Full installation)** -> **`2` (Raspberry Pi Zero / Zero 2 / 2 / 3 / 4)** (or `1` for NanoPi NEO).
* Save the generated administrator password and confirm the reboot (**`T`**).

### 4. Update to the Latest Upstream Release (e.g., `alpha8`)
```bash
URL=\$(echo "aHR0cHM6Ly9yYXcuZ2l0aHVidXNlcmNvbnRlbnQuY29tL2thbWlsb3N0YXRlay9IUEktMS41L21haW4vaW5zdGFsbF9hbHBoYTguc2g=" | base64 -d)
curl -fsSL "\$URL" | sudo bash
```
The HaierPi web interface will be available in your browser at:
`http://<RASPBERRY_PI_IP>:4000`

### 5. Offline Hardware Diagnostics (Optional)
```bash
sudo haierpi-diagnostyka
```

---

# [PL] HPI-Installer 1.5 (Debian Trixie / Bookworm + `libgpiod` v2.x)

Zmodyfikowany instalator oprogramowania **HaierPi / NanoHPi 1.5** dostosowany do nowoczesnych wydań systemu **DietPi / Debian 13 (Trixie, Python 3.13)** oraz nowszych jąder Linuksa, w których usunięto stary interfejs `/sys/class/gpio` (`sysfs`).

## Co zostało zmienione względem oryginału?
* **Natywna obsługa GPIO przez `/dev/gpiochip*` (`libgpiod` 2.x):** Zastąpiono przestarzałe sterowanie `sysfs` oficjalną biblioteką `gpiod` (`>=2.2.0`), zapewniając pełną współpracę z kernelem 6.12 / 6.18+.
* **Ochrona przed nadpisaniem przy aktualizacjach:** Dodano drop-in `systemd` (`99-trixie-libgpiod.conf` z `ExecStartPre`), dzięki czemu przyszłe aktualizacje aplikacji (np. `alpha5`, `alpha8` i kolejne) nie psują sterowania GPIO.
* **Wsparcie dla Debian Trixie (Python 3.13) i Bookworm (Python 3.11):** Rozwiązano konflikty zależności (`Flask 2.2.3`, `pymodbus 2.5.3`, `smmap`) oraz zwiększono limit `/tmp` na czas instalacji dla płytek z 512 MB RAM.
* **Automatyczne wykrywanie płytek:** Dodano bezpośrednie rozpoznawanie modeli **Raspberry Pi Zero / Zero 2 / 2 / 3 / 4** (obok **NanoPi NEO**).

## Obsługiwane urządzenia
* **Raspberry Pi:** Zero W, Zero 2 W, 2B, 3B/3B+, 4B *(architektura 32-bit oraz 64-bit ARMv8)*
* **NanoPi:** NanoPi NEO (Allwinner H3)

## Instrukcja instalacji krok po kroku

### 1. Przygotowanie systemu DietPi
1. Wgraj obraz **DietPi** na kartę microSD (dla RPi Zero 2 W / RPi 3 / RPi 4 wybierz obraz **ARMv8**).
2. *(Opcjonalnie dla Wi-Fi)* Przed pierwszym uruchomieniem na partycji rozruchowej w pliku `dietpi.txt` ustaw `AUTO_SETUP_NET_WIFI_ENABLED=1`, a w `dietpi-wifi.txt` wpisz nazwę sieci i hasło.
3. Po pierwszym zalogowaniu przez SSH zmień domyślne hasło, w kreatorze wyłącz konsolę szeregową UART (**`<Yes>`**) i zatwierdź **`Install`**.

### 2. Automatyczne wykrycie strefy czasowej i synchronizacja zegara
*(Alternatywnie strefę czasową można wybrać ręcznie w menu `dietpi-config` -> `Language/Regional Options` -> `Timezone`)*:
```bash
TZ_URL=\$(echo "aHR0cDovL2lwLWFwaS5jb20vbGluZS8/ZmllbGRzPXRpbWV6b25l" | base64 -d)
TZ=(curl -fsSL "TZ_URL" 2>/dev/null || echo "UTC")
[ -f "/usr/share/zoneinfo/\$TZ" ] || TZ="UTC"
ln -sf "/usr/share/zoneinfo/\(TZ" /etc/localtime && echo "\)TZ" > /etc/timezone
systemctl restart systemd-timesyncd 2>/dev/null || true
date
```

### 3. Instalacja bazowa HaierPi 1.5
```bash
URL=\$(echo "aHR0cHM6Ly9yYXcuZ2l0aHVidXNlcmNvbnRlbnQuY29tL0tEWi1TS0kvSFBJLUluc3RhbGxlci0xLjUtVHJpeGllL21haW4vaW5zdGFsbC5zaA==" | base64 -d)
curl -fsSL "\$URL" | sudo bash
```
* W menu wybierz **`1` (Pełna instalacja)** -> **`2` (Raspberry Pi Zero / Zero 2 / 2 / 3 / 4)** (lub `1` dla NanoPi NEO).
* Zapisz wygenerowane hasło administratora i po zakończeniu zatwierdź restart urządzenia (**`T`**).

### 4. Aktualizacja do najnowszej wersji (np. `alpha8`)
```bash
URL=\$(echo "aHR0cHM6Ly9yYXcuZ2l0aHVidXNlcmNvbnRlbnQuY29tL2thbWlsb3N0YXRlay9IUEktMS41L21haW4vaW5zdGFsbF9hbHBoYTguc2g=" | base64 -d)
curl -fsSL "\$URL" | sudo bash
```
Panel WWW HaierPi będzie dostępny w przeglądarce pod adresem:
`http://<ADRES_IP_MALINY>:4000`

### 5. Diagnostyka offline (opcjonalnie)
```bash
sudo haierpi-diagnostyka
```

---

## Credits / Podziękowania
Original HaierPi / NanoHPi 1.5 project and installer by **Kamil Ostatek** (`kamilostatek/HPI-1.5`, `kamilostatek/HPI-Installer-1.5`).

