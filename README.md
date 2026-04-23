# my first self maded game
my first self maded game simple as possible 

Простая 2D-игра на Godot 4. Нужно управлять корзинкой и ловить падающие звёзды.

## 🎮 Управление
- **Стрелки влево/вправо** — движение корзинки
- **Кнопка Restart** — начать заново
- **Exit** — выход из игры

## ⭐ Механики
- За каждую пойманную звезду — **1 очко**
- При достижении порога очков — **уровень повышается**
- Вместе с уровнем растёт **скорость падения звёзд**
- За каждый уровень даётся **дополнительная жизнь**
- Игра заканчивается, когда жизни кончаются

## 🛠️ Технологии
- Godot 4.6
- GDScript

## 🧠 Что я сделал сам
- Сигналы для передачи скорости между объектами
- Классы (`Player`, `Star`) для удобной работы в редакторе
- Систему уровней и увеличения сложности
- Логику рестарта без перезагрузки сцены
- UI с отображением очков, уровня и жизней

## 📦 Как запустить
1. Скачай проект
2. Открой в Godot 4.6
3. Запусти сцену `main.tscn`

## 💡 Чему научился
Это мой первый самостоятельный проект на Godot. Я разобрался с:
- Движением через `CharacterBody2D`
- Обнаружением столкновений через `Area2D`
- Сигналами и группами
- Генерацией объектов через `PackedScene`
- UI и гейм-овер состоянием

---

Сделано за 8 часов без курсов — только документация и поиск решений.

[eng]

 simple 2D game made with Godot 4. Control the basket and catch falling stars.

## 🎮 Controls
- **Left / Right arrow keys** — move the basket
- **Restart button** — start a new game
- **Exit button** — quit the game

## ⭐ Game mechanics
- Each caught star gives **1 point**
- Reaching the point threshold increases your **level**
- Star fall speed increases with each level
- Each level gives you an **extra life**
- Game ends when you run out of lives

## 🛠️ Technologies
- Godot 4.6
- GDScript

## 🧠 What I built myself
- Signals to pass star speed between objects
- Custom classes (`Player`, `Star`) for better editor autocompletion
- Level progression and difficulty scaling system
- Restart logic that resets the game without reloading the scene
- UI showing score, level, and lives

## 📦 How to run
1. Download the project
2. Open it in Godot 4.6
3. Run the `main.tscn` scene

## 💡 What I learned
This is my first self-made project in Godot. I figured out:
- Movement with `CharacterBody2D`
- Collision detection using `Area2D`
- Signals and groups
- Object spawning with `PackedScene`
- UI and game over states

---

Made in 8 hours without tutorials — just documentation and searching for solutions.
