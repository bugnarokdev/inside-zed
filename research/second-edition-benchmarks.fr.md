# Seconde édition — résultats des benchmarks appariés (12 décembre 2026)

## Traçabilité

- Research head: `ba3e4f92890d76e0a97dffeb05526f2544aa9cc6`; tested PR merge commit: `ae0d50135a2b6e49711703d00619216c4f3f46fb` (parent includes research head).
- Upstream baseline: `2664a0aa1eae5dabf8f8273c03f88d53061ca7dc`; candidate: `53049128656d3c46bf910399794d78b2ae83c10e`.
- [Benchmark run 48940374780](https://github.com/bugnarokdev/inside-zed/actions/runs/48940374780), job 150523612794; artifact 16602705885 (paired-benchmarks-1.zip), 989472 bytes.
- ZIP SHA-256: `5bf1e06f61eb2e56ebd7139415ee5ef6da57b212df5a94b096460c59c1383951` (matches GitHub digest); expiry 2027-03-12 06:13 UTC.
- Intel Xeon 6975P-C, Ubuntu Linux x86_64 KVM guest, CPU affinity 0, rustc/cargo 1.100.0, empty RUSTFLAGS and CARGO_ENCODED_RUSTFLAGS.
- 8 AB/BA pairs, 16 measured invocations, 12,425 samples each, 198,800 total, 11 metric/size combinations.

L'archive téléchargée a été inspectée : effectifs, indices consécutifs, valeurs finies et positives ou nulles pour chaque configuration et exécution. L'artefact brut expire ; conserver une copie locale. Le CSV versionné contient les médianes de chaque processus, pas les mesures individuelles.

## Résultats

| Metric | Lines | Unit | Baseline | Candidate | Paired median % | Min % | Max % |
|---|---:|---|---:|---:|---:|---:|---:|
| fresh_insert | 1000 | us | 9.3285 | 9.2805 | -0.57 | -3.26 | 4.20 |
| fresh_insert | 10000 | us | 16.5505 | 16.7080 | 0.64 | -3.11 | 3.01 |
| fresh_insert | 50000 | us | 23.5875 | 23.5195 | -0.40 | -2.61 | 4.36 |
| fresh_insert | 100000 | us | 24.9595 | 25.0230 | 1.43 | -4.10 | 4.30 |
| fresh_insert | 200000 | us | 33.1810 | 32.8075 | -8.96 | -29.09 | 17.34 |
| prebuilt_insert | 1000 | us | 15.1740 | 15.2230 | 0.15 | -29.84 | 3.50 |
| prebuilt_insert | 50000 | us | 17.2085 | 17.0727 | 0.18 | -2.51 | 10.34 |
| prebuilt_insert | 200000 | us | 18.5322 | 18.6295 | 0.73 | -1.87 | 1.76 |
| append_typing | 100000 | us | 14.6750 | 14.6540 | -0.25 | -0.90 | 1.39 |
| offset_to_point | 100000 | ns | 154.5000 | 154.0000 | -0.95 | -8.88 | 5.23 |
| rope_slice_512b | 100000 | ns | 1356.2500 | 1375.7500 | 1.61 | -4.39 | 8.15 |

Les deux colonnes de latence sont les médianes des huit médianes par processus. La variation est calculée au sein de chaque paire : 100 × (candidate / baseline − 1), puis médiane des huit variations. Une valeur négative indique une latence inférieure. Pour un effectif pair, la médiane conventionnelle moyenne les deux observations centrales ; l'ancien affichage Rust utilisait l'observation centrale supérieure.

Dix configurations sur onze affichent une variation médiane appariée inférieure à 2 % en valeur absolue. L'insertion sur buffer neuf de 200 000 lignes affiche −8,96 %, mais les variations s'étendent de −29,09 % à +17,34 %. Chaque configuration présente des variations des deux signes. Les résultats sont compatibles avec des latences globalement proches sur ces workloads ; ils ne prouvent ni une équivalence statistique ni un gain général.

Les 16 sorties concordent : checksum de recherche 499857184, 28 039 chunks Rope, taille maximale 128 octets, document de 3 588 890 à 3 589 890 octets, annulation en une étape à 300 ms et deux à 0 ns, texte hello restauré.

## Limites

Le graphe de dépendances évolue (suppression du tracing de SumTree, ajout de rustc-hash à gpui_util). Les identités de paquets du lockfile perdent ryu 1.0.23 et serde_json_lenient 0.2.4 sans ajout d'identité. Impossible d'attribuer causalement les écarts à une modification isolée. Runner virtualisé unique, campagne courte, huit paires, bruit potentiel de l'hôte partagé et absence de réplication indépendante. Ces microbenchmarks sans interface graphique ne mesurent ni GPUI, ni rendu, ni latence de saisie de l'éditeur complet, ni mémoire, ni collaboration réseau. Aucun seuil d'équivalence ou test statistique n'avait été préenregistré. Les 198 800 chronométrages ne sont pas autant de répétitions expérimentales indépendantes.

Les preuves historiques restent intactes.
