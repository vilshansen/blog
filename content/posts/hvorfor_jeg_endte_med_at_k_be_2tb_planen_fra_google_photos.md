---
title: "Hvorfor jeg endte med at betale for 2TB plads hos Google"
date: 2026-05-25
draft: false
tags: ["backup", "google-photos", "privacy", "storage"]
summary: "Mine overvejelser igennem processen med at opbevare ca. 300 GB og over 50.000 billeder, hvilke tjenester jeg afprøvede undervejs, og hvorfor jeg i sidste ende valgte Google."
---

> [!TIP]
> *Opdatering 8-jun-2026: Google har introduceret muligheden for at købe 400 GB plads i forbindelse med at Google One er blevet omdøbt til Google AI Plus. Det koster kun 40,- kr pr. måned (eller 400,- pr. år, dvs. 2 mdr. gratis) i stedet for 79,- kr pr. måned (eller 799,- pr. år).*

Jeg har i de sidste par uger prøvet at gentænke, hvordan jeg bedst opbevarer mine digitale filer, herunder både dokumenter og billeder, som i alt fylder cirka 300 GB. Mine primære mål har været bekvemmelighed, datasikkerhed og muligheden for at lave en lokal sikkerhedskopi.

Dette er en gennemgang af mine overvejelser igennem processen, hvilke tjenester jeg har afprøvet undervejs, og hvorfor jeg i sidste ende købte 2 TB planen hos Google Photos over alle andre muligheder.

Jeg har mange (over 50.000) digitale billeder og cirka 10.000 blandede dokumenter og andre filer i mit digitale arkiv, i alt ca. 300 GB data. Billederne er selvsagt uerstattelige, og mange af de andre filer ligeså. At miste nogle af dem vil være smertefuldt, at miste dem alle sammen vil være katastrofalt.

Der er mange måder at miste dem på, men de primære to måder er:

1. Mistet adgangen kontoen, eller
2. Utilsigtet sletning

Strategien for mit digitale arkiv skal derfor tage højde for begge disse scenarier.

Samtidig spiller pris og tillid til udbyderen ind, og endelig kan det også noget at have det hele samlet ét sted, hvorfra der er mulighed for at lave en sikkerhedskopi. Denne sikkerhedskopi kan så gemmes et eller flere steder, både online og offline, fx to kopier gemt på eksterne HDD'er, hvor den ene gemmes hjemme, og den anden udenfor hjemmet.

## Første forsøg: Prisoptimering

Min første tilgang var med henblik på at optimere udgifter. Løsningen skulle med andre ord være så billig som mulig. Derfor afprøvede jeg følgende model:

- Dokumenter (og kun dokumenter) på Google Drive
- Nyeste billeder på Google Photos
- Alt andet på ekstern HDD m. backup til en anden online tjeneste

Af andre online tjenester afprøvede jeg bl.a. [rsync.net](http://rsync.net) og Hetzner Storage Box, fordi jeg hos disse tjenester kunne få cirka 1 TB plads til mellem 30 og 50 kr om måneden.

Upload af data til disse tjenester er dybest set tillidsbaseret, med mindre man krypterer data på ens egen enhed, før man uploader dem. Jeg stoler simpelthen ikke nok på disse tjenester til fx at uploade alle mine dokumenter uden at kryptere dem først. Det kan lyde irrationelt, og det er det måske også, men faktum er, at jeg endte med at kryptere mine dokumenter, før jeg uploadede dem via FileZilla.

Jeg forsøgte mig også med at anvende dedikerede programmer til formålet, `restic` og `borgbackup`, men det fungerede ikke for mig i længden. Problemerne opstår primært i den komplekse opsætning af disse programmer samt den efterfølgende håndtering af krypteringsnøgler. Dertil skal lægges et mental load bestående i at huske at lave en ny sikkerhedskopi jævnligt, sikker opbevaring af de fysiske medier, samt et stykke arbejde i at tjekke disse medier for fejl og udskifte dem over tid.

## Hvorfor jeg til sidst valgte Google

Google tilbyder et abonnement til 79,- kr per måned for 2 TB lagerplads (og noget AI-halløj). Hvis man betaler årligt, falder prisen til 799,- kr per år eller 66,- kr per måned. Det var denne pris, jeg gerne ville undgå at betale. Set i bakspejlet er der ikke langt fra de 30-50 kr Hetzner Storage Box koster og til de 66,- kr Google 2 TB koster, slet ikke når man medregner hvor meget bekvemmelighed man vinder.

Det kan noget at have alle billeder samlet ét sted med en sikkerhedskopi på ekstern HDD. Når jeg siger sikkerhedskopi, mener jeg det i traditionel forstand, ikke en sekundær synkronisering til en anden online tjeneste.

Rent lavpraktisk betyder det, at jeg har fjernet OneDrive-appen fra min telefon og løbende sletter billeder fra iCloud, så den endelige sandhed ligger på Google Photos, og jeg ikke skal slette et billede tre steder, hvis jeg ønsker at slette det.

En af fordelene ved at gemme alting hos Google er, at jeg forholdsvis let kan tage en komplet sikkerhedskopi af alt, hvad jeg har gemt på tværs af Googles tjenester via Google Takeout. Denne sikkerhedskopi (i form af et antal zip-filer) kan efterfølgende kopieres over på mine to eksterne HDD'er.
