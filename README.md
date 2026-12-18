# Portfolio · Matias Riedel

Sitio personal: experiencia, proyectos, homelab y contacto.
**En vivo:** https://matiasriedel.anhrcloud.net

*Personal site (Spanish): cloud & DevOps experience, projects and homelab. Plain HTML/CSS/JS, no build step, no trackers.*

## Estructura

```
site/
  index.html            contenido
  assets/css/style.css  estilos (tema oscuro/claro por variables)
  assets/js/theme.js    aplica el tema guardado antes de pintar
  assets/js/main.js     botón de tema, email y año
  assets/img/           foto
  favicon.svg, robots.txt, sitemap.xml
deploy.ps1              publica site/ en CloudPanel
```

Sin dependencias ni compilación: se edita `site/` y se publica.

## Ver en local

```powershell
python -m http.server 8080 -d site
```

## Publicar

`deploy.ps1` empaqueta `site/`, lo sube a la VM de CloudPanel y lo despliega en el sitio estático `matiasriedel.anhrcloud.net`. Necesita la VPN del homelab y los alias SSH `anhr-cp01` y `anhr-core01`.

## Camino de una visita

Visitante → VPS de borde (nftables + WireGuard) → OPNsense → HAProxy (SNI) → CloudPanel (Nginx, Let's Encrypt).

## Licencia

El código (HTML, CSS, JS) es MIT. Los textos y la foto son de Matias Riedel, todos los derechos reservados.
