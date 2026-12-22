---
title: "Steam Deck як ретро-консоль: RetroDECK + RomM"
summary: Як зібрати ретро-консоль зі Steam Deck, що завантажує ігри зі свого сервера RomM одним натисканням і синхронізує сейви.
date: 2026-12-22
contents: true
---

Що вийде в результаті: ваші ретро-ігри видно просто в бібліотеці Steam, вони завантажуються зі свого сервера одним натисканням, а частина сейвів синхронізується.

- **[RetroDECK](https://retrodeck.net)**: усі емулятори в одному застосунку на Steam Deck.
- **[RomM](https://romm.app)**: сервер із колекцією ігор, обкладинками й сейвами.
- **[Tender](https://github.com/danielcopper/romm-tender)**: плагін, який показує колекцію RomM у Steam. Раніше називався RomM Sync (`decky-romm-sync`).

Немає свого сервера? Зробіть крок 1 і кладіть ігри на Deck вручну, решта не потрібна. Якщо сервер має друг, пропустіть крок 2 і попросіть у нього адресу та запрошення.

> Перевірено з RetroDECK 0.10.10b, RomM 5.4.1 і SteamOS 3.9. Кроки для Tender 0.33.1 зібрані з його документації, на чистому Deck я їх ще не проходив. Використовуйте копії власних ігор і BIOS власних консолей.

## Крок 1. RetroDECK {#retrodeck}

1. Кнопка живлення → **Switch to Desktop**.
2. Відкрийте **Discover**, знайдіть **RetroDECK** і встановіть.
3. Запустіть його і виберіть, де зберігати ігри: на внутрішній пам'яті чи на SD-карті. Визначтеся зараз, бо потім усе доведеться переносити.
4. Відкрийте **RetroDECK Configurator** → **Steam Tools** → **Add RetroDECK to Steam**. Тепер RetroDECK є і в Gaming Mode, з готовим керуванням.

Далі все лежить у теці `~/retrodeck` (або на SD-карті, якщо вибрали її):

| Тека | Що в ній |
|---|---|
| `roms/<система>/` | ігри |
| `bios/` | прошивки консолей |
| `saves/`, `states/` | сейви та збережені стани |

## Крок 2. Сервер RomM {#romm}

Потрібен RomM **5.4.1 або новіший**: старіші версії Tender не приймає. Встановлення описано в [документації RomM](https://docs.romm.app/latest/install/docker-compose/).

Розкладіть файли так, кожна система у своїй теці:

```
library/
  roms/
    genesis/
    snes/
    psx/
  bios/
    psx/
    ps2/
```

Не складайте всі BIOS в одну купу: RomM визначає систему за назвою теки. Назви тек є в [списку платформ](https://docs.romm.app/latest/getting-started/folder-structure/). Після додавання файлів запустіть сканування бібліотеки.

**Кожному гравцеві свій акаунт.** Якщо грати під одним, сейви перезаписуватимуть одне одного. Запрошення: **Administration → Users → Invite**, роль **User**. Посилання за замовчуванням діє 10 хвилин.

Deck має діставатися до сервера. Якщо він доступний лише вдома, поза домом нові ігри й сейви не синхронізуються, але вже завантажене працює. Якщо відкриваєте сервер в інтернет, то тільки через HTTPS і з надійними паролями.

## Крок 3. Decky Loader {#decky}

[Decky](https://decky.xyz) додає плагіни в Gaming Mode. У Desktop Mode відкрийте **Konsole**. Якщо пароля sudo ще немає, задайте його командою `passwd`. Потім:

```
curl -L https://github.com/SteamDeckHomebrew/decky-installer/releases/latest/download/install_release.sh | sh
```

Поверніться в Gaming Mode і натисніть `...`: має з'явитися вкладка Decky зі значком вилки.

## Крок 4. Плагін Tender {#tender}

У магазині Decky його немає, тому ставимо за посиланням.

1. `...` → **Decky** → шестерня → **General → Other** → увімкніть **Developer mode**.
2. Вкладка **Developer** → **Install Plugin from URL**:

```
https://github.com/danielcopper/romm-tender/releases/download/tender-v0.33.1/Tender.zip
```

Новіші версії є на [сторінці релізів](https://github.com/danielcopper/romm-tender/releases). Беріть саме `Tender.zip`, а не «Source code (zip)»: в архіві коду немає зібраного інтерфейсу, і плагін мовчки не працюватиме. Я на це вже натрапив.

## Крок 5. Підключення до RomM {#connect}

1. `...` → **Tender** → **Settings → Connections**. Введіть **RomM URL** і натисніть **Sign in**. Якщо входите в RomM через SSO і пароля не маєте, виберіть спосіб **Pairing code**.
2. **Settings → Emulator sources**: RetroDECK.
3. **Settings → Save Sync**: увімкніть **Enable Save Sync**.
4. **Library → Platforms**: увімкніть потрібні системи. Спочатку всі вимкнені.
5. **Sync → Check for changes → Apply Sync**. Ігри з'являться в бібліотеці Steam.
6. Для систем, яким потрібен BIOS: **Library → Platforms** → система → **Download required for…**

Тепер відкрийте сторінку гри в Steam, натисніть **Download**, потім **Play**.

**Перевірте все разом:** завантажте гру для Genesis або GBA, у якій є власне збереження в меню (підійде будь-яка рольова, а більшість аркад не підійде). Збережіться в самій грі, а не через `L4` + `R1`, вийдіть і подивіться, чи з'явився сейв на сторінці гри в RomM.

## Сейви: що синхронізується {#saves}

| Система | Сейви в RomM |
|---|---|
| Genesis, SNES, NES, GBA, N64 | так |
| PlayStation 1 | поки ні, заплановано |
| PS2, PSP, Dreamcast | ні |
| збережені стани будь-якої системи | не розраховуйте на це |

Те, що не синхронізується, існує лише на вашому Deck. Перед скиданням чи ремонтом скопіюйте `~/retrodeck/saves` і `~/retrodeck/states`. Повний список є в [таблиці Tender](https://danielcopper.github.io/romm-tender/user-guide/save-sync-support-matrix/).

## Керування {#controls}

Меню RetroArch завжди відкривається одночасним натисканням обох стіків: `L3` + `R3`.

Решта комбінацій працює з шаблоном керування RetroDECK. Затисніть `L4` і натисніть:

| Кнопка | Дія |
|---|---|
| `Y` | меню |
| `R1` / `L1` | зберегти / завантажити стан |
| `R2` | прискорення |
| `L2` | перемотування назад |
| `Start` | вийти з гри |

Якщо гра запущена окремим ярликом зі Steam і `L4` не реагує, виберіть для неї шаблон: сторінка гри → значок геймпада → **Controller Layouts → Templates** → шаблон RetroDECK для Steam Deck (Neptune).

## Щоб було легше проходити {#easier}

Усе це в **RetroDECK Configurator → Settings**, за замовчуванням вимкнене:

- **Rewind**: перемотування назад після невдалого стрибка.
- **Quick Resume**: гра продовжується з місця, де ви вийшли.
- **RetroAchievements**: досягнення для старих ігор. Потрібен акаунт на [retroachievements.org](https://retroachievements.org), і входити треба саме тут: логін із RomM сюди не передається. **Hardcore Mode** лишіть вимкненим, бо він забороняє перемотування, стани та чити.

## Якщо щось зламалося {#troubleshooting}

| Проблема | Що робити |
|---|---|
| Після оновлення SteamOS зникла вкладка Decky | Запустити встановлення Decky ще раз (крок 3) |
| У журналі `Stored token was minted for a different server` | Адреса сервера змінилася: увійти в Tender заново |
| Tender є у списку, але не відкривається | Встановлено архів вихідного коду. Видалити і поставити `Tender.zip` |
| Гра не стартує, просить BIOS | **RetroDECK Configurator → Tools → BIOS Checker** покаже, чого бракує |
| Оновлюєте старий RomM Sync до Tender | Налаштування не переносяться, пройдіть крок 5 заново. Старий плагін видаляйте, лише коли в ярлику гри (**Properties → Shortcut → Target**) з'явиться `~/.local/share/romm-tender/bin/`. Інакше ігри перестануть запускатися |

## Далі {#next}

Коли все працює, можна [зіграти вдвох через інтернет](/uk/steam-deck-retro-multiplayer).

## Джерела {#sources}

[RetroDECK](https://retrodeck.readthedocs.io/en/latest/) · [RomM](https://docs.romm.app/latest/) · [Tender](https://danielcopper.github.io/romm-tender/)
