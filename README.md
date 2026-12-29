# PushAs for Scoop

[PushAs](https://pushas.leonithaskaj1.workers.dev) lets you use several GitHub
accounts on one Windows computer without switching.

```powershell
scoop bucket add pushas https://github.com/LeonitHaskaj/scoop-pushas
scoop install pushas/pushas
```

Update with `scoop update pushas`. Before uninstalling, use
**Settings › Remove PushAs's config** in the app.

A workflow installs, upgrades and uninstalls PushAs on a clean machine every
day, and moves the bucket to a new release once that works.
