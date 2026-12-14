# XTREM NORD — site web

Site responsive personnalisé avec espace équipe et validation avant publication.

## Fichiers
- `index.html` : site public.
- `admin.html` : espace équipe privé.
- `styles.css`, `app.js`, `admin.js` : styles et fonctionnement.
- `supabase.sql` : tables, droits d'accès et stockage des photos.
- `assets/` : logo original fourni et photo de couverture fournie.

## Fonctionnement prévu
Les membres disposant d'un compte peuvent soumettre une actualité, un événement, un projet ou une photo. Toute proposition est enregistrée avec le statut `pending` et n'apparaît pas sur le site public. Un compte ayant le rôle `admin` peut valider ou refuser les propositions depuis `admin.html`.

## Mise en service — nécessite une configuration initiale
1. Créer un projet sur https://supabase.com/.
2. Dans Supabase > SQL Editor, exécuter tout le contenu de `supabase.sql`.
3. Dans Supabase > Project Settings > API, copier `Project URL` et la clé `anon` / publishable.
4. Remplacer les deux valeurs `REMPLACER_...` dans `app.js` et `admin.js`.
5. Dans Supabase > Authentication > Users, créer les comptes des personnes autorisées.
6. Pour chaque administrateur, copier son UUID puis exécuter dans SQL Editor : `insert into public.profiles (id, role) values ('UUID', 'admin');`.
   Pour les membres qui peuvent seulement soumettre, créer le compte puis leur attribuer le rôle `member` avec la même requête.
7. Déployer le dossier sur un hébergeur statique HTTPS (par exemple Netlify ou Cloudflare Pages). Ne jamais mettre une clé `service_role` dans les fichiers du site.
8. Ouvrir `/admin.html` pour se connecter.

## Prévisualisation locale
Ouvrir `index.html` dans un navigateur. Sans configuration Supabase, le site public affiche les contenus de démonstration/états vides et l'espace équipe affiche les étapes de configuration.

## À compléter avant publication
- Vérifier les coordonnées et liens sociaux.
- Ajouter les logos officiels des partenaires si l'association souhaite les afficher.
- Obtenir les autorisations de droit à l'image avant publication des photos identifiables, en particulier celles des mineurs.
- Créer les comptes individuels et limiter les droits aux personnes autorisées.
