# Rosilda - Mapas de Calor

Python data visualization study generating regional heatmaps of higher education institutions in Brazil for 2024 across six major private education groups (Anima, Cogna, Cruzeiro do Sul, Ser Educacional, Vitru, and Yduqs). Built to support Rosilda's thesis at PUCPR ([PUCPR Library Record](https://pergamum-biblioteca.pucpr.br/acervo/380598)).

## 2024 Study Results

Because the underlying 2024 dataset is static, the complete quantitative breakdown and all seven generated regional heatmaps are included directly below.

### Institutions by Educational Group and Brazilian Region (2024)

| Educational Group | Sul | Sudeste | Centro-Oeste | Norte | Nordeste | Total |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| **Anima** | 5 | 14 | 2 | 0 | 8 | **29** |
| **Yduqs** | 3 | 9 | 0 | 5 | 10 | **27** |
| **Ser Educacional** | 2 | 6 | 0 | 8 | 11 | **27** |
| **Cogna** | 4 | 2 | 6 | 1 | 3 | **16** |
| **Cruzeiro do Sul** | 4 | 7 | 1 | 0 | 1 | **13** |
| **Vitru** | 2 | 0 | 0 | 0 | 0 | **2** |
| **Brazil Total (All Groups)** | **20** | **38** | **9** | **14** | **33** | **114** |

### Brazil Overall Heatmap (All 6 Groups Combined)

![Brazil Overall Higher Education Institutions Heatmap (2024)](docs/results/brasil-geral.png)

### Heatmaps by Educational Group

| Anima (29 institutions) | Cogna (16 institutions) |
| :---: | :---: |
| ![Anima Regional Heatmap](docs/results/anima.png) | ![Cogna Regional Heatmap](docs/results/cogna.png) |

| Yduqs (27 institutions) | Ser Educacional (27 institutions) |
| :---: | :---: |
| ![Yduqs Regional Heatmap](docs/results/yduqs.png) | ![Ser Educacional Regional Heatmap](docs/results/ser.png) |

| Cruzeiro do Sul (13 institutions) | Vitru (2 institutions) |
| :---: | :---: |
| ![Cruzeiro do Sul Regional Heatmap](docs/results/cruzeiro-do-sul.png) | ![Vitru Regional Heatmap](docs/results/vitru.png) |

## Architecture

- [`backend/src/shared/mapping/Config.py`](backend/src/shared/mapping/Config.py): Brazil GeoJSON source, 5-region list, and state-to-region mapping.
- [`backend/src/shared/mapping/Geral.py`](backend/src/shared/mapping/Geral.py): Generates the aggregated Brazil heatmap (`.outputs/geral.png`).
- [`backend/src/shared/mapping/Empresas.py`](backend/src/shared/mapping/Empresas.py): Generates per-group heatmaps for each of the 6 educational groups.
- [`backend/src/shared/mapping/Utils.py`](backend/src/shared/mapping/Utils.py): GeoJSON loader, region mapping, and Matplotlib/GeoPandas choropleth renderer.
- [`docs/results/`](docs/results/): Tracked web-optimized PNG outputs from the static 2024 dataset.

## Setup & Usage

Requires Python 3.10+ and [`uv`](https://docs.astral.sh/uv/).

```bash
make install   # Install dependencies via uv sync
make run       # Regenerate all 7 heatmaps into .outputs/
make lint      # Run ruff check and ruff format --check
make format    # Format code with ruff
make test      # Run pytest suite
```

To run tests with the enforced 85% coverage gate:

```bash
uv run pytest -q backend/tests --cov=backend/src --cov-fail-under=85
```

## CI & Automation

- [`.github/workflows/ci.yml`](.github/workflows/ci.yml): runs Ruff lint/format checks, Python syntax checks, and Pytest with coverage on pushes to `main` and pull requests.
- [`.github/dependabot.yml`](.github/dependabot.yml): weekly grouped `uv` and GitHub Actions updates.
