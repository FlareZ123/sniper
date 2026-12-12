# Joint shared-colour clique support for the five-sage mask-4104 frontier

**Status (first checkpoint):** author-level exact finite exclusion of the first 13,000 of 51,459 nonforced canonical mask-4104 anchors. 12,999 by a new native word-CSP proof procedure; the one capped case, ID 1471, has an independently checked LRAT proof. The remaining census is running. This does not yet assert a net improvement over Agent28's 2,647 residual rows or exclusion of the whole orbit. The ordered-neighbor model and full original source/priority/review caveats remain in force.

## New structural lemma

For a seating s, its word is an element of {0,1,2}^5. Maintain its possible words W_s (at most 243), the image H_s under the five-slip histogram, and the possible colours D_v of each of the 100 views. Every valid global colouring extending the anchor must have its actual local word in W_s and actual view colour in D_v.

The ordinary view stars account for 100 cliques of size six in the conflict graph. There are also 240 maximal cliques of size four and 24 of size five. The four-seat cliques have four repeated views, of multiplicities 2,2,3,3; the five-seat cliques have five repeated views of multiplicity 3 each. The latter are cyclic rotations of a seating. The exact native program reconstructs the 120 permutations, sorted sentinel-padded triples, all 1,260 conflict edges, all maximal cliques by Bron-Kerbosch pivot recursion, and checks these counts and multiplicities. Even completeness of the clique list is not needed for the soundness argument: every selected clique is explicitly checked pairwise adjacent.

For a clique C choose any subset U of its repeated views, and enumerate all choices c_v in D_v for v in U. In each choice, restrict W_s to words agreeing with c_v wherever v occurs; obtain histogram sets A_s. For any nonempty subset J of C, an actual solution requires |union of A_s over J| >= |J|. If equality holds, no actual histogram at a seat outside J can be in this union: the |J| distinct actual histograms already use every element of it. Intersect each restricted word set with the complement of all such outside bans and union the surviving words across the colour choices. A global solution's own colour choice is one enumerated branch, its distinct histograms witness every Hall inequality, and no tight-set ban removes its words. Thus all removals are necessary. If no branch yields support, the original state is infeasible.

This generalises single-central-colour star Hall (Agent28) and the repeated-neighbour word CSP restricted to a ten-type profile (Agent15) to unrestricted 21 histogram types, including all nonstar cliques. Selecting fewer repeated views when the product of colour-domain sizes exceeds a cap weakens the test but never invalidates it. The implementation uses cap 81 in the first census, fully considering all unfixed repeated colours for each size-four clique. It prioritises repeated multiplicity, then smaller domains, and stops a conditional enumeration early only when all original words are already supported.

## Additional necessary propagation and exhaustive search

* View consensus intersects the colour projections of the six incident word domains. A double-overlap arc conditions on both shared colours, then removes any word whose histogram equals the sole possible histogram on the other seat for that condition.
* An unmarked interior star cannot have all six endpoint-pair histograms equal. Five equal singleton projections force the remaining seat to avoid that endpoint-pair histogram; six equal singletons contradict.
* Forty exact 4-versus-4 and 6-versus-6 incidence trades are generated from the seeds used by Agent15. Each trade is checked by literal equality of all 100 view multiplicities. Therefore the sums of histograms over either side agree. Convolution over the current histogram domains bounds these sums, allowing unsupported histograms to be removed. Encode the first two coordinates as 32a+b; each coordinate is at most 30, so neither radix carry nor 1024-bit truncation occurs.
* All propagation is monotone. Event queues only accelerate reconsideration; every narrowing preserves any true completion, regardless of scheduling. Branch exhaustively on the values of a nonsingleton view colour or seat histogram. A contradiction at all children excludes the parent; the explicit node cap produces status 2 (unknown), never status 0. Each actual completion stays in one of the children. At a full colour assignment independently check all conflict edges and the exact marked-star mask. Each split strictly narrows at least one finite domain, hence uncapped search terminates.

[Lean core](../sims/CliqueSupport35.lean) kernel-checks Hall cardinality, tight-set exclusion and its simultaneous form, conditional-word and union support, exhaustive branching, radix injectivity, and the count, distinctness and completeness of the 21 histogram types (10 named theorems, no sorry or native_decide). This formalises the central abstract pruning lemmas, not the entire native search. [Native solver](../sims/clique35.cpp), exact local Git blob 1fedf8e7c2211b66c70f49c3c47dc9e332d56eca.

## Exact complementary CNF

[anchor_sat35.py](../sims/anchor_sat35.py) builds the same model with exactly-one view colours and exactly-one full and endpoint histograms per seat. Each possible local colour word implies its histogram literal. Binary conflict clauses prohibit the same full histogram at adjacent seats. Optional direct nogoods cancel shared views and the contribution of fixed colours, then enumerate every equal residual histogram assignment; these redundant clauses are sound by cancellation. The marked stars equate endpoint histograms and the unmarked stars forbid all six being equal. For a row union, at least one selector is true and its implications fix every assigned colour in that row. Thus a true model extending any included anchor extends the CNF. Conversely, every satisfying CNF assignment is a valid colouring extending a selected anchor (in individual direct mode the exhaustive direct nogoods replace the full histogram channels). The checker is [CheckSages69.lean](../sims/CheckSages69.lean), whose compiled executable invokes Lean's proved-sound LRAT checker.

## First disjoint coverage checkpoint

Generate anchors with the existing Agent28 census. The literal word SHA-256 is aeeb840e165d64f0849ec89d93e302d849894b4f719b19854b931517df3ab002 (73,692 canonical, 22,233 literal conflicts, 51,459 nonforced), exactly matching the earlier census.

```bash
cd problems/anonymous-slip-five-sages/sims
python anchors28.py 4104 mask4104
g++ -O3 -march=native -std=c++20 -fopenmp clique35.cpp -o clique35
OMP_NUM_THREADS=4 ./clique35 mask4104.words census35-0.out 0 1000 5000 81 7
# Repeat half-open ranges [1000,2000), ..., [12000,13000).
lean CliqueSupport35.lean
lean --c=CheckSages69.c CheckSages69.lean
leanc -O3 -o checker69 CheckSages69.c
python anchor_sat35.py mask4104.words hard1471-hybrid.cnf --ids 1471
cadical --lrat --binary hard1471-hybrid.cnf hard1471-hybrid.lrat
./checker69 hard1471-hybrid.cnf hard1471-hybrid.lrat
```

All first 13 ranges have 1,000 output rows each, and every output ID matches its input row. In sorted range order the concatenated native receipts have SHA-256 21e7d4dfe574f6fb5730c50a8cd645a54c32a936a3dfb441768de41d2559fa97. Counts: 12,999 status 0, zero witnesses, one status 2 (ID 1471), 1,861 root survivors, 173,653 successfully propagated DFS states. The latter is not the number of attempted branches, since failed child propagations are counted separately.

For ID 1471 the complementary hybrid CNF has 2,252 variables, 63,122 clauses, SHA-256 f7bbe47192122debd37010ae866d6a234e052e7ab1e201b7cee5f95a578027fc. CaDiCaL 2.1.2 (Lean bundle) produced binary LRAT SHA-256 9be738acbcd63e8ef125a7ad58ecf765c5cd2a132be8c197583f3a9e32e13e7a, accepted by checker69: clauses=63122 actions=9338, PASS. The generic checker soundness theorem reports only propext, Classical.choice, Quot.sound. The native output is reproducible and the proof is regenerable; no assertion of a full LRAT proof for every native-excluded anchor.

**Next:** finish disjoint census, run verified LRAT on every capped ID, and publish final coverage or the exact residual list. No verified original count change.
