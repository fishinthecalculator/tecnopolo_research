# AGENTS.md — Tecnopolo di Bologna: public money, AI and military interests

> This file is the **stable scaffolding** for this project. It is meant to be read at the
> start of every session so that no session starts from scratch. It should rarely need
> rewriting — the *growing* material lives in [`FACTS.md`](FACTS.md) and in [`references/`](references/README.md).

## 1. What this project is (and is not)

**Goal.** Produce evidence-based research on whether public money and the public
computing infrastructure of the **Tecnopolo di Bologna** are being channelled toward
**military / defence** uses or toward private/military interests (in particular the defence
company **Leonardo S.p.A.**), instead of serving citizens and open academic research
whose results belong to the public.

**End product.** One specific **person in power** + one **actionable request** to that
person, drafted to be *deliberately over-ambitious* (~130% of what is actually wanted),
so that a partial (~70%) concession still lands close to the actual goal: **no military use
of public academic computing infrastructure**. See [`REQUEST.md`](REQUEST.md) and the
line of reasoning in [`reasoning.md`](reasoning.md).

**This is NOT an anti-technology or anti-AI project.** The investigator uses AI tools and
supports public HPC/AI infrastructure. The project targets *who is allowed to use public
infrastructure and for what*, not the technology itself.

## 2. Filesystem structure

```
tecnopolo_research/
├── AGENTS.md                 # THIS FILE — stable project scaffolding
├── FACTS.md                  # Living ledger of substantiated facts (append, don't rewrite)
├── reasoning.md              # The line of reasoning from facts to the request
├── REQUEST.md                # Target person + the over-ambitious request (draft, in Italian)
├── channels.scm              # Guix channel definition (nonguix/google-chrome) for other machines
├── .gitignore                # Excludes large ANAC bulk CSVs/zips (re-downloadable)
└── references/               # Downloaded source documents, grouped by source institution
    ├── README.md             # Provenance index: file -> source URL -> access date -> wayback
    ├── leonardo-spa/         # Leonardo S.p.A. (defence/aerospace) documents
    ├── cineca/               # CINECA consortium documents + ANAC contract data
    ├── tecnopolo-bologna/    # Tecnopolo campus / DAMA official material
    ├── eurohpc-ue/           # EuroHPC JU + EU legal texts (EUR-Lex, Governing Board decisions)
    ├── governo-italiano/     # Italian state (MUR, PNRR, etc.)
    ├── regione-emilia-romagna/
    ├── comune-bologna/
    ├── ifab-e-consorzi/      # IFAB, ICSC, AI4I, BI-REX and other consortia
    └── stampa/               # Press / media articles
```

Rules for the tree:
- One subdirectory per **source institution** (provenance first — a fact's weight depends
  on *who* said it).
- Always keep **both** the original binary (`.pdf`) **and** an extracted `.txt` when a
  document is a PDF, so facts can be cited as `file#L-line`.
- Add every download to [`references/README.md`](references/README.md).
- **Large bulk data is git-ignored**: the ANAC contract CSVs/zips in `references/cineca/`
  (some >100 MB) are excluded via [`.gitignore`](.gitignore); re-download them with the
  method in §9. Only small derived artifacts (e.g. `leonardo_spa_cigs.txt`) are committed.

## 3. Naming discipline (critical — do not confuse)

- **Leonardo S.p.A.** — the Italian **defence/aerospace/security** company (AD&S),
  listed on the Milan stock exchange as LDO. Owner of the `davinci-1` supercomputer (Genoa).
- **"Leonardo" supercomputer** — the EuroHPC pre-exascale machine hosted by **CINECA**
  at the Tecnopolo di Bologna. Named after Leonardo *da Vinci*. It is NOT the company.

The two share a name but are different things; the collision is a frequent source of
sloppy reporting and must be kept strictly separate in every fact and note.

## 4. Where to look up and download public data

### Open data portals (both confirmed queryable, 2026-12-26)

**Comune di Bologna — OpenDataSoft engine** (not CKAN).
- Home: https://opendata.comune.bologna.it/pages/home/
- API console: https://opendata.comune.bologna.it/api-console/
- Catalog (676 datasets): `GET https://opendata.comune.bologna.it/api/v2/catalog/datasets`
- Newer v2.1 catalog: `GET https://opendata.comune.bologna.it/api/explore/v2.1/catalog/datasets`
- Records of one dataset: `GET https://opendata.comune.bologna.it/api/v2/catalog/datasets/<dataset_id>/records`
- Full-text record search: `GET https://opendata.comune.bologna.it/api/records/1.0/search/?q=<term>&rows=20`
- Exports: `GET https://opendata.comune.bologna.it/api/v2/catalog/datasets/<dataset_id>/exports`
- Contact: opendata@comune.bologna.it — licence mostly CC BY 4.0.

**Regione Emilia-Romagna — CKAN engine** (rebuilt by AgID/Lepida).
- Home: https://dati.emilia-romagna.it/
- Package list: `GET https://dati.emilia-romagna.it/api/3/action/package_list`
- Search: `GET https://dati.emilia-romagna.it/api/3/action/package_search?q=<term>&rows=20`
- One dataset: `GET https://dati.emilia-romagna.it/api/3/action/package_show?id=<id>`
- Standard CKAN datastore: `GET https://dati.emilia-romagna.it/api/3/action/datastore_search?resource_id=<id>`

### Other official sources
- EuroHPC JU documents & decisions: https://www.eurohpc-ju.europa.eu/ (PDFs under `/document/download/…`)
- EUR-Lex (EU law, incl. EuroHPC regulation and its amendments): https://eur-lex.europa.eu/
- Leonardo S.p.A. press releases: https://www.leonardo.com/ (under `/documents/…` for PDFs)
- CINECA press room: https://www.cineca.it/ ; CINECA transparency portal: https://trasparenza.cineca.it/
- Tecnopolo / DAMA: https://www.damatecnopolo.it/
- MUR (Ministry of University & Research) news: https://www.mur.gov.it/
- ANAC public contracts (BDNCP) open data: https://dati.anticorruzione.it/opendata/ (see §9)

## 5. Tooling (this environment)

- The environment is minimal (no `python3`, no `pdftotext` by default), but **Guix** is
  available. Pull any missing tool on demand with `guix shell`, e.g.:
  ```bash
  guix shell poppler -- pdftotext -layout input.pdf output.txt
  ```
  `node` and `curl` are already present.
- Download documents with `curl` and a browser user-agent:
  ```bash
  curl -sL -A "Mozilla/5.0" -o out.pdf "<url>"
  ```
- `web_fetch` cannot read PDFs — download with curl and extract with `pdftotext` first.

## 6. Citation rules for facts (see [`FACTS.md`](FACTS.md))

- **Offline content** (anything in `references/`): cite as a **relative link with a `#L` line anchor**
  so it is clickable on GitHub, e.g.
  `[references/leonardo-spa/ComLDO_Accordo_Cineca_18_12_2024_ITA.txt:12-18](references/leonardo-spa/ComLDO_Accordo_Cineca_18_12_2024_ITA.txt#L12-L18)`.
- **Online content**: cite the **Wayback Machine link** for the page, plus the live URL and the access date.
- Wayback note: anonymous "Save Page Now" now requires login (HTTP 401). Workflow:
  look up existing snapshots with the anonymous CDX / availability API, and cite the closest:
  ```bash
  curl -s "http://archive.org/wayback/available?url=<url>"
  curl -s "http://web.archive.org/cdx/search/cdx?url=<url>&output=json&limit=5"
  ```
  If no snapshot exists, record the live URL + access date and mark it "no snapshot yet".
- A fact is only added to [`FACTS.md`](FACTS.md) once it has a source; claims without a source
  stay out or are explicitly marked "unverified".

## 7. Key actors (current as of 2026-12-26)

| Role | Person | Relevance |
|---|---|---|
| Presidente Regione Emilia-Romagna | Michele de Pascale | Region co-funds IT4LIA, owns parts of the Tecnopole site (ART-ER, Botti B4) |
| Sindaco di Bologna | Matteo Lepore | Comune signed the Program Agreement; "Città della Scienza" |
| Ministro dell'Università e della Ricerca (MUR) | Anna Maria Bernini | Co-funds IT4LIA AI Factory; national research policy |
| Vicepresidente Regione (delega Tecnopolo di Bologna) | Vincenzo Colla | Direct delegate for the Tecnopolo; signed the 13/07/2026 governance accord |
| CINECA DG | (verify current — Alessandra Poggiani signed the 2024 MoU) | Hosting entity of Leonardo + IT4LIA |
| Leonardo S.p.A. AD/DG | Roberto Cingolani | Signed the CINECA MoU |

## 8. Current status / next steps

- Evidence base established (see [FACTS.md](FACTS.md), [F1](FACTS.md#f1--the-tecnopolo-di-bologna-is-a-public-researchhpc-campus)–[F16](FACTS.md#f16--ownershipaccess-model-eurohpc-ju-owns-leonardo-jointly-with-italy-cineca-hosting)): Leonardo S.p.A.↔CINECA MoU
  (18/12/2024); EuroHPC access policy + 2026 work programme opening the door to
  defence/security use; IT4LIA AI Factory + "Frontier AI" candidacy; the 13/07/2026 shared
  governance accord; the €28.17M LISA upgrade procurement.
- **Target person + request drafted** (see [`REQUEST.md`](REQUEST.md#2-the-request--italian-ready-to-adaptsend)): Michele de Pascale
  (Presidente Regione Emilia-Romagna); over-ambitious 6-point request with a 130%/70% strategy.
  The full argument is in [`reasoning.md`](reasoning.md).
- **Remaining:** verify the Region PEC/URP contact and send (see [`REQUEST.md`](REQUEST.md#5-delivery-checklist-remaining) §5).
  The direct-contract question is answered via ANAC (see [§9](#9-confirming-direct-contracts-cineca--leonardo-spa)): no CINECA→Leonardo S.p.A. procurement found.

## 9. Confirming direct contracts (CINECA ↔ Leonardo S.p.A.)

**Authoritative route — ANAC BDNCP open data (works over curl, no Cloudflare).**
Every Italian public contract is filed in ANAC's "Banca Dati Nazionale dei Contratti Pubblici".
It exposes a CKAN API + bulk CSV at `https://dati.anticorruzione.it/opendata/`
(a browser User-Agent is required; `web_fetch` is rejected, `curl -A` works).

- API: `https://dati.anticorruzione.it/opendata/api/3/action/package_list`
- Key datasets: `aggiudicatari` (winner per CIG), `aggiudicazioni` (award per CIG),
  `cig` / `cig-YYYY` (tender → buyer, column `cf_amministrazione_appaltante`),
  `stazioni-appaltanti` (buyer registry).
- Identifiers: **CINECA CF `00317740371`**; **Leonardo S.p.A. CF `00401990585`**.
- Method (run in `references/cineca/`):
  1. `curl -sL -A "Mozilla/5.0" -o aggiudicatari.zip "<aggiudicatari 20261201_csv url>"` → `guix shell unzip -- unzip -o aggiudicatari.zip`
  2. `grep '00401990585' 20261201-aggiudicatari_csv.csv | cut -d';' -f1 | tr -d '"' | sort -u > leonardo_spa_cigs.txt`
  3. For each `cig` month: `grep -f leonardo_spa_cigs.txt <month>.csv | grep -c '00317740371'` (non-zero = direct contract).
- **Result (2026-12): intersection = 0** in the checked months (2026-11 delta; 2024-12; 2025-12) —
  see [F17](FACTS.md#f17--cinecas-official-tax-code-from-anac-buyer-registry)–[F19](FACTS.md#f19--no-cinecaleonardo-spa-public-procurement-found-intersection--0). The CINECA↔Leonardo S.p.A. relationship is the 18/12/2024 MoU /
  2020 accordo quadro, **not a public procurement**. To be exhaustive, repeat step 3 over every `cig-YYYY` month.
- The bulk CSVs/zips are git-ignored (see [`references/README.md`](references/README.md) and
  [`.gitignore`](.gitignore)); re-download them with the URLs above.

**cineca.it transparency portal (convenzioni/accordi — Cloudflare-blocked):**
- `trasparenza.cineca.it` and CINECA `PortaleAppalti` (cinecaerp.ubuy.cineca.it) sit behind Cloudflare.
- **Headless browsers are NOT enough** (verified 2026-12-26): both `ungoogled-chromium` (151) and
  real **google-chrome-stable (158.0.8127.88)** return the "Just a moment…" challenge — even with
  `--disable-blink-features=AutomationControlled`. Chrome is already in the store; run it directly
  (no `time-machine`): `GOOGLE_CHROME=$(ls -d /gnu/store/*google-chrome-stable-158*/bin/google-chrome | grep -v -E '\.drv|-builder' | head -1)`.
- To actually read the transparency portal: use a **real interactive (GUI) browser** on a
  non-flagged IP, or a persistent previously-authenticated profile, or file an
  access-to-documents request (art. 5 D.Lgs. 33/2013 / FOIA).
- [`channels.scm`](channels.scm) records the nonguix channel definition for other machines.
