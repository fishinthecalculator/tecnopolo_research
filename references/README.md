# references/ — provenance index

Every downloaded document, its source URL, access date and Wayback snapshot (where one exists).

Legend: `[WB]` = Wayback snapshot exists; `[noWB]` = no snapshot yet (live URL + access date only).

> **Note on `cineca/`:** the ANAC BDNCP bulk CSVs and zips are **not committed** (some exceed
> GitHub's 100 MB limit). They are re-downloadable via the method in [`AGENTS.md`](../AGENTS.md) §9.
> Only the small derived artifact `leonardo_spa_cigs.txt` is committed.

## leonardo-spa/
| Files | Source (live) | Access date | Wayback |
|---|---|---|---|
| [ComLDO_Accordo_Cineca_18_12_2024_ITA.pdf](leonardo-spa/ComLDO_Accordo_Cineca_18_12_2024_ITA.pdf) · [.txt](leonardo-spa/ComLDO_Accordo_Cineca_18_12_2024_ITA.txt) | https://www.leonardo.com/documents/15646808/29520366/ComLDO_Accordo_Cineca_18_12_2024_ITA.pdf | 2026-12-26 | [WB](https://web.archive.org/web/20241218140800/https://www.leonardo.com/documents/15646808/29520366/ComLDO_Accordo_Cineca_18_12_2024_ITA.pdf) |

## tecnopolo-bologna/
| Files | Source (live) | Access date | Wayback |
|---|---|---|---|
| [the-bologna-technopole-presskit.pdf](tecnopolo-bologna/the-bologna-technopole-presskit.pdf) · [.txt](tecnopolo-bologna/the-bologna-technopole-presskit.txt) | https://www.damatecnopolo.it/en/press/press-kit/the-bologna-technopole.pdf | 2026-12-26 | [noWB] |

## eurohpc-ue/
| Files | Source (live) | Access date | Wayback |
|---|---|---|---|
| [Decision66.2025_AccessPolicy_Amend5.pdf](eurohpc-ue/Decision66.2025_AccessPolicy_Amend5.pdf) · [.txt](eurohpc-ue/Decision66.2025_AccessPolicy_Amend5.txt) | https://www.eurohpc-ju.europa.eu/document/download/d14ede78-33a5-4f5f-9627-7ebec1cbc5ee_en | 2026-12-26 | [noWB] |
| [Decision6.2026_WorkProgramme2026_Amend1.pdf](eurohpc-ue/Decision6.2026_WorkProgramme2026_Amend1.pdf) · [.txt](eurohpc-ue/Decision6.2026_WorkProgramme2026_Amend1.txt) | https://www.eurohpc-ju.europa.eu/document/download/e0ff5704-8044-4441-ab2c-7a4363bbd165_en | 2026-12-26 | [WB](https://web.archive.org/web/20260514080119/https://www.eurohpc-ju.europa.eu/document/download/e0ff5704-8044-4441-ab2c-7a4363bbd165_en) |
| [Decision04.2025_LISA_upgrade_Leonardo.pdf](eurohpc-ue/Decision04.2025_LISA_upgrade_Leonardo.pdf) · [.txt](eurohpc-ue/Decision04.2025_LISA_upgrade_Leonardo.txt) | https://www.eurohpc-ju.europa.eu/document/download/19342c1c-7c7a-4c98-8a8d-eec81634c835_en | 2026-12-26 | [noWB] |
| [TED_665048-2024_LISA_result.pdf](eurohpc-ue/TED_665048-2024_LISA_result.pdf) · [.txt](eurohpc-ue/TED_665048-2024_LISA_result.txt) | https://ted.europa.eu/en/notice/665048-2024/pdf | 2026-12-26 | [noWB] |
| [TED_578362-2024_LeonardoUpgrade.pdf](eurohpc-ue/TED_578362-2024_LeonardoUpgrade.pdf) · [.txt](eurohpc-ue/TED_578362-2024_LeonardoUpgrade.txt) | https://ted.europa.eu/en/notice/578362-2024/pdf (insurance "All Risks Elettronica" Leonardo) | 2026-12-26 | [noWB] |
| [EuroHPC_ActivityReport_2025.pdf](eurohpc-ue/EuroHPC_ActivityReport_2025.pdf) · [.txt](eurohpc-ue/EuroHPC_ActivityReport_2025.txt) | https://www.eurohpc-ju.europa.eu/document/download/ebe52d8c-2025-40eb-bf38-d25263adef56_en | 2026-12-26 | [noWB] |

## regione-emilia-romagna/
| Files | Source (live) | Access date | Wayback |
|---|---|---|---|
| [2026-07-13_governance-condivisa-tecnopolo-dama.txt](regione-emilia-romagna/2026-07-13_governance-condivisa-tecnopolo-dama.txt) · [.html (raw)](regione-emilia-romagna/2026-07-13_governance-condivisa-tecnopolo-dama.html) | https://notizie.regione.emilia-romagna.it/comunicati/2026/innovazione-regione-emilia-romagna-comune-e-citta-metropolitana-insieme-per-lo-sviluppo-del-tecnopolo-dama-di-bologna-firmato-laccordo-che-istituisce-una-governance-condivisa-il-presidente-de-pascale-lintelligenza-artificiale-e-i-big-data-sono-una-sfida | 2026-12-26 | [WB](https://web.archive.org/web/20261226213917/https://notizie.regione.emilia-romagna.it/comunicati/2026/innovazione-regione-emilia-romagna-comune-e-citta-metropolitana-insieme-per-lo-sviluppo-del-tecnopolo-dama-di-bologna-firmato-laccordo-che-istituisce-una-governance-condivisa-il-presidente-de-pascale-lintelligenza-artificiale-e-i-big-data-sono-una-sfida) |

## stampa/
| Files | Source (live) | Access date | Wayback |
|---|---|---|---|
| [economiadellospazio-hpc-italia.html](stampa/economiadellospazio-hpc-italia.html) | https://www.economiadellospazio.it/high-performace-computing-italia/ | 2026-12-26 | [noWB] |

## cineca/ — ANAC BDNCP open data (public contracts)
Source portal: https://dati.anticorruzione.it/opendata/ (CKAN API, browser UA). Method in [`AGENTS.md`](../AGENTS.md#9-confirming-direct-contracts-cineca--leonardo-spa) §9.
| Committed | What it is |
|---|---|
| [leonardo_spa_cigs.txt](cineca/leonardo_spa_cigs.txt) | Derived: 107 unique CIGs where Leonardo S.p.A. (CF `00401990585`) is winner ([F18](../FACTS.md#f18--leonardo-spa-cf-00401990585-appears-107-as-a-public-contract-winner-in-anac), [F19](../FACTS.md#f19--no-cinecaleonardo-spa-public-procurement-found-intersection--0)) |
| *(not committed)* `stazioni-appaltanti_csv.csv` | Buyer registry → CINECA CF `00317740371` ([F17](../FACTS.md#f17--cinecas-official-tax-code-from-anac-buyer-registry)) |
| *(not committed)* `20261201-aggiudicatari_csv.csv` | Winners (2026-12 snapshot) |
| *(not committed)* `20261201-aggiudicazioni_csv.csv` | Awards (cig + importo) |
| *(not committed)* `20261101-cig_csv.csv`, `cig_csv_2024_12.csv`, `cig_csv_2025_12.csv` | Tender→buyer (`cf_amministrazione_appaltante`) — intersection with Leonardo CIGs = 0 ([F19](../FACTS.md#f19--no-cinecaleonardo-spa-public-procurement-found-intersection--0)) |

## Online-only sources cited in FACTS.md (not downloaded)
| URL | Wayback |
|---|---|
| EuroHPC JU — IT4LIA AI Factory contract (22/04/2026) | [WB](https://web.archive.org/web/20261207213610/https://www.eurohpc-ju.europa.eu/eurohpc-ju-signs-contract-boost-ai-capabilities-it4lia-ai-factory-2026-04-22_en) |
| MUR — "Ricerca, l'Italia candida Bologna per Frontier AI" (11/05/2026) | [WB](https://web.archive.org/web/20260609082548/https://www.mur.gov.it/it/news/lunedi-11052026/ricerca-litalia-candida-bologna-frontier-ai-polo-ricerca-su-intelligenza) |
| EUR-Lex — Regulation (EU) 2024/1732 | [WB](https://web.archive.org/web/20260307070302/https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX%3A32024R1732) |
| EuroHPC JU — LISA award to Eviden (13/05/2025) | [WB](https://web.archive.org/web/20261201062719/https://www.eurohpc-ju.europa.eu/eurohpc-joint-undertaking-awards-contract-lisa-upgrade-leonardo-supercomputer-2025-05-13_en) |
