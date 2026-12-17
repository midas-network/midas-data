# MIDAS Ontology

The MIDAS Ontology describes the resources of the [MIDAS](https://midasnetwork.us) (Models of Infectious Disease Agent Study) Catalog. It is not meant to be a general ontology of infectious disease epidemiology. The update and documentation were prepared with the help of Claude.

- **Homepage:** https://midasnetwork.us/ontology/index.html
- **Ontology IRI:** `http://midasnetwork.us/ontology/midas-data.owl`
- **Version IRIs:** `http://midasnetwork.us/ontology/v2026-12-17/midas-data.owl`
- **License:** [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/)
- **Issues and term requests:** https://github.com/midas-network/midas-data/issues
- **Contact:** questions@midasnetwork.us

## Design in brief

- MIDAS follows the OBO Foundry principles as good practice: every class is under BFO *entity*
- Most terms are imported from Apollo-SV, MONDO, NCBI Taxonomy, NCIt, other ontologies. Each imported OBO term records its source with `rdfs:isDefinedBy`.
- Research topics are now included as SKOS concepts, not classes. They form the concept scheme *MIDAS research topics* (midas164), with topics from MeSH, NCIt and MIDAS.
- Term IRIs are never reused or deleted. Terms that are no longer needed are made obsolete, with a replacement or a term to consider.

## Files

| File | Content |
|---|---|
| `midas-data.owl` | The released ontology (OWL, RDF/XML), with its imports merged |
| `src/docs/CONTRIBUTING.md`| Documentation for contribution to the MIDAS Ontology|
| `src/ontology/midas-data-edit.owl` | The edit file. Edit this one, never `midas-data.owl` |
| `src/ontology/imports/` | `seed.txt` (the imported terms), the import modules, and SPARQL patches applied to imports |
| `src/ontology/Makefile` | The build: imports, release, ROBOT report |
| `src/mappings/midas-data-removed-terms.sssom.tsv` | Mappings for external classes removed since the 2026-07-23 release |
| `midas-ontology.xlsx` | A readable export: classes, hierarchy, properties, topics, and the catalog vocabularies |

## Using the ontology

To work on a fixed version, use its version IRI. Term IRIs are permanent, so you can safely store them in your data. If a term you use has been made obsolete, follow its *term replaced by* (IAO:0100001) or *consider* annotation. For external classes that were removed, see the SSSOM file.

## Citing

Please cite the MIDAS Ontology and keep the ontology IRI and the term IRIs when you reuse it:

> MIDAS Coordination Center. *MIDAS Ontology*, version vYYYY-MM-DD. http://midasnetwork.us/ontology/midas-data.owl

## Contributing

Term requests, corrections and questions are welcome on the [issue tracker](https://github.com/midas-network/midas-data/issues). The editing rules are in [CONTRIBUTING.md](./src/docs/CONTRIBUTING.md).
