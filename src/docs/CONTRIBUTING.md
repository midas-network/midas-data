# Contributing to the MIDAS Ontology

This page explains the rules editors follow so that the ontology stays consistent and its IRIs stay reliable. The update and documentation were prepared with the help of Claude.

## General principles

1. **Reuse before creating.** Look for the term in an existing ontology first (Apollo-SV, MONDO, NCBI Taxonomy, NCIt, IAO, OBI, OGMS, PATO…), or in MeSH for topics. Create a MIDAS term only when nothing suitable exists.
2. **Everything under BFO.** Every class is placed under BFO *entity*, through COB. Do not add classes outside this hierarchy.
3. **Topics are SKOS concepts.** A subject heading used to classify resources (a discipline, a research field) is a `skos:Concept` in the scheme *MIDAS research topics* (midas164), not a class. A term becomes a class only if MIDAS needs it as a kind of thing, for example in an axiom. A topic can point to such a class with `rdfs:seeAlso`.
4. **A published IRI keeps its meaning.** If what a term means must change, create a new term and make the old one obsolete. If a data set needs its own term, create a new data set term rather than changing the meaning of an existing term, as was done for *contact rate* and *contact rate data set*.

## MIDAS IDs

- **IRIs** have the form `http://w3id.org/midas-metadata/midasN`. Use the next free number, without leading zeros. *midas03* and *midas04* are legacy IDs and keep their form.
- **IDs are never reused,** not even for obsolete terms.
- **Terms are never deleted.** When a term is no longer needed, make it obsolete:
  - set `owl:deprecated` to `true`;
  - prefix its label with "obsolete ";
  - remove its parents and logical axioms;
  - add *term replaced by* (IAO:0100001) when there is one replacement, or *consider* (`oboInOwl:consider`) when there are several or none is exact;
  - add an editor note (IAO:0000116) that explains why.

## Labels

- **One English `rdfs:label` per term,** unique in the ontology.
- **MIDAS labels** are lower case, except proper nouns, and singular: "network model", not "Network Models". Write "data set" in two words.
- **No abbreviations or slashes** in labels. Put abbreviations and older labels in *alternative label* (IAO:0000118) or as synonyms.
- **When a label is ambiguous on its own,** for example a one-word label, add an *OBO foundry unique label* (IAO:0000589).
- **Imported terms keep their source label,** including capitals (for example *Disease Vector*, *Public Health*).

## Definitions

- **Every MIDAS term has a definition** (IAO:0000115), written as genus and differentia: "A ⟨parent⟩ that ⟨what makes it different⟩". For example: "A mathematical model that describes how the properties of a system change over time."
- **Definition source** (IAO:0000119): give it when the text comes from elsewhere. Write "Adapted from …" when you reworded it. For MeSH topics, the source is the MeSH concept ID (for example `MESH:M0007500`), and the definition is the MeSH scope note.
- **Term editor** (IAO:0000117): every MIDAS term has `MIDAS Coordination Center`.
- **Editor notes** (IAO:0000116) record decisions and history, for example a clarification since the last release. Comments (`rdfs:comment`) are for users.

## Imported terms

- **Never edit an imported term's label or definition.** If something is wrong, report it to the source ontology. If MIDAS cannot wait, a local fix is applied as a SPARQL patch in `src/ontology/imports/`, documented in the tracker, until the source is fixed. For example, `remove_listeriosis_vbd.ru` removes listeriosis from vector-borne diseases.
- **To import a term from MONDO, NCBI Taxonomy, NCIt or Apollo-SV,** add its ID to `src/ontology/imports/seed.txt`, in the same format as the other lines, and rebuild that import. If it needs a MIDAS parent, assert the parent in the edit file.
- **For other ontologies,** copy the term into the edit file with its source label and definition unchanged. The build adds `rdfs:isDefinedBy` automatically for OBO terms.

## Removing an external term

If a release removes an external class that was in the previous release, add a row to `midas-data-removed-terms.sssom.tsv`. Use an exact, broad, narrow or close match to its replacement, or `sssom:NoTermFound`, with a short comment for re-tagging catalog records.

## Quality checks and releases

1. **Edit `src/ontology/midas-data-edit.owl`** in Protégé. Use a merge file or a ROBOT SPARQL update for larger changes. Never edit `midas-data.owl` by hand.
2. **Build and check:** run `make midas-data.owl` and `make report`. A release must have **no ROBOT errors**. Review the warnings, which are mostly imported terms without definitions.
3. **For a release:**
   - `versionInfo` and the version IRI use the release date, and `owl:priorVersion` points to the previous release;
   - refresh the SSSOM file header;
   - write the release notes;
   - publish the release on GitHub.

## Editor workflow

1. There are two places where the MIDAS ontology can be updated:
   1. [src/ontology/midas-data-edit.owl](https://github.com/midas-network/midas-data/blob/main/src/ontology/midas-data-edit.owl). This file is manually edited, for example with [Protege](https://protege.stanford.edu/).
   1. [The Apollo SV import file](https://github.com/midas-network/midas-data/blob/main/src/ontology/imports/seed.txt). If you want to import a term from the Apollo SV vocabulary ([github](https://github.com/ApolloDev/apollo-sv), [OLS](https://www.ebi.ac.uk/ols4/ontologies/apollo_sv)), you simply add it to this file. Same for [MONDO](http://purl.obolibrary.org/obo/mondo/mondo-international.owl), [NCBI Taxonomy](http://purl.obolibrary.org/obo/ncbitaxon.owl) and [NCIt](http://purl.obolibrary.org/obo/ncit.owl). 
1. After the editor performed their edit, they usually create a pull request and have it reviewed by another editor.
1. Once the pull request is merged, the [automated GitHub Action](https://github.com/midas-network/midas-data/blob/main/.github/workflows/release.yml) of the Midas Ontology is triggered. This will rebuild the ontology, and its imports automatically.  The resulting ontology file will be written at the top level of this GitHub repository.
1. The update of the ontology will also result in a [tagged release](https://docs.github.com/en/repositories/releasing-projects-on-github/managing-releases-in-a-repository), see for example [this release](https://github.com/midas-network/midas-data/releases/tag/v2023-06-09). _NOTE_: There can be only _one release per day_. If you make more than one edits within a single day, subsequent edits will not result in a new release, and you will have to trigger another release at a future date. All your edits are of course preserved.
1. Even without performing an edit, you can manually run a release by going to the [GitHub Actions Tab](https://github.com/midas-network/midas-data/actions/workflows/release.yml) and clicking on the "Run workflow" button on the right. Make sure the `main` branch is selected, and click `Run workflow` (green button) again. Currently, a full release takes about 90-100 seconds.
1. When a release has failed, you will receive an email. You can head, again, to the [GitHub Actions Tab](https://github.com/midas-network/midas-data/actions/workflows/release.yml) and click on the last failed run of the action (red X). You then click on the failed task (for example, `build` or `Create Release`), and read through the documentation. The most likely reason of failure is that you tried to create a second release after you have already created one, but occasionally, there may be problems with the ontology (such as a logical inconsistency).

References: 
1. [Ontology Development Kit](https://incatools.github.io/ontology-development-kit/)


## Building

The build uses [ROBOT](http://robot.obolibrary.org) and runs from `src/ontology`:

```
make build/robot.jar      # download ROBOT
make midas-data.owl       # build the release from the edit file and the imports
make report               # ROBOT quality report in reports/
make all                  # full build: imports, release, report (optional), copy to the repository root
```

To refresh an import after changing `imports/seed.txt`, delete the import module and rebuild it, for example `rm imports/ncit_import.owl` and then `make midas-data.owl`.


## Questions

Use the [issue tracker](https://github.com/midas-network/midas-data/issues), or write to questions@midasnetwork.us.
