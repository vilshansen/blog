---
title: "Account Backup Strategy"
date: 2020-06-20
draft: false
tags: ["backup", "security", "1password", "minimalism"]
summary: "Den nuværende strategi for online-data og backup: keep it simple, stupid."
---

Den nuværende strategi for online-data og backup af disse er *keep it simple, stupid*, eller sagt på en lidt anden måde: *it’s over there* — altså, at det skal være let at finde backuppen, når det er nødvendigt.

Derfor er alle data blevet samlet på én konto, min Google-konto. Jeg har også flere “Big Tech”-konti hos Google, Apple og Microsoft, men alle data er flyttet til Google fra disse konti.

## 1Password og adgang

Adgangen til alle disse konti — være det sig via kodeord eller passkeys — er gemt i 1Password.

Jeg stoler på, at 1Password har styr på backup af mine data, og jeg vurderer, at risikoen for, at jeg ved et uheld får kompromitteret mine 1Password-data ved at opbevare en (u)krypteret sikkerhedskopi, er større end at data går tabt ved, at jeg ikke gør det. Derfor har jeg ingen lokal sikkerhedskopi af de data, jeg har gemt i 1Password.

For at sikre, at jeg altid har adgang til 1Password, og dermed min Google-konto, har jeg printet to kopier af mit 1Password Emergency Kit og opbevaret dem to forskellige fysiske steder. Ingen af de to kopier indeholder mit 1Password-kodeord.

1Password er ikke beskyttet med to-faktor-autentificering, fordi 1Password selv siger, at det ikke er nødvendigt, og fordi det vil gøre mange ting unødigt komplicerede, især i en nødsituation.

## Offline backup via Google Takeout

Jeg laver stadig en sikkerhedskopi af alle data fra Google Takeout og kopierer den til to eksterne harddiske. De eksterne harddiske er ikke krypterede eller beskyttede på anden vis.

Den fysiske sikkerhedskopi er ikke kritisk i forhold til brand eller indbrud, da jeg i disse tilfælde vil kunne tilgå 1Password via min telefon — eller i yderste tilfælde mit Emergency Kit — og derfra logge ind på Google og lave en ny sikkerhedskopi til to nye harddiske.
