# Инсталация на Flutter за Windows

## Избор на метод

Имаш два варианта:
- **Метод 1: VS Code** (препоръчително) - по-лесно и по-добър developer experience
- **Метод 2: Ръчна инсталация** - пълна контрол, но повече стъпки

---

## Метод 1: Инсталация с VS Code (Препоръчително)

### Стъпка 1: Изтегли Flutter SDK

1. Отиди на: https://docs.flutter.dev/get-started/install/windows
2. Изтегли последната стабилна версия на Flutter SDK (ZIP файл)
3. Разархивирай в удобна папка, например:
   - `C:\src\flutter`
   - **ВАЖНО**: НЕ слагай Flutter в папка с празнини или специални символи в пътя!

### Стъпка 2: Инсталирай Flutter Extension в VS Code

1. Отвори VS Code
2. Отиди на **Extensions** (Ctrl + Shift + X)
3. Търси "Flutter" и инсталирай официалното разширение от **Dart Code**
4. VS Code автоматично ще инсталира и Dart extension (задължително)

### Стъпка 3: Настрой Flutter Path в VS Code

1. В VS Code, натисни **Ctrl + Shift + P** (Command Palette)
2. Напиши "Flutter: Change SDK" или "Flutter: New Project"
3. VS Code ще те попита за пътя до Flutter SDK - посочи папката (например `C:\src\flutter`)
4. Ако не те попита, можеш ръчно:
   - Settings (Ctrl + ,)
   - Търси "flutter.sdk"
   - Добави пътя: `C:\src\flutter`

### Стъпка 4: Провери инсталацията

1. В VS Code, отвори терминала (Ctrl + `)
2. Изпълни:
```powershell
flutter doctor
```

VS Code extension ще ти покаже и предупреждения/грешки директно в интерфейса!

### Стъпка 5: Инсталирай зависимостите на проекта

В VS Code терминала (в папката на проекта):
```powershell
flutter pub get
```

### Стъпка 6: Стартирай приложението от VS Code

1. Отвори проекта в VS Code (`D:\js\potholeApp`)
2. Натисни **F5** или отиди на **Run and Debug** (Ctrl + Shift + D)
3. Избери устройство от dropdown менюто
4. VS Code ще компилира и стартира приложението автоматично!

**Предимства на VS Code:**
- ✅ Hot Reload с F5 или бутон в toolbar
- ✅ Автоматично откриване на устройства
- ✅ Debugging с breakpoints
- ✅ IntelliSense и code completion
- ✅ Flutter Inspector за UI debugging
- ✅ Автоматично форматиране

---

## Метод 2: Ръчна инсталация (без VS Code)

## Стъпка 1: Изтегли Flutter SDK

1. Отиди на: https://docs.flutter.dev/get-started/install/windows
2. Изтегли последната стабилна версия на Flutter SDK (ZIP файл)
3. Разархивирай в удобна папка, например:
   - `C:\src\flutter`
   - **ВАЖНО**: НЕ слагай Flutter в папка с празнини или специални символи в пътя!

## Стъпка 2: Добави Flutter към PATH

1. Отвори **System Properties**:
   - Натисни `Win + R`
   - Напиши `sysdm.cpl` и натисни Enter
   - Или: Settings → System → About → Advanced system settings

2. Кликни на **Environment Variables**

3. В секцията **System variables**, намери `Path` и кликни **Edit**

4. Кликни **New** и добави пътя до `flutter\bin`:
   ```
   C:\src\flutter\bin
   ```
   (Заменяй с твоя път!)

5. Кликни **OK** на всички прозорци

## Стъпка 3: Рестартирай PowerShell/Terminal

Затвори и отвори отново PowerShell или Command Prompt, за да се заредят новите променливи.

## Стъпка 4: Провери инсталацията

Отвори нов PowerShell и изпълни:

```powershell
flutter --version
```

Трябва да видиш версията на Flutter.

## Стъпка 5: Инсталирай зависимостите

В папката на проекта (`D:\js\potholeApp`), изпълни:

```powershell
flutter doctor
```

Това ще покаже какво още трябва да инсталираш (Android Studio, Xcode за iOS, и т.н.).

## Стъпка 6: Инсталирай Android Studio (за Android разработка)

1. Изтегли от: https://developer.android.com/studio
2. Инсталирай Android Studio
3. Отвори Android Studio и инсталирай:
   - Android SDK
   - Android SDK Platform-Tools
   - Android Emulator (ако искаш да тестваш на емулатор)

## Стъпка 7: Приеми лицензите

```powershell
flutter doctor --android-licenses
```

Натисни `y` за всички лицензи.

## Стъпка 8: Провери отново

```powershell
flutter doctor
```

Трябва да видиш поне едно устройство или емулатор като готов.

## Стъпка 9: Инсталирай зависимостите на проекта

В папката на проекта:

```powershell
flutter pub get
```

## Стъпка 10: Стартирай приложението

За физическо устройство:
1. Включи **Developer Options** и **USB Debugging** на телефона
2. Свържи телефона с USB
3. Изпълни:
```powershell
flutter run
```

За емулатор:
1. Стартирай Android Emulator от Android Studio
2. Изпълни:
```powershell
flutter run
```

## Бърз път (ако имаш Git)

Ако имаш Git инсталиран, можеш да клонираш Flutter директно:

```powershell
cd C:\src
git clone https://github.com/flutter/flutter.git -b stable
```

След това добави `C:\src\flutter\bin` към PATH (както в Стъпка 2).

## Често срещани проблеми

### "flutter: command not found"
- Провери дали си добавил Flutter към PATH
- Рестартирай терминала
- Провери дали пътят е правилен (без празнини!)

### "Android licenses not accepted"
```powershell
flutter doctor --android-licenses
```

### "No devices found"
- За физическо устройство: провери USB debugging
- За емулатор: стартирай емулатор преди `flutter run`

## Полезни команди

```powershell
flutter doctor          # Проверява инсталацията
flutter devices         # Показва налични устройства
flutter pub get         # Инсталира зависимости
flutter run             # Стартира приложението
flutter clean           # Почиства build файлове
```
