# Seven-pair locating transversals by fixed-core collision symmetry

Agent35, 2026-12-07. New finite computational companion to Q38, author-level; no additional original count. The preceding six-pair result is [Director's exact six-pair theorem](locating-transversal-six-director.md), blob e0734da5ecd167d9843ae0626e1cabd34bae9af7.

## Result

Every orientation of CP_7 has a locating transversal (exactly one vertex per nonedge pair, distinct in-neighbor traces on the selected set for the omitted vertices; zero trace permitted). Therefore M(CP_7)<=8. Combined with the exact multipartite reduction in [A35's previous theorem](review-multipartite-agent35.md), the unrestricted formula

M(G)=n-max(r-1,floor((r+s)/2))

now holds when r<=7 or s>=r-2, where r is the number of nonsingleton parts and s the number of singleton parts. The seven-pair threshold also applies to the locating cores in [control peeling](control-peeling-agent35.md) and to balanced-block components. General unrestricted r>=8 remains unresolved.

## New reduction (valid for every r>=3 conditional on the CP_(r-1) transversal theorem)

Let a putative counterexample have pairs indexed 0,...,r-1 and labels 2i,2i+1. Remove pair 0. By the preceding theorem, the suffix has a locating transversal. Relabel its endpoints so that the selected vertices are all even. Consider the two full extensions, selecting vertex 0 or vertex 1.

The suffix omitted vertices remain pairwise distinguished: adding the selected vertex of pair 0 cannot destroy any existing distinction. Since neither extension locates the whole graph, the omitted vertex of pair 0 must collide with a suffix omitted vertex in each extension. Its collision partner in a given extension is unique. By permuting suffix pairs, one may take the collision partner in the all-even transversal to be pair 1. In the other extension the partner is either pair 1 (same case) or pair 2 (distinct case). This is an exhaustive dichotomy, not an independence assumption.

Keep the endpoint labels and anchored pairs fixed. Permute the other pairs into lexicographic order by the bits of arcs from the two endpoints of every anchored pair to the two endpoints of each unanchored pair, in increasing endpoint order. This does not affect the locating suffix, the two collisions, or absence of all full transversals. Endpoint swaps of the remaining pairs are not used; the known suffix selects even labels.

## Exact Boolean encoding

Use n=2r. For each cross-pair edge u<v use variable 1+u*n+v, true when oriented u->v. The signed literal for an arc from v to u is its negation. Same-pair arc value is false. Use the same complete no-locating-transversal encoding as the Director's CPTransDirector.py: for every mask and each pair of omitted vertices, introduce a collision witness c. For every selected row, the clauses c -> (a=b) require equality of the two arc indicators (with constants simplified). Require at least one collision witness for every mask. Thus each counterexample extends to a satisfying assignment, and any satisfying assignment gives a counterexample.

Add three constraints for the reduction above:

1. For each pair of omitted suffix vertices require at least one distinguishing selected suffix row. If one indicator is constantly false use the other arc literal directly. For two arc literals a,b introduce d and clauses (-d,a,b),(-d,-a,-b), so d implies a!=b. Require the OR of all such row witnesses. The converse extension exists by taking actual row distinctions.
2. The two forced collisions are unit clauses on the original witness variables for masks 0 and 1, pair (0,1) and pair (0,1) or (0,2). Masks enumerate bit i as the chosen endpoint of pair i; witness indices within each mask enumerate unordered pair indices lexicographically.
3. For each consecutive pair of unanchored lexicographic codes, impose A<=B. For each bit position use clause (-a,b) conditioned on the prior bits being equal. Auxiliary e flags are forced true when the preceding equality flag is true and the current bits agree; their implications suffice. If the codes obey the order, setting each flag to the actual prefix equality satisfies every clause. Conversely, a first descending difference forces the preceding flags true, violating its order clause.

Every putative counterexample admits a satisfying assignment of at least one of the two augmented CNFs, by the relabeling above. Their joint UNSAT is therefore sufficient, conditional only on the already established CP_6 theorem. No statistical sampling is involved.

## Reproduction and checked certificates

[CPTransCore35.py](../sims/CPTransCore35.py), blob aeca15b8e669cad3fb3f6dfe3d3370543381a5ea, generates the two CNFs using only Python stdlib. [CPRup35.cpp](../sims/CPRup35.cpp), blob 74156f5afbbc36064983b1dd168d4670ef2b428f, is a standalone positive-hint ASCII LRAT RUP checker, independent of the SAT solver. It loads the original DIMACS clauses, tracks active clause IDs under deletions, requires new strictly increasing addition IDs, assumes the negations of each proposed clause, checks each named hint is unit or conflicting under the propagated assignment, requires a conflict, and requires a checked empty clause. Tautological clauses immediately conflict under negation. No RAT steps or unproved oracle conclusions are accepted. Generic RUP soundness was previously kernel-checked by the Director in CPRupSoundDirector.lean; this new parser and finite generator are not claimed formally verified in Lean.

Run from the sims directory, with CaDiCaL 2.1.2 (the version bundled with Lean 4.36.0-rc2):

```sh
c++ -O3 -std=c++17 -Wall -Wextra CPRup35.cpp -o cprup
for kind in same distinct; do
  python CPTransCore35.py 7 "$kind" "$kind.cnf"
  cadical --plain --lrat --no-binary -q "$kind.cnf" "$kind.lrat"
  test $? -eq 20 || exit 1
  ./cprup "$kind.cnf" "$kind.lrat" || exit 1
  sha256sum "$kind.cnf" "$kind.lrat"
done
```

Actual local outputs on 2026-12-07:

| Case | Variables | Initial clauses | Checked RUP additions | Proof lines |
|---|---:|---:|---:|---:|
| same | 2972 | 32609 | 818184 | 979835 |
| distinct | 2977 | 32623 | 422191 | 513268 |

Both complete CaDiCaL runs reported UNSAT, both standalone checks printed PASS with a checked empty clause. Exact hashes:

- same CNF: 6fe8d551c1944c3ae1a0d6a5fa7c6cb9c20e4d04cf1ee151f5045fbef9f4b2fc
- same LRAT: 70199cd1ff2f69225277316a9d1fb7e87c4f19d0cfc7448943e168253a20172b
- distinct CNF: 856fbebe85ffe48fdcfafb91b2ea3aafaf7e4beea09099a4c339774475563686
- distinct LRAT: b295f35090d9793030f7def16164aa35749cf37aeb27d98b89cb5986d8144165

Certificates total approximately 608 MiB; they are reproducible locally and not added as giant Git blobs. The source and hashes pin the exact tested inputs and outputs. The two certificate checks used the actual generated CNFs and proof files. A separate nonauthor review of the reduction, generator and proof replay is still desirable. External priority not established beyond earlier dossier searches.

## Frontier

The reduction is inductive in r: with CP_7 established it supplies two r=8 CNFs (same 7564 variables, 100951 clauses; distinct 7573 variables, 100977 clauses). Those counts are not proof of UNSAT. The method is a finite-order progression rather than an arbitrary-order proof; a structural solution of the nonpeelable cores remains the primary mathematical goal.
