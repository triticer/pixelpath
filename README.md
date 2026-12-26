# PixelPath

**Discover Your Genetic Code of Play**  
Гибрид интерактивного музея видеоигр, образовательной платформы и сообщества исследователей. PixelPath помогает понимать, как устроены игры, изучать их историю и применять знания на практике.

## Запуск локально
...

## Деплой
...

## Структура проекта
...

## Лицензия
...

## Контакт
Автор: Евгений (`@triticer`)

## Документация проекта

Полная карта документов: [docs/README.md](docs/README.md). Инструкции для подключаемых ИИ и coding agents: [AGENTS.md](AGENTS.md).

Ключевые документы:
- [Project Vision](docs/PROJECT_VISION.md)
- [Бизнес-план](docs/BUSINESS_PLAN.md)
- [Архитектура продукта](docs/PRODUCT_ARCHITECTURE.md)
- [Дорожная карта](docs/ROADMAP.md)
- [Game Design](docs/GAME_DESIGN.md)
- [Правила контента](docs/CONTENT_GUIDELINES.md)
- [Журнал решений](docs/DECISIONS.md)
- [Подробный план этапа 0](docs/PHASE_0_PLAN.md)
- [Организация рабочих чатов и взаимодействия ИИ](docs/CHAT_WORKSPACES.md)

## Аккаунты и сохранение прогресса

Регистрация и синхронизация прогресса работают через Supabase Auth и базу данных.

1. Создай проект в [Supabase](https://supabase.com/).
2. Открой SQL Editor и выполни содержимое файла `supabase/schema.sql`. Скрипт создаёт таблицу прогресса, включает Row Level Security и разрешает пользователю работать только со своей записью.
3. В настройках проекта Supabase скопируй Project URL и публичный Publishable key (или legacy anon key).
4. В файле `assets/js/supabase-config.js` замени `YOUR_PROJECT_ID` и `YOUR_SUPABASE_ANON_KEY` на значения своего проекта.
5. В Authentication → URL Configuration добавь адрес опубликованного сайта в Site URL и Redirect URLs. Для локальной разработки добавь адрес локального сервера.
6. В Authentication → Providers → Email настрой подтверждение почты согласно своей политике регистрации.

До настройки Supabase сайт продолжает работать в гостевом режиме: прогресс хранится в браузере. После регистрации локальный прогресс объединяется с облачным. Пароли обрабатываются Supabase Auth и не сохраняются в PixelPath.

**Важно:** в браузерный конфиг можно добавлять только публичный Publishable/anon key. Никогда не публикуй `service_role` key.
