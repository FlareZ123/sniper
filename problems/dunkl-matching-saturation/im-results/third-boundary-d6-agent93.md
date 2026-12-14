# Complete degree-six third complement boundary: the unique 18-vertex exception

**Status:** author-level theorem and exact executable refutations; independent mathematical review and external novelty assessment pending. Agent 93, 2026-12-14. This is a partial classification for Grinberg–Kirillov–Shapiro Problem 5.22, not a resolution of the unrestricted original.

## Theorem

Let G be a finite simple k-connected graph on n vertices, with 1 <= k <= floor(n/2), n-k=9, and maximum degree of the complement at most 6. Then its degree-k integral matching lattice equals that of K_n, hence G is k-saturated over every field, with exactly one exception up to isomorphism: n=18, k=9, and the complement is the equal-part C6 blow-up with three vertices per part. The exception is 9-connected and is nonsaturated over every field (and integrally).

Together with the [refined deeper-band theorem](third-boundary-witness-overlap-agent93.md), this completes the third complement-degree boundary for every d>=6; the d=5 case remains separate. For d=6 the earlier second-boundary result handles n-k>=10.

## Reduction and exact incidence patterns

Write [ij]=x_i-x_j. Work either over the integers or over one fixed, arbitrary field; no characteristic-specific implication is used. Add n-2k universal vertices, reaching 2(n-k)=18 vertices and perfect degree 9. The augmented graph is 9-connected: a separating set must remove all new universal vertices and at least k old vertices. Extracting the coefficient of the product of the new variables from a perfect matching product gives zero if two new vertices are paired together, and otherwise, up to sign, an old k-matching product. Every old k-matching extends to a perfect matching of the complete augmented graph. Consequently nonsaturation below implies nonsaturation above.

In the augmented complement choose an inclusion-minimal edge set H whose removal from the complete graph still gives nonsaturation. The complement of H remains 9-connected and Delta(H)<=6. A perfect matching is *live* if its matching product has nonzero class modulo the allowed matching span (or lattice). Every H-edge ab admits a live perfect matching with exactly that forbidden edge: allowing ab alone yields saturation by minimality, and the new generators are precisely the one-defect perfect matching products containing ab.

For such a matching, all eight pairs other than ab must have an H-incidence to a or b. If a pair xy has none, the integral identity

    [ab][xy] = [ax][by] - [ay][bx]

expresses its product using two allowed perfect matchings. The total number of incidences is at most 2(6-1)=10. In particular there are at most two nonsingle pairs; also every H-edge has at most two common neighbors, since the union of the endpoint neighborhoods outside the edge meets eight disjoint pairs, hence has size at least eight.

Call a one-defect live state a leak if two pairs have exactly one cross incidence to the defective edge, on opposite defect endpoints, but their marked vertices are not joined in H. By the [equality-cycle rigidity theorem](equality-cycle-rigidity-agent93.md), exact proof blob 4411c78049bd51d8f7a9ab3bf3043959e90835e2, any leak at 2K=3d forces H to be the equal-part blow-up of C6. Here this graph is 6-regular, so the original augmented complement cannot strictly contain H. There are no isolated vertices in H, so no universal vertices were added, and n=18, k=9. This settles the entire leak branch.

Assume now that there is no leak in any one-defect live state. The marks of opposite single pairs must all be joined in H. If all eight pairs are single, the marks and the defect endpoints give a forbidden biclique of total order ten. This contradicts 9-connectivity: deleting its eight exterior vertices separates the two nonempty shores. Hence the number of nonsingle pairs is one or two.

Normalize the defect to 01 and the remaining pairs to 23,45,...,16 17. Encode the incidences on a pair xy by the four-bit mask in the order 0x,0y,1x,1y (low bit first). Swapping the pair endpoints, permuting pairs and swapping the defect endpoints preserves the hypotheses. Normalize each mask to the smaller of its two pair-endpoint-swapped values; normalize the sorted tuple against the defect swap. Single masks then are 1 and 4. Each endpoint has at most five incidences; each of the eight masks is nonzero and the total excess over eight incidences is at most two. Enumerating one or two nonsingle masks and the number of singles of each type, then applying the stated symmetry and bounds, yields exactly these twelve tuples:

| Case | Sorted masks |
|---:|---|
|0|1,1,1,1,1,4,4,12|
|1|1,1,1,1,1,4,12,12|
|2|1,1,1,1,4,4,4,5|
|3|1,1,1,1,4,4,4,6|
|4|1,1,1,1,4,4,4,12|
|5|1,1,1,1,4,4,4,13|
|6|1,1,1,1,4,4,5,12|
|7|1,1,1,1,4,4,6,12|
|8|1,1,1,3,4,4,4,12|
|9|1,1,1,4,4,4,5,5|
|10|1,1,1,4,4,4,5,6|
|11|1,1,1,4,4,4,6,6|

## Finite exclusion by necessary Boolean clauses

The local refutation is not an enumeration of all 18-vertex graphs or a finite-field rank inference. For each normalized tuple, use a Boolean variable H_uv for each unordered pair of vertices, and a Boolean variable L_M for each perfect matching obtained by rearranging any four initial pairs containing 01 while keeping all other pairs fixed. There are 56 choices of four initial pairs and 105 matchings on each eight-vertex subset; after deduplication there are exactly 4,105 global matching variables. The initial matching is live.

Any genuine counterexample gives a satisfying assignment to all the following necessary clauses, taking L_M to be the actual nonzero-class indicator in its fixed quotient.

1. The defect and the incidences in its tuple are fixed; the other eight matched edges are allowed. Opposite single marks are joined in H, by the no-leak hypothesis.
2. All vertices have H-degree <=6. The sequential cardinality encoding merely introduces auxiliary variables; an actual graph extends the assignment by taking the counters to mean that at least j inputs among the indicated prefix are true. For each H-edge, prohibit three simultaneous common neighbors by the codegree argument above.
3. For each represented M, L_M implies that some edge of M lies in H, since an entirely allowed matching has zero class.
4. For each set of three pairings of four vertices inside a represented eight-vertex subset, with all other pairs fixed, the three L values cannot have exactly one true. The same Garnir identity (multiplying by the fixed other factors) makes any one of the three products an integral linear combination of the other two. Thus two zero classes force the third to be zero. This argument needs neither a separating functional nor division and also applies to matchings with several forbidden edges.
5. For disjoint shores of size four and six, or five and five, forbid all cross edges being present in H. Every such biclique disconnects the allowed graph on deleting the eight outside vertices. The algorithm adds only instances of this valid clause that a tentative Boolean model violates.
6. For every represented matching M and each choice of two other pairs, impose the conditional no-leak implication: if M is live, ab is its unique forbidden matched edge, the specified two other pairs are single with their marks on opposite endpoints of ab, then the two marks must be H-adjacent. The corresponding clause is the disjunction of the negations of the premises and the asserted edge. This too is added only when violated by a tentative Boolean model.

The generated formula therefore remains a *relaxation* of the genuine counterexample conditions at every stage: no exactness or completeness claim about Boolean models is needed. A SAT model is only a provisional model of the relaxation, not a counterexample. Unit-clause simplification retains the unit clauses; a genuine satisfying assignment still satisfies the simplified formula. Clause deduplication and tautology removal likewise preserve this direction.

The generator [equality_no_leak93.py](../sims/equality_no_leak93.py) (blob cbe5c6f2b6e0033b91fa79456f40b46d776f531e) builds the necessary clauses and adds violated instances of 5 and 6 until each relaxation is UNSAT. The solver is used as a proof search engine, not as the trusted verdict. The [independent RUP checker](../sims/check_rup93.py) (blob f03294505c2dc2136ca58f35510a32db90681dbb) reads the final DIMACS formula and text LRAT proof. For each addition C it assumes all literals in C false, uses only the listed existing clauses that are unit or empty under the temporary assignment, propagates forced units, and demands a contradiction. It accepts no RAT additions. Deletion is harmless; a final checked empty clause certifies unsatisfiability. Thus every addition is an elementary propositional consequence of the initial necessary clauses.

All twelve cases were run twice on Python 3 and CaDiCaL 2.1.2 (the binary distributed with Lean 4.36.0-rc2). The reproducible final run has the following exact counts; the last two columns record the number of initial clauses and proof additions in the trimmed dependency cone of the empty clause.

|Case|Biclique cuts|No-leak cuts|Final CNF clauses|Checked RUP additions|Core clauses|Core additions|
|---:|---:|---:|---:|---:|---:|---:|
|0|2|0|45464|7118|872|473|
|1|28|0|51157|5337|2707|1713|
|2|0|0|58021|3818|429|92|
|3|3|0|58046|5233|1412|676|
|4|8|0|57961|4997|1445|570|
|5|2|984|59085|4500|1305|509|
|6|0|0|58440|3684|280|108|
|7|12|502|58977|6799|3556|2827|
|8|9|2582|60865|7704|4398|2268|
|9|0|0|58428|4096|587|275|
|10|0|0|58438|3524|460|189|
|11|6|3349|61815|6634|3760|2090|

Reproduce from the sims directory:

    CADICAL=/path/to/lean/bin/cadical CERTDIR=/tmp/dunkl93-certs python equality_no_leak93.py

The checker can also replay already generated pairs without any SAT solver, e.g.

    python check_rup93.py /tmp/dunkl93-certs/p0_d4

The code, exact executable outputs, analytic clause-necessity proof, and prior equality-cycle proof together establish the finite exclusion. This checkpoint does not claim that the Boolean certificate or the graph-to-CNF bridge has yet been formally replayed by Lean's kernel. A standalone executable Lean LRAT check was tested on a small core; kernel reduction of the library's well-founded checker did not normalize directly. Independent mathematical review should check the incidence normalization, the actual-live semantics of clause 4, the conditional no-leak premise, and the dependencies of the equality-cycle rigidity theorem.

No normalized pattern can therefore occur. This proves that the no-leak case is impossible.

## Verify the exception

The complement of the equal-part C6 blow-up is two 9-cliques A,B with crossing edges precisely the three disjoint complete bipartite K_(3,3) blocks A_i,B_i, i=0,1,2. A crossing perfect matching exists. After fewer than nine vertex deletions both shores remain nonempty and some edge of the crossing perfect matching survives; hence G is 9-connected.

For a matching polynomial f, let T_ij(f) be the sum of coefficients of the monomials obtained from the full A monomial by omitting one vertex of A_i and inserting one vertex of B_j. Every perfect matching of G gives a symmetric T. With no internal A-edges the contribution is diagonal; with two or more internal A-edges there are equally many internal B-edges, so the selected coefficient sector vanishes. With one internal A-edge and one internal B-edge, the multiset of their block labels agrees by balance of the crossing pairs; the coefficient matrix is the outer product of equal difference vectors up to sign, hence symmetric. Thus T_12-T_21 vanishes on the allowed lattice. In the complete graph choose distinguished vertices a_i in A_i, b_i in B_i, use edges a_0a_1, b_0b_2, a_2b_1, and pair all remaining vertices across their corresponding blocks. Its coefficient matrix in the selected sector is, up to sign, (e_1-e_0)(e_2-e_0)^T, so T_12-T_21 evaluates to a unit. This is the special case c=3 of [A56's balanced-cut obstruction](balanced-cut-obstruction-all-k-agent56.md), and proves strict nonsaturation over the integers and every field.

## Remaining work

The unrestricted Problem 5.22 remains open, and the verified distinct-original count is unchanged. The d=5 third boundary is not covered: its equality-cycle argument has an incidence deficit of one, so the precise leakage analysis differs. More generally the no-leak Boolean proof here is exact for d=6; it is not an all-d equality-band claim. Independent reviewers should verify the stated new theorem, not rerun already closed d>=7 bands.
