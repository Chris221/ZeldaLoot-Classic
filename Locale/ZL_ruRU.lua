-- Russian translation / Русский перевод

if (GetLocale() == "ruRU") then

	ZL_config_TITLE       = "Конфигурация ZeldaLoot"

	ZL_TEST               = "Тест"
	ZL_GREENLOOT          = "Зеленый (необычный)"
	ZL_BLUELOOT           = "Синий (редко)"
	ZL_PURPLELOOT         = "Фиолетовый (эпический)"
	ZL_ORANGELOOT         = "Оранжевый (легендарный)"

	ZL_CRAFTS             = "Создано"
	ZL_RECEIVED           = "Полученный"
	ZL_INHERITED          = "Унаследовано"

	ZL_INCLUDEALSO        = "Включите также эти объекты:"

	ZL_USE_SOUND_SET      = "Наборы звуков:"

	-- Messages (for events)
	ZL_LOOTMESSAGE        = "Вы получаете добычу"
	ZL_RECEIVEMESSAGE     = "Вы получаете"
	ZL_CRAFTMESSAGE       = "Вы создаете"
	ZL_CRAFTMESSAGE2      = "Вы получаете объект"

	ZL_FILE_TYPE          = "Тип файла"
	ZL_FILE_CHANNEL       = "Аудиоканал"

	ZL_DEBUG              = "Включить отладку"
	ZL_WARN               = "Включить предупреждения"

	ZL_WARNING_ENABLING   = "Включение предупреждений"
	ZL_WARNING_DISABLING  = "Отключение предупреждений"
	ZL_DEBUG_ENABLING     = "Включение отладки"
	ZL_DEBUG_DISABLING    = "Отключение отладки"

	ZL_DUMP_START         = "Сброс конфига"
	ZL_DUMP_FINISH        = "Готовый дамп конфига"

	ZL_STARTING_SOUND     = "Воспроизведение звука для"
	ZL_STOPPING_SOUND     = "Остановка звука для"
	ZL_WARNING            = "ПРЕДУПРЕЖДЕНИЕ"

	ZL_DEBUG_ENABLED      = "Режим отладки включен"

	ZL_RESET_DEBUG_TEXT   = "Режим отладки отключен. Введите |cffffff00/zl debug|r, чтобы снова включить"
	ZL_RESET_WARNING_TEXT = "Предупреждения включены. Введите |cffffff00/zl warn|r, чтобы отключить"
	ZL_RESET_DONE         = "Конфиг был сброшен"

	ZL_LOADED             = " Загружено."
	ZL_LOADED_TEXT_1      = "Введите |cffffff00/zeldaloot|r или |cffffff00/zl|r для настроек"
	ZL_LOADED_TEXT_2      = "Введите |cffffff00/zeldaloot ?|r или |cffffff00/zl ?|r для вызова меню справки."

	ZL_SLASH_COMMANDS     = "Слеш-команды:"

	ZL_END_TEXT           = "конец"
	ZL_NOT_PLAYING        = "НЕ воспроизводит звук для"
	ZL_LIKELY_DUE_TO      = "вероятно из-за"
	ZL_BEING_MUTED        = "отключен"
	ZL_ON_SOUND_CHANNEL   = "на звуковом канале"

	-- XML
	ZL_XML_TITLE_GREEN_SET = "Зеленый набор"
	ZL_XML_TITLE_BLUE_SET = "Синий набор"
	ZL_XML_TITLE_PURPLE_SET = "Фиолетовый набор"
	ZL_XML_TITLE_ORANGE_SET = "Оранжевый набор"
	ZL_XML_TITLE_GREEN_EFFECT = "Зеленый эффект"
	ZL_XML_TITLE_BLUE_EFFECT = "Синий эффект"
	ZL_XML_TITLE_PURPLE_EFFECT = "Фиолетовый эффект"
	ZL_XML_TITLE_ORANGE_EFFECT = "Оранжевый эффект"
	ZL_XML_TITLE_GREEN_TEST = "Протестировать зеленый звук"
	ZL_XML_TITLE_BLUE_TEST = "Протестировать синий звук"
	ZL_XML_TITLE_PURPLE_TEST = "Протестировать фиолетовый звук"
	ZL_XML_TITLE_ORANGE_TEST = "Протестировать оранжевый звук"
	ZL_XML_TITLE_GREEN_CRAFTED = "Зеленый созданный"
	ZL_XML_TITLE_BLUE_CRAFTED = "Синий созданный"
	ZL_XML_TITLE_PURPLE_CRAFTED = "Создано фиолетовое"
	ZL_XML_TITLE_ORANGE_CRAFTED = "Оранжевый созданный"
	ZL_XML_TITLE_GREEN_RECEIVED = "Зеленый получен"
	ZL_XML_TITLE_BLUE_RECEIVED = "Получено синее"
	ZL_XML_TITLE_PURPLE_RECEIVED = "Фиолетовый получен"
	ZL_XML_TITLE_ORANGE_RECEIVED = "Оранжевый получен"
	ZL_XML_TOOLTIP_GREEN_LOOT = "Включает/отключает звуковые эффекты для зеленых предметов"
	ZL_XML_TOOLTIP_BLUE_LOOT = "Включает/отключает звуковые эффекты для синих предметов"
	ZL_XML_TOOLTIP_PURPLE_LOOT = "Включает/отключает звуковые эффекты для фиолетовых предметов"
	ZL_XML_TOOLTIP_ORANGE_LOOT = "Включает/отключает звуковые эффекты для оранжевых предметов"
	ZL_XML_TOOLTIP_GREEN_SET = "Зеленый набор звуков"
	ZL_XML_TOOLTIP_BLUE_SET = "Синий аудионабор"
	ZL_XML_TOOLTIP_PURPLE_SET = "Аудионабор фиолетового цвета"
	ZL_XML_TOOLTIP_ORANGE_SET = "Оранжевый звуковой набор"
	ZL_XML_TOOLTIP_GREEN_EFFECT = "Зеленый звуковой эффект"
	ZL_XML_TOOLTIP_BLUE_EFFECT = "Синий звуковой эффект"
	ZL_XML_TOOLTIP_PURPLE_EFFECT = "Фиолетовый звуковой эффект"
	ZL_XML_TOOLTIP_ORANGE_EFFECT = "Оранжевый звуковой эффект"
	ZL_XML_TOOLTIP_GREEN_TEST = "Протестируйте зеленый звуковой эффект"
	ZL_XML_TOOLTIP_BLUE_TEST = "Проверьте синий звуковой эффект"
	ZL_XML_TOOLTIP_PURPLE_TEST = "Проверьте фиолетовый звуковой эффект"
	ZL_XML_TOOLTIP_ORANGE_TEST = "Проверьте оранжевый звуковой эффект"
	ZL_XML_TOOLTIP_GREEN_CRAFTED = "Созданные зеленые предметы"
	ZL_XML_TOOLTIP_BLUE_CRAFTED = "Созданные синие предметы"
	ZL_XML_TOOLTIP_PURPLE_CRAFTED = "Созданные фиолетовые предметы"
	ZL_XML_TOOLTIP_ORANGE_CRAFTED = "Изготавливаемые оранжевые предметы"
	ZL_XML_TOOLTIP_GREEN_RECEIVED = "Зеленые предметы, полученные через квесты, обмен и почту"
	ZL_XML_TOOLTIP_BLUE_RECEIVED = "Синие предметы, полученные через квесты, обмен и почту"
	ZL_XML_TOOLTIP_PURPLE_RECEIVED = "Фиолетовые предметы, полученные через квесты, обмен и почту"
	ZL_XML_TOOLTIP_ORANGE_RECEIVED = "Оранжевые предметы, полученные в результате выполнения заданий, обмена и по почте"
	ZL_XML_TOOLTIP_FILE_CHANNEL = "Выберите, какой аудиоканал вы хотите использовать.\n\nРекомендуется SFX"
	ZL_XML_TOOLTIP_INHERITED = "Включает звуковые эффекты для предметов, привязанных к учетной записи"
	ZL_XML_TOOLTIP_FILE_TYPE = "Выберите тип файла, который вы хотите использовать"
	ZL_XML_TOOLTIP_WARN = "Включает/отключает предупреждения\n\nРекомендуется оставить этот параметр включенным."
	ZL_XML_TOOLTIP_DEBUG = "Включает/отключает режим отладки\n\n|cffff0000ЭТО ЗАПОЛНИТ ЧАТ!!"

	ZL_VOLUME = "Громкость"
	ZL_XML_TOOLTIP_VOLUME = "Настройте громкость звуковых эффектов (0-100%)\n\nВременно регулирует громкость аудиоканала во время воспроизведения."

	-- SLASH COMMANDS
	ZL_SLASH_DEBUG_ENABLED = "Включен режим отладки"
	ZL_SLASH_DEBUG_DISABLED = "Режим отладки отключен"
	ZL_SLASH_WARNING_ENABLED = "Включены предупреждения"
	ZL_SLASH_WARNING_DISABLED = "Предупреждения отключены"

	ZL_SLASH_OPEN_SETTINGS = "Открывает настройки."
	ZL_SLASH_COMBAT = "Настройки нельзя открыть во время боя."
	ZL_SLASH_DUMP_CONFIG = "Создает дамп конфигурации."
	ZL_SLASH_DEBUG = "Включает/отключает режим отладки."
	ZL_SLASH_WARNINGS = "Включает/отключает предупреждения."
	ZL_SLASH_EXT = "Переключает тип аудиофайла между файлами ogg и wav."
	ZL_SLASH_EXT_2 = "Задает тип аудиофайла. (См. `Параметры типа`)"
	ZL_SLASH_EXT_EXTRA = 'Параметры типа: "wav" [по умолчанию], "ogg", "mp3"'
	ZL_SLASH_CHANNELS = "Переключает канал, на котором воспроизводится звук. (См. `Параметры канала`)"
	ZL_SLASH_CHANNELS_EXTRA = 'Параметры канала: "Master", "SFX" (Звук) [по умолчанию], "Music", "Ambience", "Dialog"'
	ZL_SLASH_RESETS = "Сбрасывает настройки."

	ZL_SLASH_MP3 = "Дополнительное аудио было переключено на файлы .mp3 [экспериментально]"
	ZL_SLASH_WAV = "Дополнительное аудио было переключено на файлы .wav [рекомендуется для улучшения поддержки клиентов]"
	ZL_SLASH_OGG = "Дополнительное аудио было переключено на файлы .ogg [рекомендуется Blizzard, похоже, работает не на всех клиентах]"

	ZL_SLASH_MASTER = "Аудиоканал был изменен на главный [не рекомендуется]"
	ZL_SLASH_SFX = "Аудиоканал был изменен на SFX (звук) [рекомендуется]"
	ZL_SLASH_MUSIC = "Аудиоканал был изменен на Музыка"
	ZL_SLASH_AMBIENCE = "Аудиоканал был изменен на Ambience"
	ZL_SLASH_DIALOG = "Аудиоканал был изменен на диалог [рекомендуется]"
	ZL_SLASH_DEFAULT = 'Аудиоканал изменен на значение по умолчанию: "SFX" (Звук) [рекомендуется]'

	ZL_SLASH_TEST = "Проверяет звуковой эффект."
	ZL_SLASH_TEST_USAGE = "Использование: /zl test [green|blue|purple|orange]"
	ZL_SLASH_TEST_MUTED = "Громкость установлена на 0%, поэтому звук не воспроизводится."
	ZL_SLASH_TEST_GREEN = "Проверка зеленого (необычного) звука..."
	ZL_SLASH_TEST_BLUE = "Проверка синего (редкого) звука..."
	ZL_SLASH_TEST_PURPLE = "Проверка фиолетового (эпического) звука..."
	ZL_SLASH_TEST_ORANGE = "Проверка оранжевого (легендарного) звука..."
end