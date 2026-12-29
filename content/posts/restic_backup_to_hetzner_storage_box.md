---
title: "restic backup to Hetzner Storage Box"
date: 2021-02-06
draft: false
tags: ["backup", "restic", "hetzner", "cli"]
summary: "Kort kommando-reference til opsætning, backup, verificering og oprydning med restic mod en Hetzner Storage Box."
---

En kort oversigt over kommandoerne til at sætte `restic` op imod en Hetzner Storage Box over SFTP.

### 0. Setup (én gang)

```bash
mkdir -p $HOME/.config/restic
nano $HOME/.config/restic/password
export RESTIC_PASSWORD_FILE="$HOME/.config/restic/password"
export RESTIC_REPOSITORY="sftp:uXXXXXX@uXXXXXX.your-storagebox.de:23/backups"
```

### 1. Initialiser repository (én gang)

```bash
restic init
```

### 2. Kør første backup

```bash
restic backup /etc \
  --exclude-caches \
  --exclude="*.tmp" \
  --tag initial
```

### 2.1 Følgende backups (sørg for at bruge samme sti til data)

```bash
restic backup /etc \
  --exclude-caches \
  --exclude="*.tmp"
```

### 3. Verificér snapshot og repository

```bash
restic snapshots
restic check
```

### 4. Ryd op

```bash
restic forget --keep-daily 7 --keep-weekly 4 --keep-monthly 6 --prune
```
