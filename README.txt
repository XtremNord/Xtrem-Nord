XTREM NORD – Site web (première version fonctionnelle)

Contenu :
- index.html : site public + connexion + propositions + modération admin
- logo-original.jpg : logo fourni, conservé sans retouche

Configuration Supabase déjà renseignée dans index.html :
- URL du projet
- Clé publishable

IMPORTANT AVANT MISE EN LIGNE :
1. Dans Supabase > Project Settings > Data API, activer l'accès API au schéma public (ou exposer les tables nécessaires).
2. La table content et profiles doivent rester protégées par RLS.
3. Créer le compte responsable via le formulaire du site, puis confirmer l'e-mail.
4. Dans Supabase > Authentication > Users, récupérer l'UUID du compte responsable.
5. Dans SQL Editor, exécuter :
   update public.profiles set role = 'admin' where id = 'UUID_DU_COMPTE';
   en remplaçant UUID_DU_COMPTE par l'UUID réel.
6. Ajouter une policy de stockage pour permettre aux membres connectés d'envoyer leurs propres photos :
   create policy "Members can upload own content images"
   on storage.objects for insert to authenticated
   with check (bucket_id = 'content-images' and (storage.foldername(name))[1] = (select auth.uid())::text);
   La policy admin déjà installée reste en place.
7. Configurer les URL autorisées dans Authentication > URL Configuration après choix de l'hébergeur.

Le site est une première version : les dates affichées viennent des publications, pas d'un agenda externe. La photo de bannière est une image temporaire et devra être remplacée par la photo locale choisie par l'association.
Ne jamais mettre une clé sb_secret_ dans ce fichier ni dans le navigateur.
