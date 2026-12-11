# Wortarten-Villa

Lern-App zu Wortarten und Satzgliedern (5 Stufen). Für richtige Zuordnungen gibt es Geld, mit dem die SuS eine eigene 3D-Villa bauen und einrichten.

Spielen: https://jean-mi04.github.io/Wortarten-Villa/

## Klassen-Funktion einrichten (Villen der anderen ansehen)

1. Auf https://supabase.com kostenlos ein Projekt anlegen.
2. **SQL Editor** → New query → Inhalt von `supabase-setup.sql` einfügen → **Run**.
3. **Authentication → Sign In / Providers** → „Allow anonymous sign-ins“ einschalten.
4. **Project Settings → API**: „Project URL“ und den „anon public“ Key kopieren.
5. In `index.html` ganz oben bei `SUPABASE_URL` und `SUPABASE_ANON_KEY` eintragen.

Die SuS tippen dann auf **👥 Klasse**, geben einen Spielnamen (nur Vorname oder Spitzname) und den Klassencode ein, den die Lehrkraft vorgibt (z. B. `5b-sonne`). Jede/r sieht die Villen aller Mitspielenden mit demselben Klassencode. Jede/r kann nur die eigene Villa ändern.

Einträge löschen: Supabase → **Table Editor → villas**.

## Anpassen

Sätze, Übersetzungen, Erklärungen und Shop-Preise stehen oben in `index.html` im Abschnitt „DATEN“.
