# mihomo-lite для macOS на Apple Silicon

Установите [Homebrew](https://brew.sh/), затем выполните в терминале

```sh
brew install fluffystuks/tap/mihomo-lite
vpn tray on
```

В окне «Добро пожаловать» добавьте подписку. При включении VPN может потребоваться пароль администратора. Homebrew устанавливает ядро mihomo вместе с клиентом.

Если вы уже ставили клиент через `install.sh`, проверьте `which -a vpn`. Используйте `"$(brew --prefix)/bin/vpn"`, если первым идёт старый клиент. Не запускайте два экземпляра VPN.

## Обновление

```sh
brew update
brew upgrade mihomo-lite
```

Для версии 1.3.16 обновляйтесь только через Homebrew. После обновления перезапустите трей и повторно включите автозапуск трея и расписание подписки, если они были включены.

## Удаление

Перед удалением выключите VPN и отключите настроенные задания автозапуска и обновления подписок. Затем выполните

```sh
vpn tray off
brew uninstall mihomo-lite
```

Homebrew не удаляет ваш профиль VPN.

[Исходный код и инструкция](https://github.com/fluffystuks/mihomo-lite)
