# MIDAS Ontology: release notes

Changes between releases of the MIDAS Ontology, newest first.

| Version | Status |
|---|---|
| v2026-12-17 | released |
| v2026-07-23 | previous release |

## v2026-12-17

**Version:** v2026-12-17 · **Previous release:** v2026-07-23
 
This release realigns the MIDAS Ontology with Apollo-SV and OBO practice and prepares it for the new MIDAS Catalog. Most changes are structural: clearer term meanings, reused terms instead of local copies, and every class under BFO. The update and documentation were prepared with the help of Claude.
 
### Important changes for users
 
- **New ontology IRI:** `http://midasnetwork.us/ontology/midas-data.owl`. It replaces `http://midasnetwork.us/datasets/midas-data.owl` (which was not resolving properly).

- **44 external classes removed.** Each has a replacement or a "no term found" entry. All the mapping information is available in [`midas-data-removed-terms.sssom.tsv`](./src/mappings/midas-data-removed-terms.sssom.tsv).

- **13 MIDAS terms made obsolete.** Their IRIs are kept, and no ID is reused:
 
  | Obsolete term | Replaced by | Consider |
  |---|---|---|
  | *topic* (midas2) | — | — (the subject of a resource is now recorded with Dublin Core `dc:subject`) |
  | *digital object type* (midas10) | — | — (the kind of resource is now recorded with Dublin Core `dc:type`) |
  | *modeling method* (midas16) | — | *algorithm* (IAO:0000064) |
  | *land cover / land use* (midas20) | — | *land cover data set* (midas151), *land use data set* (midas152) |
  | *phylogenetics* (midas28) | — | *phylogenetic tree constructor* (APOLLO_SV:00000563), *phylogenetic tree data set* (midas144) |
  | *diagnostic tests* (midas34) | — | *count of diagnostic tests performed in a population* (midas139), *diagnostic test performance data set* (midas148) |
  | *event cancellations* (midas45) | — | *event cancellation control strategy* (midas159), *event cancellation control strategy census* (midas160) |
  | *network modeling* (midas69) | *network model* (APOLLO_SV:00000612) | — |
  | *media* (midas74) | — | *social media outbreak data set* (midas85) |
  | *behavior* (midas79) | — | *individual human behavior data set* (midas131) |
  | *policy adherence* (midas82) | *control strategy compliance* (APOLLO_SV:00000139) | — |
  | *Wildlife Health Interventions* (midas92) | — | *wildlife health control strategy* (midas161), *wildlife health control strategy census* (midas162) |
  | *One Health* (midas103) | — | *One Health* (MESH:D000074823), a SKOS topic |

- Three terms now have an associated data set term. The meaning of the original terms has not changed. They were relabeled and reparented to fit their definitions and the new hierarchy:
 
  | Term | Meaning | Data set term |
  |---|---|---|
  | *contact rate* (midas81) | quality of a population | *contact rate data set* (midas166) |
  | *health heterogeneity* (midas109) | quality of a population | *health heterogeneity data set* (midas169) |
  | *socio-economic impact* (midas43) | process | *socio-economic impact data set* (midas170) |
 
- **Research topics are now a SKOS vocabulary:** the scheme *MIDAS research topics* (midas164), with 80 topics from MeSH, NCIt and MIDAS. Eight MIDAS topics changed from classes to concepts and keep their IRIs: *computational epidemiology*, *outbreak science*, *parasite ecology*, *pathogen evolution*, *phylodynamics*, *science communication*, *decision support systems* and *synthetic populations*.
 

### New content
 
- **71 new MIDAS classes.** Main groups:
  - data sets: intent, sequence, seroprevalence, phylogenetic tree, clinical trial and environment;
  - censuses: health system capacity, inventory, and population censuses stratified by **age, sex, gender, race and ethnicity**;
  - counts, cumulative and incident, of drug treatments, antibody administrations and diagnostic tests;
  - control strategies, software applications, modeling characteristics;
  - *mathematical model*, *phylogenetic model*, *model output uncertainty estimate* and *antimicrobial resistance*.
- **67 new SKOS topics,** for example *Epidemiology*, *Public Health*, *Environment*, *Climate*, *Probability*, *Uncertainty*, *Pathogen*, *Models, Theoretical*, *health system capacity* and *vaccine supply*.
- **Reused external terms,** among others:
  - Apollo-SV control strategies and counts;
  - OGMS *health care encounter*, *outpatient encounter* and *emergency department encounter*;
  - PATO *age*;
  - updated NCBI Taxonomy IDs, for example *Orthoebolavirus*.
 
### Changes to existing terms
 
- **Labels:** 35 MIDAS labels revised, to lower case, singular and with "data set". Abbreviations and slashes are removed, and the one-word labels have an *OBO foundry unique label*.
- **Definitions:** rewritten as genus and differentia. Each term whose meaning was clarified since July has an editor note.
- **Imported terms:**
  - their definitions are back in their source wording;
  - every imported OBO term records its source with `rdfs:isDefinedBy`;
  - MeSH topics cite their MeSH concept as definition source.
- **Hierarchy:**
  - *dynamic model* is now under *mathematical model*;
  - *Disease Vector* is now under *organism*;
  - *sequence collection* is now under *material entity*, following COB;
  - *Foodborne Illness* is under *disease*;
  - *modeling output* is under *predicted data item*;
  - *spotted fever* is under *vector-borne disease*;
  - *phylogenetic model* is under *mathematical model*;
  - listeriosis is no longer classified as vector-borne (a local patch, until MONDO fixes it).

- **External classes removed.** Most have a replacement, except three terms that have a "no term found" entry:
  - "ensemble specification" (OntoDM:000037): this class is defined as "a generalization specification [that] denotes a type of generalization that is produced by a ensemble algorithm", which produces a set of generalizations at its output. It has been removed and the new ontology version contains: "ensemble projection" for data sets and "ensemble software" for software.
  - "immunogen" (CHEBI:60816): the class was already **obsolete** in the previous version (July 2026).
  - "simulation time series" (APOLLO_SV:00000064): in the previous release (July 2026), it was an Apollo-SV class defined as "a time sampled measurement data set [...]". It was previously placed under "statistical model", which was a mistake. The class was removed and the new MIDAS ontology version now contains "modeling output" redefined as "predicted data item that is produced by running a model [...] or a simulated time series" and "time series model" defined as "statistical model that describes how a variable changes over time [...]".
 
### Metadata and quality
 
- **Header:** title, scope statement, license (CC BY 4.0), creator, homepage, contact, issue tracker, prior version and a reuse statement were added or updated.
- **Quality checks:** 
  - the ROBOT report shows no errors. 
  - All annotation properties have labels.

---
*Feedback and term requests: https://github.com/midas-network/midas-data/issues*
 