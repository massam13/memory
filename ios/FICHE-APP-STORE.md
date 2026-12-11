# Pippa : publier sur l'App Store

> **Pas de « Memory »** dans le nom, le sous-titre, les mots-clés, l'icône ni les captures : c'est une marque de Ravensburger (refus Apple 5.2.1 du 11/12/2026). Utiliser « jeu de mémoire », « paires ».

## Ce qui est prêt

- **Projet Xcode** : `ios/MemoryQuiParle.xcodeproj` (app iPhone + iPad, iOS 16 minimum).
- Le jeu est **embarqué dans l'app** et marche **sans internet** : pas de police Google, aucun appel réseau, aucun lien sortant.
- **Le son joue même en mode silencieux.**
- **Micro** pour « Ma voix », avec le texte d'autorisation déjà rédigé.
- **Icône** 1024 × 1024 : `ios/MemoryQuiParle/Assets.xcassets/AppIcon.appiconset/icon-1024.png`.
- **Captures App Store** : `ios/captures-app-store/`, 4 pour l'iPhone 6,9" (1320 × 2868) et 4 pour l'iPad 13" (2064 × 2752).
- **Page de confidentialité** : https://massam13.github.io/memory/confidentialite.html
- Après chaque changement du jeu web, lancer `ios/sync-web.sh` avant de recompiler l'app.

## Ce qu'il te reste à faire (dans l'ordre)

1. **Compte Apple Developer** : 99 $/an sur developer.apple.com/programs. L'inscription en tant que particulier prend de quelques heures à 2 jours.
2. **Dans Xcode** : ouvre `MemoryQuiParle.xcodeproj`, puis clique sur la cible MemoryQuiParle → *Signing & Capabilities*.
   - Choisis ton **Team** (ton compte).
   - Change le **Bundle Identifier** si tu veux (actuellement `com.massam13.memoryquiparle`). Il doit être unique et ne pourra plus changer après la première publication.
3. **App Store Connect** (appstoreconnect.apple.com) → Mes apps → **+ Nouvelle app** : iOS, nom, langue principale Français, le même Bundle ID, et un SKU au choix (ex. `memoryquiparle`).
4. **Envoyer le build** : dans Xcode, choisis la destination *Any iOS Device*, puis **Product → Archive** → *Distribute App* → *App Store Connect* → *Upload*.
5. **Remplir la fiche** avec les textes ci-dessous, ajouter les captures, choisir le build, puis **Soumettre pour vérification**. Compte en général 1 à 3 jours.

## Textes de la fiche

**Nom** (30 caractères max) : Pippa – Cartes qui parlent

**Sous-titre** (30 max) : Chiffres, lettres et syllabes

**Catégorie** : Éducation (secondaire : Jeux → Famille)

**Catégorie Enfants** : oui, tranche **5 ans et moins** ou **6–8 ans**

**Classification d'âge** : 4+ (aucun contenu sensible)

**Mots-clés** (100 max) :
`mémoire,paires,chiffres,lettres,syllabes,maternelle,CP,lecture,compter,enfant,jeu éducatif,sons`

**Texte promotionnel** (170 max) :
Retourne les cartes, écoute, retrouve les paires ! Un jeu tout simple pour apprendre les chiffres, les lettres et les premiers sons de la lecture.

**Description** :
```
Pippa aide les petits à apprendre les chiffres, les lettres et les syllabes en jouant.

DEUX JEUX
• Mémoire : retourne les cartes et retrouve les paires. Chaque carte dit son nom à voix haute.
• Trouve le bon : écoute un chiffre, une lettre ou un son (« ba », « mi »…) et touche la bonne carte parmi 2 à 6 choix.

TROIS THÈMES
• Chiffres de 0 à 20, toujours dans l'ordre pour progresser pas à pas
• Lettres de A à Z, en majuscules, en minuscules ou les deux
• Sons : les syllabes du CP (ma, li, po, tu…), en mode débutant ou complet

UNE VOIX AU CHOIX
• Voix française, anglaise ou espagnole
• Ou ta propre voix : enregistre papa, maman ou mamie, et c'est eux qui parlent pendant le jeu

PENSÉ POUR LES ENFANTS
• Aucune publicité, aucun achat, aucun lien vers l'extérieur
• Fonctionne sans internet
• Aucune donnée collectée : les enregistrements restent sur l'appareil
• De grandes cartes colorées, des animations douces quand on trouve la bonne réponse
• Réglages simples : nombre de cartes, 1 ou 2 joueurs, couleurs
```

**URL de confidentialité** : https://massam13.github.io/memory/confidentialite.html
**URL d'assistance** : https://github.com/massam13/memory

## Confidentialité (questionnaire App Store Connect)

- *Collectez-vous des données ?* → **Non, nous ne collectons pas de données**. Les enregistrements de voix restent sur l'appareil et ne sont pas « collectés » au sens d'Apple.

## Notes pour la vérification Apple (champ « Notes »)

```
Jeu éducatif pour enfants, entièrement hors ligne. Aucun compte, aucun achat, aucune publicité, aucun lien externe.
Le micro est utilisé uniquement dans Réglages > « Enregistrer ma voix », pour qu'un parent enregistre sa voix à la place de la voix du jeu. Les enregistrements restent sur l'appareil.
Pour tester : Réglages > Langue de la voix, ou les onglets Mémoire / Trouve le bon et Chiffres / Lettres / Sons.
```

## Points d'attention

- **Règle 4.2 (fonctionnalité minimale)** : Apple refuse parfois les apps qui ne sont « qu'un site web dans une app ». Ici, le jeu est embarqué, marche hors ligne, utilise le micro et fait sonner l'iPad même en silencieux, donc ça devrait passer. En cas de refus, on peut ajouter des fonctions natives (sons système, retour haptique…).
- **Catégorie Enfants** : elle interdit les liens sortants sans contrôle parental. L'app n'en a aucun, et toute navigation vers l'extérieur est bloquée.
- **Voix (choix fait : on garde les voix Siri)** : les voix françaises et anglaises sont générées avec les voix Siri de macOS. La licence de macOS vise en principe un usage personnel. Si Apple refuse l'app ou te demande de retirer ces voix, il suffira d'enregistrer les sons (« Ma voix ») : je les intègre comme voix par défaut et on renvoie un build.
