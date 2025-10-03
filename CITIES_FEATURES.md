# 🏙️ Système de Gestion des Villes des Hauts-de-Seine (92)

## 📋 Vue d'ensemble

Un système complet et évolutif pour gérer toutes les communes du département des Hauts-de-Seine (92), avec des fonctionnalités avancées de recherche, filtrage et gestion.

## 🌟 Fonctionnalités Principales

### 1. 📊 Base de Données Complète
- **35+ communes** du département des Hauts-de-Seine
- Informations détaillées : nom, code postal, arrondissement, population
- Système de priorité (1-5) pour classer les villes
- Statut actif/inactif pour gérer les zones de service

### 2. 🔍 Recherche Avancée
- Recherche par nom de ville ou code postal
- Filtrage par arrondissement
- Filtrage par priorité
- Filtrage par population (avec slider)
- Support de préfixe de code postal

### 3. 🎛️ Gestion Dynamique
- API RESTful pour la gestion des villes
- Activation/désactivation de villes
- Modification des priorités
- Opérations batch (activer/désactiver multiple)
- Statistiques en temps réel

### 4. 🌐 Interface Utilisateur
- Composant `CityManager` réutilisable
- Interface responsive et moderne
- Badges de priorité colorés
- Sélection multiple avec checkboxes
- Intégration avec le formulaire de contact

## 📁 Structure des Fichiers

```
src/
├── data/
│   └── cities.ts                    # Base de données des villes
├── components/
│   └── CityManager.tsx             # Composant de gestion des villes
├── app/
│   ├── api/cities/
│   │   └── route.ts                # API RESTful
│   ├── search/
│   │   └── page.tsx                # Page de recherche avancée
│   ├── services/
│   │   └── page.tsx                # Page des services avec villes
│   └── sitemap.xml/
│       └── route.ts                # Sitemap dynamique
└── public/
    └── robots.txt                  # Robots.txt optimisé
```

## 🚀 Utilisation

### Composant CityManager

```tsx
import CityManager from '@/components/CityManager';

// Utilisation basique
<CityManager />

// Avec sélection de ville
<CityManager 
  onCitySelect={(city) => {
    // Rediriger vers le contact avec la ville pré-sélectionnée
    window.location.href = `/contact?city=${encodeURIComponent(city.name)}`;
  }}
/>

// Mode administration
<CityManager 
  showManagement={true}
  onCitySelect={handleCitySelect}
/>
```

### API Endpoints

#### GET /api/cities
- Récupérer toutes les villes
- Support des paramètres de recherche et filtrage

```javascript
// Exemples d'utilisation
GET /api/cities                          // Toutes les villes
GET /api/cities?action=search&query=Neuilly  // Recherche par nom
GET /api/cities?action=major             // Villes principales
GET /api/cities?action=arrondissements   // Liste des arrondissements
GET /api/cities?postalCode=92            // Filtre par code postal
```

#### POST /api/cities
- Gestion des villes (activer/désactiver, priorité)

```javascript
// Exemples d'opérations
POST /api/cities
{
  "action": "toggle",
  "cityId": "92-001"
}

POST /api/cities
{
  "action": "update-priority",
  "cityId": "92-001",
  "priority": 1
}
```

## 🎯 Priorités des Villes

### Niveau 1 (Principal) - Rouge
- Boulogne-Billancourt
- Issy-les-Moulineaux
- Neuilly-sur-Seine
- Courbevoie
- Levallois-Perret
- Nanterre

### Niveau 2 (Important) - Orange
- Asnières-sur-Seine
- Clichy
- Colombes
- Rueil-Malmaison
- Suresnes
- Antony
- Montrouge

### Niveau 3-5 (Moyen à Autre) - Jaune/Vert/Bleu
- Autres communes du département

## 🔍 Fonctionnalités de Recherche

### Types de Recherche
1. **Recherche par nom** : "Neuilly" → Neuilly-sur-Seine
2. **Recherche par code postal** : "92200" → Neuilly-sur-Seine
3. **Recherche par préfixe** : "92" → toutes les villes 92xxx
4. **Filtre par arrondissement** : Boulogne-Billancourt, Nanterre, Antony
5. **Filtre par population** : slider 0-200 000 habitants
6. **Filtre par priorité** : 1 (Principal) à 5 (Autre)

### Composants de Recherche
- Champ de recherche avec autocomplete
- Filtres latéraux responsive
- Badges de priorité
- Sélection multiple
- Tri automatique par priorité puis alphabétique

## 📈 SEO Optimisé

### Metadata Optimisés
- Titres riches en mots-clés
- Descriptions détaillées
- Keywords pour chaque ville principale

### Sitemap Dynamique
- URL pour chaque ville
- URL pour chaque code postal
- URL pour chaque arrondissement
- Priorités et fréquences de mise à jour

### Robots.txt
- Autorisation des pages importantes
- Blocage des bots indésirables
- Sitemap référencé

## 🎨 Interface Utilisateur

### Design Responsive
- Mobile-first design
- Grille adaptative
- Filtres collapsibles sur mobile
- Touch-friendly buttons

### Accessibilité
- Balisage sémantique
- ARIA labels
- Navigation clavier
- Contrast ratio optimal

### Interactions
- Hover effects
- Loading states
- Smooth transitions
- Toast notifications

## 📊 Statistiques et Monitoring

### Métriques Disponibles
- Nombre total de villes
- Villes actives/inactives
- Répartition par priorité
- Couverture par arrondissement

### API Stats
```javascript
GET /api/cities?action=stats
{
  "total": 35,
  "active": 35,
  "inactive": 0,
  "byPriority": {
    "1": 6,
    "2": 7,
    "3": 10,
    "4": 8,
    "5": 4
  }
}
```

## 🔄 Gestion des États

### État des Villes
- `isActive`: true/false pour les zones de service
- `priority`: 1-5 pour l'importance
- `population`: nombre d'habitants
- `arrondissement`: division administrative

### Opérations Batch
- Activation multiple de villes
- Désactivation multiple
- Mise à jour de priorités en lot
- Export des données

## 🚀 Évolutivité

### Extensibilité
- Ajout facile de nouvelles villes
- Support d'autres départements
- Nouveaux critères de filtrage
- Extensions API personnalisées

### Performance
- Pagination côté serveur
- Caching des requêtes
- Optimisation des images
- Lazy loading

## 📱 Navigation

### Intégration Site
- Lien "Villes" dans la navigation principale
- Breadcrumbs pour la hiérarchie
- Retour facile aux autres pages
- Partage des URLs de recherche

### URLs Propres
- `/search` - Page de recherche
- `/services` - Services avec gestion des villes
- `/contact?city=NomVille` - Contact avec pré-sélection

## 🎯 Cas d'Utilisation

### Pour les Clients
1. Trouver rapidement sa ville
2. Vérifier la disponibilité du service
3. Obtenir un devis personnalisé
4. Contacter avec pré-sélection

### Pour l'Administration
1. Gérer les zones de service
2. Mettre à jour les priorités
3. Surveiller les statistiques
4. Exporter les données

### Pour le Marketing
1. Campagnes par ville
2. Analyse de couverture
3. Optimisation SEO locale
4. Rapports de performance

---

## 📞 Support

Pour toute question ou suggestion concernant le système de gestion des villes :
- 📧 Email : contact@nettoyage-paris.fr
- 📞 Téléphone : 01 23 45 67 89
- 🌐 Site : https://nettoyage-paris.fr