---
title: Ретро-ігри вдвох через інтернет на двох Steam Deck
summary: Як налаштувати RetroDECK на двох Steam Deck і зіграти разом у Genesis або PSP через інтернет, без VPN і перенаправлення портів.
date: 2026-12-22
contents: true
---

У вас двоє людей, два Steam Deck і бажання пройти разом гру з дитинства, сидячи в різних містах. VPN, перенаправлення портів і налаштування роутера не потрібні: гра йде через публічний сервер-посередник (relay).

Ідіть по кроках одночасно, бажано з голосовим дзвінком. **Господар** створює гру, **гість** до неї приєднується. Домовтеся одразу, хто є хто.

> Кроки зібрані з офіційної документації та звірені з налаштуваннями RetroDECK 0.10.10b. Повну партію між двома Deck ще не перевірено. Коли зіграємо, оновлю.

## Що піде по мережі {#systems}

| Система | Мережа | Як це виглядає |
|---|---|---|
| Sega Genesis / Mega Drive | так, почніть із неї | спільний екран, ніби два геймпади в одній консолі |
| PSP | залежить від гри | у кожного свій екран, ніби дві PSP поруч |
| PlayStation 1 | експериментально | спільний екран, може гальмувати |
| Dreamcast | ні | |

Для першого разу добре підійдуть кооперативи на Genesis: *Contra: Hard Corps*, *Gunstar Heroes*, *Streets of Rage 2*.

## Крок 1. RetroDECK (обидва) {#retrodeck}

RetroDECK містить усі потрібні емулятори в одному застосунку.

1. Кнопка живлення → **Switch to Desktop**.
2. Відкрийте **Discover**, знайдіть **RetroDECK** і встановіть.
3. Запустіть його один раз і виберіть, де зберігати ігри: на внутрішній пам'яті чи на SD-карті. Потім переносити довше.
4. Порівняйте версії. Відкрийте **Konsole** і виконайте:

```
flatpak info net.retrodeck.retrodeck | grep Version
```

Версії мають **збігатися**. Якщо ні, оновіть RetroDECK у Discover на обох Deck.

## Крок 2. Та сама гра на обох Deck {#game}

Файл гри має бути однаковим до байта: та сама гра, той самий регіон, той самий дамп. Використовуйте копії власних ігор.

**Варіант А: скопіювати вручну.** Покладіть файл у теку системи на обох Deck, наприклад:

```
~/retrodeck/roms/genesis/
```

Після цього гра з'явиться в RetroDECK.

**Варіант Б: спільний сервер RomM.** Якщо в когось із вас є сервер [RomM](https://romm.app), ігри зручно завантажувати з нього просто в Gaming Mode. Як це налаштувати, описано [в кінці](#romm). Файли тоді точно однакові.

Щоб перевірити, порівняйте контрольні суми в Konsole:

```
sha256sum ~/retrodeck/roms/genesis/*
```

## Крок 3. Genesis: налаштування, один раз {#genesis-setup}

Запустіть будь-яку гру Genesis. Меню RetroArch відкриває `L4` + `X`, а `B` звідти веде в головне меню.

**Обидва:**

1. **Settings → User → Username**: задайте різні імена. RetroDECK усім ставить однакове `RetroDECK`.

**Лише господар**, у **Settings → Network**:

2. **Use Relay Server**: ON.
3. **Relay Server Location**: виберіть найближчий. Для Європи це **Madrid**. За замовчуванням стоїть Нью-Йорк, і затримка буде більшою.
4. **Publicly Announce Netplay**: ON. Так гість знайде вас у списку.
5. **Server Password**: придумайте пароль і скажіть гостю. Без нього може зайти будь-хто.

**Обидва** зберігають налаштування:

6. **Main Menu → Configuration File → Save Current Configuration**.

## Крок 4. Genesis: граємо {#genesis-play}

1. **Обидва** запускають ту саму гру.
2. **Господар**: меню → **Netplay** → **Start Netplay Host**.
3. **Гість**: меню → **Netplay** → **Refresh Netplay Host List** → ім'я господаря → пароль.
4. Господар грає за першого гравця, гість за другого. Виберіть у грі режим на двох.
5. Щоб закінчити, господар натискає **Netplay** → **Stop Netplay Host**.

Під час гри завантажувати збереження і перезапускати гру може лише господар. Перемотку, прискорення і чити не чіпайте.

## PSP: гра через ad hoc {#psp}

Гра повинна мати режим ad hoc на кількох гравців, наприклад *Call of Duty: Roads to Victory*. Не кожна така гра добре працює в емуляторі.

**Обидва** запускають гру, відкривають меню PPSSPP → **Settings → Networking**:

1. **Enable networking/WLAN**: ON. У RetroDECK за замовчуванням вимкнено.
2. **Nickname**: різні.
3. **Ad hoc server**: однаковий в обох, наприклад `socom.cc` (Франція, стоїть за замовчуванням).
4. **Try to use server-provided packet relay**: ON.
5. **Port offset**: `10000` в обох (за замовчуванням).
6. Перезапустіть гру. У її меню мережевої гри один створює кімнату, другий заходить.

## Якщо не працює {#troubleshooting}

| Проблема | Що спробувати |
|---|---|
| Гість не бачить господаря | Господар: перевірити **Use Relay Server** і **Publicly Announce Netplay**, створити гру заново. Гість: оновити список |
| Не пускає або ігри розходяться | Порівняти версії RetroDECK і контрольні суми файлу гри |
| Гість нічим не керує | Гість: **Settings → User Interface → Show Advanced Settings** ON, потім **Settings → Network → Request Device 2** ON |
| Ривки | Ближче до роутера або кабель. Потім підняти **Settings → Network → Input Latency Frames** на 1–2: буде плавніше, але керування трохи запізнюватиметься |
| На PSP не видно одне одного | Однакові сервер і port offset, різні імена, мережа ввімкнена в обох |

## Додатково: ігри зі свого сервера RomM {#romm}

[RomM](https://romm.app) зберігає колекцію ігор на вашому сервері, а плагін [Tender](https://github.com/danielcopper/romm-tender) показує її в бібліотеці Steam. Ігри завантажуються одним натисканням, частина сейвів синхронізується.

### Власник сервера {#romm-server}

Потрібен RomM 5.4.1 або новіший. Створіть другові окремий акаунт: **Administration → Users → Invite**, роль **User**. Посилання за замовчуванням діє 10 хвилин. Спільний акаунт не підходить: сейви перезаписуватимуть одне одного.

### На Steam Deck {#romm-deck}

1. Встановіть [Decky Loader](https://decky.xyz). У Desktop Mode відкрийте Konsole. Якщо пароля sudo ще немає, задайте його командою `passwd`. Потім:

```
curl -L https://github.com/SteamDeckHomebrew/decky-installer/releases/latest/download/install_release.sh | sh
```

2. Поверніться в Gaming Mode: кнопка `...` → **Decky** → шестерня → **General → Other** → увімкніть **Developer mode**.
3. Вкладка **Developer** → **Install Plugin from URL**:

```
https://github.com/danielcopper/romm-tender/releases/download/tender-v0.33.1/Tender.zip
```

4. `...` → **Tender** → **Settings → Connections**: введіть адресу сервера (її дасть власник), потім **Sign in**.
5. **Settings → Emulator sources**: RetroDECK. **Settings → Save Sync**: **Enable Save Sync**.
6. **Library → Platforms**: увімкніть потрібні системи.
7. **Sync → Check for changes → Apply Sync**. Ігри з'являться в бібліотеці Steam.
8. Відкрийте сторінку гри, натисніть **Download**, потім **Play**.

Сейви синхронізуються для Genesis, SNES, NES, GBA і N64. Для PS1, PS2, PSP і Dreamcast вони лишаються тільки на Deck, тож перед скиданням пристрою скопіюйте `~/retrodeck/saves` і `~/retrodeck/states`.

Якщо після оновлення SteamOS вкладка Decky зникла, запустіть його встановлення ще раз.

## Джерела {#sources}

[RetroArch netplay](https://docs.libretro.com/guides/netplay-getting-started/) · [RetroArch netplay FAQ](https://docs.libretro.com/guides/netplay-faq/) · [PPSSPP multiplayer](https://www.ppsspp.org/docs/multiplayer/how-to-play/) · [Tender](https://danielcopper.github.io/romm-tender/)
