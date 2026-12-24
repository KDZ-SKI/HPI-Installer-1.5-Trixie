# HPI-Installer 1.5 & Ready-to-Flash Images (Debian Trixie / Bookworm + `libgpiod` v2.x)

*(Polska wersja instrukcji znajduje się poniżej / Polish instructions below)*

Ready-to-flash microSD images and a modified installer for **HaierPi / NanoHPi 1.5**, adapted for modern **DietPi / Debian 13 (Trixie, Python 3.13)** releases and newer Linux kernels where the legacy `/sys/class/gpio` (`sysfs`) interface has been removed.

---

## Option 1 (Recommended): Ready-to-Flash microSD Images (No Monitor or Manual Setup)

Download the pre-configured `.img.gz` image directly from the **[Releases](../../releases)** tab — everything is preinstalled, including a built-in **Wi-Fi Captive Portal** for effortless setup from your phone or laptop.

### 1. Choose the Right Image

| Image File | Architecture | Compatible Boards | Minimum SD Card |
| :--- | :--- | :--- | :--- |
| **`NanoHPi-1.5-Trixie-RPi-ARMv8.img.gz`** | **64-bit (`ARMv8`)** | **Raspberry Pi Zero 2 W**, **RPi 3B / 3B+**, **RPi 4B** | **8 GB** (16 GB recommended) |
| **`NanoHPi-1.5-Trixie-RPiZeroW-ARMv6.img.gz`** | **32-bit (`ARMv6`)** | **Raspberry Pi Zero W (1st gen)**, **RPi Zero WH**, **RPi 1B+ / 2B** *(also runs on Zero 2 W / 3 / 4)* | **8 GB** (16 GB recommended) |

### 2. Flash & Connect Wi-Fi
1. Flash the downloaded `.img.gz` file onto a microSD card using **[balenaEtcher](https://balena.io)** or **[Raspberry Pi Imager](https://raspberrypi.com)** (no manual unpacking needed).
2. Insert the SD card into your Raspberry Pi, power it on, and wait **60–90 seconds**.
3. Connect your phone or computer to the open Wi-Fi hotspot created by the device (no password required):
   * **SSID:** `NanoHPi-Setup` *(open network)*
4. The configuration page will open automatically (or navigate to **`http://192.168.4.1`**). Select your home Wi-Fi network, enter your password, and click **Zapisz i połącz** (*Save & Connect*).
   * *(The 64-bit `ARMv8` image displays the exact router-assigned IP address right on screen before rebooting. On any board with an Ethernet port — RPi 1B+, 2B, 3, or 4 — connected via LAN cable, the dashboard starts immediately without creating a hotspot.)* *

5. Switch back to your home Wi-Fi and wait **2–3 minutes** for the device to reboot and start NanoHPi.

### 3. Default Credentials & Access
* **Web Dashboard:** **`http://nanohpi.local:4000`** *(or `http://<RASPBERRY_PI_IP>:4000`)*
  * **Username:** `admin`
  * **Password:** `admin` *(change after first login)*
* **SSH Console (port `22`):**
  * **Username:** `root`
  * **Password:** `nanohpi`
* **Find numeric IP anytime:** run `ping -4 nanohpi.local` in your computer's terminal / Command Prompt.

---

## Option 2: Manual Installation on Fresh DietPi OS

### Key Changes Compared to the Original Installer
* **Native GPIO via `/dev/gpiochip*` (`libgpiod` 2.x):** Replaced legacy `sysfs` GPIO handling with the official `gpiod` (`>=2.2.0`) Python bindings, ensuring full compatibility with Linux kernels 6.12 / 6.18+.
* **Update-Safe Systemd Drop-In:** Added a `systemd` drop-in (`99-trixie-libgpiod.conf` using `ExecStartPre`) so future upstream application updates (e.g., `alpha8`, `alpha10`, and newer) do not overwrite GPIO compatibility.
* **Debian Trixie (Python 3.13) & Bookworm (Python 3.11) Support:** Resolved Python dependency conflicts (`Flask 2.2.3`, `pymodbus 2.5.3`, `paho-mqtt 1.6.1`, `smmap`) and increased `/tmp` size during installation for 512 MB RAM boards.
* **Automatic Board Detection:** Added direct detection for **Raspberry Pi Zero / Zero 2 / 2 / 3 / 4** (alongside **NanoPi NEO**).

### Step-by-Step Manual Guide
1. 1. **Prepare DietPi OS:** Flash the official **DietPi** image for your board onto a microSD card (**ARMv8** for RPi Zero 2 W / RPi 3 / RPi 4, **ARMv6** for RPi Zero W 1st gen / RPi 1B+ / 2B, or the dedicated **NanoPi NEO** image). On first SSH login, disable the serial/UART console when prompted (**`<Yes>`**) and confirm **`Install`**.
2. **Auto-Detect Timezone & Sync System Clock:**
   ```bash
   TZ_URL=$(echo "aHR0cDovL2lwLWFwaS5jb20vbGluZS8/ZmllbGRzPXRpbWV6b25l" | base64 -d)
   TZ=$(curl -fsSL "$TZ_URL" 2>/dev/null || echo "UTC")
   [ -f "/usr/share/zoneinfo/$TZ" ] || TZ="UTC"
   ln -sf "/usr/share/zoneinfo/$TZ" /etc/localtime && echo "$TZ" > /etc/timezone
   systemctl restart systemd-timesyncd 2>/dev/null || true
   date
   ```
3. **Base Installation of HaierPi 1.5:**
   ```bash
   URL=$(echo "aHR0cHM6Ly9yYXcuZ2l0aHVidXNlcmNvbnRlbnQuY29tL0tEWi1TS0kvSFBJLUluc3RhbGxlci0xLjUtVHJpeGllL21haW4vaW5zdGFsbC5zaA==" | base64 -d)
   curl -fsSL "$URL" | sudo bash
   ```
   * Select **`1` (Full installation)** -> **`2` (Raspberry Pi Zero / Zero 2 / 2 / 3 / 4)** (or `1` for NanoPi NEO), save the generated password, and reboot (**`T`**).
4. **Update to the Latest Upstream Release (e.g., `alpha10`):**
   ```bash
   URL=$(echo "aHR0cHM6Ly9yYXcuZ2l0aHVidXNlcmNvbnRlbnQuY29tL2thbWlsb3N0YXRlay9IUEktMS41L21haW4vaW5zdGFsbF9hbHBoYTEwLnNo" | base64 -d)
   curl -fsSL "$URL" | sudo bash
   ```
5. **Offline Hardware Diagnostics (Optional):**
   ```bash
   sudo haierpi-diagnostyka
   ```

---

# [PL] HPI-Installer 1.5 oraz gotowe obrazy SD (Debian Trixie / Bookworm + `libgpiod` v2.x)

Gotowe do nagrania na kartę microSD obrazy systemu oraz zmodyfikowany instalator oprogramowania **HaierPi / NanoHPi 1.5**, dostosowane do nowoczesnych wydań **DietPi / Debian 13 (Trixie, Python 3.13)** oraz nowszych jąder Linuksa, w których usunięto stary interfejs `/sys/class/gpio` (`sysfs`).

---

## Opcja 1 (Zalecana): Gotowe obrazy microSD z kreatorem Wi-Fi (bez monitora i ręcznej konfiguracji)

Pobierz gotowy plik `.img.gz` bezpośrednio z zakładki **[Releases](../../releases)** — cały system jest już skonfigurowany i posiada **wbudowany portal konfiguracji Wi-Fi (Captive Portal)** do szybkiego połączenia z poziomu telefonu lub laptopa.

### 1. Wybierz właściwy plik obrazu

| Plik obrazu | Architektura | Kompatybilne modele Raspberry Pi | Minimalna karta SD |
| :--- | :--- | :--- | :--- |
| **`NanoHPi-1.5-Trixie-RPi-ARMv8.img.gz`** | **64-bit (`ARMv8`)** | **Raspberry Pi Zero 2 W**, **RPi 3B / 3B+**, **RPi 4B** | **8 GB** (zalecane 16 GB) |
| **`NanoHPi-1.5-Trixie-RPiZeroW-ARMv6.img.gz`** | **32-bit (`ARMv6`)** | **Raspberry Pi Zero W (1. gen.)**, **RPi Zero WH**, **RPi 1B+ / 2B** *(działa też na Zero 2 W / 3 / 4)* | **8 GB** (zalecane 16 GB) |

### 2. Nagranie obrazu i pierwsze połączenie Wi-Fi
1. Nagraj pobrany plik `.img.gz` na kartę microSD programem **[balenaEtcher](https://balena.io)** lub **[Raspberry Pi Imager](https://raspberrypi.com)** *(nie trzeba go wcześniej rozpakowywać)*.
2. Włóż kartę do Raspberry Pi, podłącz zasilanie i odczekaj **60–90 sekund**.
3. Na telefonie lub komputerze połącz się z otwartą siecią Wi-Fi utworzoną przez urządzenie (bez hasła):
   * **Nazwa sieci (SSID):** `NanoHPi-Setup` *(sieć otwarta)*
4. Strona konfiguracji otworzy się automatycznie (lub wpisz w przeglądarce **`http://192.168.4.1`**). Wybierz domową sieć Wi-Fi, podaj hasło i kliknij **Zapisz i połącz**.
   * *(Wersja 64-bit `ARMv8` wyświetla dodatkowo na ekranie dokładny adres IP przydzielony przez router przed restartem. Na płytkach z gniazdem Ethernet — RPi 1B+, 2B, 3 lub 4 — podłączonych kablem sieciowym panel startuje od razu bez tworzenia hotspotu).* *
     
5. Przełącz telefon/komputer na domową sieć Wi-Fi i odczekaj **2–3 minuty**, aż Raspberry Pi zrestartuje się i uruchomi usługę NanoHPi.

### 3. Domyślne dane logowania i dostęp
* **Panel WWW NanoHPi:** **`http://nanohpi.local:4000`** *(lub `http://<ADRES_IP_Z_ROUTERA>:4000`)*
  * **Login:** `admin`
  * **Hasło:** `admin` *(zalecana zmiana po pierwszym zalogowaniu)*
* **Konsola SSH (port `22`):**
  * **Login:** `root`
  * **Hasło:** `nanohpi`
* **Szybkie sprawdzenie liczbowego IP:** wpisz w terminalu / Wierszu polecenia (`cmd`) polecenie `ping -4 nanohpi.local`.

---

## Opcja 2: Ręczna instalacja na czystym systemie DietPi

### Co zostało zmienione względem oryginału?
* **Natywna obsługa GPIO przez `/dev/gpiochip*` (`libgpiod` 2.x):** Zastąpiono przestarzałe sterowanie `sysfs` oficjalną biblioteką `gpiod` (`>=2.2.0`), zapewniając pełną współpracę z kernelem 6.12 / 6.18+.
* **Ochrona przed nadpisaniem przy aktualizacjach:** Dodano drop-in `systemd` (`99-trixie-libgpiod.conf` z `ExecStartPre`), dzięki czemu przyszłe aktualizacje aplikacji (np. `alpha8`, `alpha10` i kolejne) nie psują sterowania GPIO.
* **Wsparcie dla Debian Trixie (Python 3.13) i Bookworm (Python 3.11):** Rozwiązano konflikty zależności (`Flask 2.2.3`, `pymodbus 2.5.3`, `paho-mqtt 1.6.1`, `smmap`) oraz zwiększono limit `/tmp` na czas instalacji dla płytek z 512 MB RAM.
* **Automatyczne wykrywanie płytek:** Dodano bezpośrednie rozpoznawanie modeli **Raspberry Pi Zero / Zero 2 / 2 / 3 / 4** (obok **NanoPi NEO**).

### Instrukcja instalacji ręcznej krok po kroku
1. 1. **Przygotowanie systemu DietPi:** Wgraj oficjalny obraz **DietPi** dopasowany do swojej płytki na kartę microSD (**ARMv8** dla RPi Zero 2 W / RPi 3 / RPi 4, **ARMv6** dla RPi Zero W 1. gen. / RPi 1B+ / 2B lub dedykowany obraz dla **NanoPi NEO**). Po pierwszym zalogowaniu przez SSH w kreatorze wyłącz konsolę szeregową UART (**`<Yes>`**) i zatwierdź **`Install`**.
2. **Automatyczne wykrycie strefy czasowej i synchronizacja zegara:**
   ```bash
   TZ_URL=$(echo "aHR0cDovL2lwLWFwaS5jb20vbGluZS8/ZmllbGRzPXRpbWV6b25l" | base64 -d)
   TZ=$(curl -fsSL "$TZ_URL" 2>/dev/null || echo "UTC")
   [ -f "/usr/share/zoneinfo/$TZ" ] || TZ="UTC"
   ln -sf "/usr/share/zoneinfo/$TZ" /etc/localtime && echo "$TZ" > /etc/timezone
   systemctl restart systemd-timesyncd 2>/dev/null || true
   date
   ```
3. **Instalacja bazowa HaierPi 1.5:**
   ```bash
   URL=$(echo "aHR0cHM6Ly9yYXcuZ2l0aHVidXNlcmNvbnRlbnQuY29tL0tEWi1TS0kvSFBJLUluc3RhbGxlci0xLjUtVHJpeGllL21haW4vaW5zdGFsbC5zaA==" | base64 -d)
   curl -fsSL "$URL" | sudo bash
   ```
   * Wybierz **`1` (Pełna instalacja)** -> **`2` (Raspberry Pi Zero / Zero 2 / 2 / 3 / 4)** (lub `1` dla NanoPi NEO), zapisz wygenerowane hasło i potwierdź restart (**`T`**).
4. **Aktualizacja do najnowszej wersji (np. `alpha10`):**
   ```bash
   URL=$(echo "aHR0cHM6Ly9yYXcuZ2l0aHVidXNlcmNvbnRlbnQuY29tL2thbWlsb3N0YXRlay9IUEktMS41L21haW4vaW5zdGFsbF9hbHBoYTEwLnNo" | base64 -d)
   curl -fsSL "\$URL" | sudo bash
   ```
5. **Diagnostyka offline (opcjonalnie):**
   ```bash
   sudo haierpi-diagnostyka
   ```

---

## Credits / Podziękowania
Original HaierPi / NanoHPi 1.5 project and installer by **Kamil Ostatek** (`kamilostatek/HPI-1.5`, `kamilostatek/HPI-Installer-1.5`).


