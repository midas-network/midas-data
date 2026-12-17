# OBO-05: record the source ontology of every imported OBO term with rdfs:isDefinedBy.
# The source is derived from the term IRI, e.g. obo:OGMS_0000096 -> obo:ogms.owl,
# obo:APOLLO_SV_00000152 -> obo:apollo_sv.owl, obo:NCIT_C14419 -> obo:ncit.owl.
# Existing rdfs:isDefinedBy values are kept. Used in the create_import macro of src/ontology/Makefile.
PREFIX rdfs: <http://www.w3.org/2000/01/rdf-schema#>
PREFIX owl:  <http://www.w3.org/2002/07/owl#>

INSERT { ?s rdfs:isDefinedBy ?src }
WHERE {
  VALUES ?type { owl:Class owl:ObjectProperty owl:AnnotationProperty owl:DatatypeProperty }
  ?s a ?type .
  FILTER (STRSTARTS(STR(?s), "http://purl.obolibrary.org/obo/"))
  FILTER NOT EXISTS { ?s rdfs:isDefinedBy ?existing }
  BIND (STRAFTER(STR(?s), "http://purl.obolibrary.org/obo/") AS ?local)
  FILTER (!CONTAINS(?local, "/"))
  BIND (REPLACE(?local, "_[^_]+$", "") AS ?prefix)
  FILTER (?prefix != ?local)
  BIND (IRI(CONCAT("http://purl.obolibrary.org/obo/", LCASE(?prefix), ".owl")) AS ?src)
}
