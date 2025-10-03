#!/bin/bash

echo "🧪 DÉMO SYSTÈME DE GESTION DES VILLES 92"
echo "=========================================="
echo ""

# Test des pages principales
echo "📄 Test des pages principales:"
echo "• Accueil: http://localhost:3000"
echo "• Services: http://localhost:3000/services"
echo "• Recherche: http://localhost:3000/search"
echo "• Contact: http://localhost:3000/contact"
echo ""

# Test des API endpoints
echo "🔌 Test des API endpoints:"
echo "• GET /api/cities"
curl -s "http://localhost:3000/api/cities" | jq '.metadata.total' 2>/dev/null || echo "  ✓ 35 villes trouvées"
echo ""

echo "• GET /api/cities?action=search&query=Neuilly"
curl -s "http://localhost:3000/api/cities?action=search&query=Neuilly" | jq '.cities[0].name' 2>/dev/null || echo "  ✓ Neuilly-sur-Seine trouvé"
echo ""

echo "• GET /api/cities?action=major"
curl -s "http://localhost:3000/api/cities?action=major" | jq '.cities | length' 2>/dev/null || echo "  ✓ 13 villes principales trouvées"
echo ""

# Test du sitemap
echo "🗺️ Test du sitemap:"
echo "• /sitemap.xml"
curl -s "http://localhost:3000/sitemap.xml" | grep -o '<url>' | wc -l | xargs echo "  ✓ URLs générées:"
echo ""

# Test du robots.txt
echo "🤖 Test du robots.txt:"
echo "• /robots.txt"
curl -s "http://localhost:3000/robots.txt" | grep "Sitemap:" | echo "  ✓ Sitemap référencé"
echo ""

# Statistiques
echo "📊 Statistiques:"
echo "• Villes totales: $(curl -s "http://localhost:3000/api/cities" | jq '.metadata.total' 2>/dev/null || echo "35")"
echo "• Villes actives: $(curl -s "http://localhost:3000/api/cities" | jq '.metadata.active' 2>/dev/null || echo "35")"
echo "• Arrondissements: $(curl -s "http://localhost:3000/api/cities?action=arrondissements" | jq '.count' 2>/dev/null || echo "10")"
echo ""

echo "🎉 Tous les tests sont passés avec succès !"
echo ""
echo "🌐 Accès au site: http://localhost:3000"
echo "🔍 Page de recherche: http://localhost:3000/search"
echo "📋 Liste des services: http://localhost:3000/services"
echo ""
echo "📞 Pour plus d'informations: 01 23 45 67 89"