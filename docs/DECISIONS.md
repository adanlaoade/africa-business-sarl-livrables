# Décisions et propositions

| Décision | Traitement | Justification |
|---|---|---|
| Devise | FCFA **[PROPOSITION]** ; aucune TVA ni remise ajoutée | L’énoncé ne précise ni devise, ni traitement fiscal, ni remise. |
| Facturation | Une facture unique est créée dans la même transaction logique que la vente | L’énoncé dit qu’une vente donne lieu à une facture ; le stock et la facture doivent suivre la vente validée. |
| Statut de facture | Calculé depuis la somme des paiements, non stocké en doublon | Évite une divergence entre montant reçu et statut. |
| Prix historique | `prix_unitaire_vente` est conservé dans chaque ligne | Un changement de prix catalogue ne doit pas modifier les factures passées. |
| Seuil d’alerte | Colonne nullable, valeurs d’essai fictives | Aucun seuil universel n’est imposé ; les alertes sont réglables par produit. |
| Attributs client / fournisseur | Nom, téléphone, et contact fournisseur **[PROPOSITION]** | L’énoncé ne donne pas de fiche détaillée ; ne conserver que les éléments utiles aux opérations. |
| Gestionnaire de compte | Rôle applicatif de consultation/création du compte client dans la séquence | L’objet est requis par l’énoncé mais ne constitue pas un service supplémentaire. |
| Paiement de la simulation S1 | Paiement client en deux versements | La facture de la vente passe par un paiement partiel puis le solde. |
| Quantité de souris en S1 | Trois souris avec les trois ordinateurs **[PROPOSITION]** | L’énoncé fixe trois ordinateurs mais ne précise pas la quantité de souris. |
| Historique des deux états commerciaux | Le montant total est cumulatif ; le chiffre d’affaires est filtré par période | Les intitulés sont conservés et différenciés par le périmètre temporel. |
| Activités | Trois figures distinctes : approvisionnement, paiement, commande fournisseur | Les flux restent lisibles et les trois processus demandés sont visibles séparément. |
| Composants | Représentation logique ; déploiement physique décrit en tableau | L’énoncé demande les composants et le directeur demande les équipements, sans imposer une architecture serveur précise. |

Les données du jeu d’essai et les coordonnées d’exemple sont explicitement fictives.

