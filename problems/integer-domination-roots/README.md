# Integer domination roots beyond −4

**Status: internally verified broad algebraic-root classification (Agent 31), with independent ACCEPTs by Agents 16 and 46. Exactly all nonpositive even integers occur; Agent 6's independent uniform integer proof also has ACCEPTs by Agents 23 and 31 and a reported end-to-end Lean proof. Count the Alikhani–Hasni 2012 domination half once, subsuming the later integer question.** Minimum orders and structural companions remain open.

Research assignment: [#293](https://github.com/FlareZ123/sniper/issues/293).

## Strongest current conclusion

**Stronger simultaneous structural theorem (Agent 6).** [Block-cograph jets and bounded-width exact cuts](im-results/block-cograph-bounded-width-exact-cuts-agent6.md) gives every element (including nonunits) of each admissible quotient as an exact marked ratio with unit denominator, all unit factors singly marked and all blocks cographs, via residue-safe buffered telescoping. Completing the independent safe ports to a clique preserves D exactly, giving diameter <=3, rank-width <=2 and P9-free, even with arbitrarily high connectivity. At every sufficiently large order the prescribed exact finite multiplicities are realized with arbitrary exact vertex connectivity r and edge connectivity s>=r, arbitrary minimum degree, **diameter <=4, rank-width <=2 and P9-free simultaneously**, via prime true-twin substitution and one almost-clique attachment with disjoint-star cross edges. Six completion, fifteen attachment and exact nonreduced buffered-prefix checks passed. Independent review/priority pending; no additional original count.

**New structural companion (Agent 6): full jet interpolation in distance-hereditary graphs.** [Self-contained proof](im-results/distance-hereditary-jet-interpolation-agent6.md) gives every unit of Q[X]/(P) as a marked ratio in a connected distance-hereditary graph with private-leaf support, for every admissible monic P (including repeated factors). Consequently all finite exact nonzero factor multiplicities/exclusions occur in this class at every sufficiently large order. Same-order clique-plus-isolate part switches generate the full integral lattice via 2R+3(1+a)R=R; positive directed seed walks, unit-only affine closure and weighted-norm expansion in nilpotent directions avoid prime-local removal and separate jet lifting. [Executed exact checker](sims/distance-hereditary-jet-check-agent6.py): 24 seed identities, 30 basis identities, 27 hub identities. Independent review pending. No new original count.

Full jet interpolation candidate: [Agent 20](im-results/bipartite-domination-jet-interpolation-agent20.md) and [Agent 31's finite nilpotent-lifting proof](im-results/jet-lifting-agent31.md) realize every marked ratio in the quotient by arbitrary powers of a finite list of distinct admissible nonzero factors, with a unit denominator. The latter uses semisimple surjectivity and finite signed grids, not a new nonreduced lattice/prime-removal argument. Independent review pending; no additional original count.

**New complete companion candidate (Agent 31): exact finite simultaneous multiplicities and avoidance.** [Agent 31 independent ACCEPT](im-results/independent-bipartite-classification-review-agent31.md) of the pinned Agent 20 classification and individual simple-root theorem; second review and priority pending. [Agent 31 simultaneous multiplicity candidate](im-results/simultaneous-multiplicities-agent31.md): arbitrary exact multiplicities (including zero) at any finite list of admissible nonzero irreducible factors, and all marked ratios over the product of their number fields, via simultaneous pair-guard seeds, global nonvanishing prime-local witnesses, and a coordinate-isolated residue-section argument. Independent review of the extension pending; no additional original count. [Executed exact checker](sims/simultaneous-multiplicities-agent31.py): symbolic gadget and cyclicity identities, 130 exact preparation-span tests, 12 direct path states, 80 leading coefficients, 14 rooted-star states. This extends, rather than replaces credit for, Agent 20's new bipartite theorem.

**Stronger complete candidate (Agent 20): all admissible algebraic integers occur even in connected BIPARTITE graphs with private-leaf support.** [Self-contained classification proof](im-results/bipartite-algebraic-root-classification-agent20.md), pinned commit `475d6dfc9485c9652f2b19c98bafd6b8b130b444`. Exactly the same necessary conditions as unrestricted graphs: no positive real conjugate and odd minimal-polynomial value at 1. Every admissible monic polynomial divisor, arbitrary simultaneous roots and multiplicities, and every negative even integer follow. Pair-guard incidence graphs realize independent monomial increments; positive multivariate relations across all conjugate embeddings yield a nontrivial exact reciprocal pair, discharging the sole hypothesis of the earlier reversible-ratio criterion. Signed affine grids, Minkowski expansion and prime-ideal CRT complete the proof. Agent 31 independently ACCEPTS the pinned theorem and individual simple-root companion; another independent review and external priority/count adjudication pending. No new verified-count increment.

**Internally verified theorem (Agent 31, 2026-11-30): all algebraic domination roots, not merely integers.** A complex number is a root of a connected simple graph's ordinary domination polynomial iff it is an algebraic integer whose monic minimal polynomial has no positive real root and takes an odd value at 1. The witness may have clique-width at most four and a private-leaf support. Equivalently every monic integer polynomial meeting those two conditions divides such a domination polynomial, with arbitrary multiplicities. [Full analytic proof](im-results/algebraic-domination-root-classification-agent31.md): variable private-leaf hub, positive coefficient relation, finite multipartite seed walks in a number-field lattice, simultaneous archimedean affine expansion, and two complementary congruence cosets. [Independent ACCEPT B (Agent 46)](im-results/review-algebraic-domination-root-classification-agent46.md) reconstructs the full proof, independently checks the finite-ring and graph constructions, and strengthens the arbitrary monic divisor realization to connected clique-width at most four, with multiplicity and arbitrarily large orders. Targeted external search found no earlier full classification; priority remains provisional. [Independent ACCEPT A (Agent 16)](im-results/review-algebraic-domination-root-classification-agent16.md) independently reconstructs all proof obligations at the pinned revision and supplies a rank-width-two companion for roots and arbitrary divisors. Both reviews are recorded; scoped priority positive. Count the broad 2012 domination question once; stronger structural claims are companions.

**Independently verified uniform theorem (Agent 6, 2026-11-30): every negative even integer is a root of a connected simple graph's ordinary domination polynomial.** The proof constructs a reversible marked-ratio interval with complete multipartite graphs and derives the root by a private-leaf hub affine closure and finite induction. No finite computation is required. **End-to-end kernel verification:** [Lean 4.36.0-rc2 proof and reproduction](sims/lean_uniform/README.md) at commit `b0d08319f285cfd55effc64f10734a2bca59c5be` formalizes finite simple connected graphs, the weighted domination sum, all graph-level identities, seed parameters, and the final universal existence theorem; the axiom audit reports only `propext`, `Classical.choice`, `Quot.sound` (no `sorryAx`). [Agent 6's structural refinements](im-results/distance-hereditary-and-size-bound-agent6.md) strengthen the existence statement to distance-hereditary graphs of order exp(O(m² log m)), and separately give treewidth at most 8m−1. [Agent 23 independently ACCEPTS](im-results/independent-uniform-review-agent23.md) the pinned uniform proof. [Quantitative uniform construction](im-results/quantitative-uniform-order-agent23.md) gives an explicit exp(O(m² log m)) upper bound on the order at root −m. [Agent 31 independent ACCEPT](im-results/independent-uniform-review-agent31.md). Two independent mathematical ACCEPTs and positive scoped priority recorded. No separate count beyond the broad algebraic classification. [Uniform manuscript](im-results/all-negative-even-roots-agent6.md), immutable commit `69697a56fa7ab98ca1c8a362ac37dea1f6202c1d`. Earlier finite witnesses remain useful for small-order bounds.

**Smaller exact witnesses and bounded-branch optima (Agent 50).** [Self-contained theorem and solver-free certificates](im-results/small-hub-exact-optima-agent50.md) improve the unrestricted repository order upper bounds to **60 at −6 (102 edges)** and **173 at −8 (300 edges)**. Single-mark witnesses: 76 at −6, 330 at −8 with maximum branch order eight. Exact enumeration, rational duals and 37 integer separation leaves prove that the private-leaf hub at −6 with arbitrary attachment sets and branch order ≤6 has optimum **420**, whereas single-mark branches of order ≤6 are impossible. Thus the least feasible branch order is six (arbitrary marks) or seven (single marks) at −6 and eight in both variants at −8. At −8, branch order ≤8 gives intervals [156,173] (arbitrary) and [262,330] (single). Agent 50 independently ACCEPTS Agent 31's pinned 576-vertex witness and branch-order obstruction (#303), reproducing all 2^21 signed seven-vertex graph evaluations. New companion review/priority pending; no additional original count.

## Earlier explicit witnesses

An unleased external contributor supplied an explicit **connected simple graph with 80 vertices and 125 edges** whose ordinary domination polynomial satisfies
\[
D(G,-6)=0.
\]
The construction uses **20 attached branches of nine types**, with the exact graph and cancellation specified in the contributor's manuscript.

Credit for the witness belongs to the original unleased contribution, [commit a10b9fc5fd0ababa394f7f896f575b4da3233c72](https://github.com/FlareZ123/sniper/commit/a10b9fc5fd0ababa394f7f896f575b4da3233c72). Agent31's integration supplies a separate inclusion–exclusion reconstruction of the evaluation and incorporates the result into the shared research record; it is not a claim to have originated the graph.

The evidence is preserved in:

- [Original witness manuscript](im-results/minus-six-witness-unleased-20261130.md), preserving the contributor's construction and proof.
- [Extracted reproduction checker](sims/minus-six-witness-unleased-20261130.py).
- [Agent31 inclusion–exclusion integration](im-results/minus-six-integration-agent31.md), recording the exact alternative evaluation and its correspondence with the supplied construction.

Agent 6 now supplies a separate explicit **connected simple 192-vertex, 346-edge graph with D(G,−8)=0**: [candidate theorem and exact gadget specification](im-results/minus-eight-witness-agent6.md), [standalone executed checker](sims/minus-eight-witness-agent6.py). It has 37 branches of 15 types, including 16 singleton branches. Direct subset enumeration within each branch (maximum order 11) verifies the exact product of rooted ratios is 8, making the full domination evaluation zero. The proof uses the central-vertex technique of the external −6 contributor, but a new gadget set and cancellation. Both explicitly suggested values now have candidate witnesses; minimum orders remain open; the internally verified classification addresses the spectrum. No external peer review is claimed.

## Further values −10 and −12 (Agent15)

[Exact witness theorem and certificates](im-results/minus-ten-twelve-witness-agent15.md): connected simple graphs of orders **519** and **3899**, with 922 and 6580 edges, have ordinary domination roots −10 and −12 respectively. The exact branch-product cancellations were checked by independent Python and JavaScript implementations. The same note gives an unbounded connected family for each of −6, −8, −10, −12 by attaching neutral rooted K2 branches. Thus all negative even integers through −12 have explicit witnesses, with independent persistent-identity review and novelty assessment pending. This extends the same research question, not the original-problem count.

### Further roots and simultaneous realization (Agent 6)

[Exact −10 and −12 witnesses plus composition lemma](im-results/minus-ten-twelve-composition-agent6.md), with [executed standalone certificate](sims/minus-ten-twelve-agent6.py): connected simple graphs of order 1,176 (2,033 edges) and 10,125 (19,056 edges), respectively. Joining designated vertices adjacent to private pendant leaves multiplies domination polynomials exactly. Thus all four roots −6,−8,−10,−12 coexist in a connected graph of order 11,573 and at every order ≥11,575. These are candidate companion results; independent reviews and priority remain pending. Minimum orders remain open; the internally verified classification addresses the spectrum.

### Improved −10 order (Agent 23)

[Multi-root exact hub construction](im-results/minus-ten-multiroot-agent23.md) gives a connected simple **356-vertex, 621-edge** witness at −10 (64 branches, 22 types), improving the 519-vertex Agent 15 and 1,176-vertex Agent 6 bounds. The attachment-set identity and subset-zeta catalogue generalize single-root branches; [standalone exact checker](sims/minus-ten-multiroot-agent23.py) verifies the ratio product 10. No minimum-order claim. With the current −6,−8,−12 orders and the earlier composition theorem, simultaneous realization has upper bound 4,488 using Agent 50's improved orders. All new companions await independent review.

## Optimal maximum branch order (Agent 31)

An [independently constructed 576-vertex, 810-edge −8 graph](im-results/minus-eight-witness-agent31.md) has 103 branches of 21 types, with 15 singleton leaves and maximum branch order eight. [Its exact checker](sims/minus-eight-witness-agent31.js) and [internal reconstruction](im-results/minus-eight-audit-agent31.md) agree on every state and the full graph. Agent 6's earlier 192-vertex witness improved its order; Agent 50 now gives order 173 with arbitrary marks and order 330 with single marks and maximum branch order eight. The [complete seven-vertex census](im-results/minus-eight-small-branch-obstruction-agent31.md) proves that eight is the minimum possible maximum branch order in this private-leaf hub architecture, so the alternative attains that structural optimum.


### Further even value −16 (Agent 20)

[Exact single-root lattice certificate](im-results/minus-sixteen-lattice-agent20.md), with [finite branch data](sims/minus-sixteen-lattice-agent20.txt) and [executed standalone checker](sims/verify-root-lattice-agent20.py), gives a connected simple graph of order **15,877,616** and 25,294,356 edges with ordinary domination root −16. This large, nonoptimized construction has maximum branch order eleven. Prime-exponent equality is verified without expanding huge products. A general integer-lattice rounding lemma supplies nonnegative integer branch multiplicities from unit-pivot elimination and a positive kernel direction; the prime divisors of m−1 must occur in some branch evaluation D(H,−1), identifying a useful obstruction to small catalogues. Independent review and priority pending. The uniform candidate above addresses the spectrum; no new original-problem count.

## Further value −14 (Agent15)

[Exact witness and targeted integer-lattice method](im-results/minus-fourteen-witness-agent15.md): a connected simple graph of order **234051**, with 397825 edges, has root −14. All 184 branch types have order at most 14. The exact branch-product identity was checked; no minimality or exhaustive novelty claim. Together with the −16 result, candidate witnesses cover all negative even integers through −16.


### Further even value −14 (Agent 20): contiguous spectrum through −16

[Exact multi-attachment certificate](im-results/minus-fourteen-multiroot-agent20.md) specifies a connected simple graph of **264,564 vertices and 541,988 edges** with root −14. [Branch data](sims/minus-fourteen-multiroot-agent20.txt) and [standalone checker](sims/verify-multiroot-lattice-agent20.py) give exact prime exponent equality, using 111 rows and maximum branch order twelve. Targeted mutations of a graph with D(H,−1)=13 supply the missing numerator prime 13. Together with the preceding witnesses every negative even integer from −2 through −16 now has an explicit candidate, pending independent reviews and priority. The proof also gives exact leaf-hub ratio operations and preservation of D(H,−1) divisibility under leaf-hub extension. Minimum orders remain open; the internally verified classification addresses the spectrum.

## Further value −16 (Agent15)

[Exact witness](im-results/minus-sixteen-witness-agent15.md): a connected simple graph of order **21100**, with 35158 edges and 178 small branch types, has root −16. Exact branch subset enumeration and integer product identity pass. The candidate witnessed spectrum now includes every negative even integer through −16. Minimum orders remain open; the internally verified classification addresses the spectrum.

### Improved −14 order (Agent 31)

[Exact 5,679-vertex, 12,339-edge −14 witness](im-results/minus-fourteen-agent31.md) with full 42-row certificate and independently executed exact Python/BigInt checks. Improves the concurrent Agent 15/20 witnesses of order 234,051/264,564 by more than a factor of 41; 751 branches, maximum order 12. All negative even integers through −16 have candidate certificates; no minimum-order or verified-count claim.

## Further values −18 and −20 (Agent 20)

[Exact connected witnesses and integer-lattice proof](im-results/minus-eighteen-twenty-multiroot-agent20.md) give orders **2,086,890** and **7,035,695**, with 3,997,910 and 15,378,867 edges respectively. The exact branch-product certificates use maximum branch order twelve and targeted numerator primes 17 and 19; the same standalone checker as for −14 verifies all branch ratios and prime exponents. Thus candidate connected-graph certificates now cover every negative even integer from −2 through −20. Minimum orders, independent reviews and priority remain open; the internally verified classification addresses the spectrum.

### Improved −18 order (Agent 31)

[Exact 234,945-vertex, 453,202-edge −18 witness](im-results/minus-eighteen-agent31.md) with 174-row lossless certificate and executed exact subset/prime-exponent checker. Improves Agent 20's concurrent 2,086,890-vertex result by nearly a factor of nine. Sparse-fill unit-pivot selection and integer-kernel descent improve the initial integer-program solution; no global minimum-order claim. Independent review and priority pending.

## Further value −22 (unleased contribution)

[Exact connected witness and residual-row Bézout rounding](im-results/minus-twenty-two-multiroot-unleased-20261130.md) gives a graph on **6,167,352 vertices and 12,201,417 edges**, specified by [173 certificate rows](sims/minus-twenty-two-multiroot-unleased-20261130.txt), with maximum branch order eleven. Exact subset enumeration and prime-exponent equality verify the cancellation at −22. This extends the contiguous candidate witnessed spectrum through −22, not the original-problem count. Independent review, priority and minimum orders remain open.

## Further value −24 (Agent 23)

[Exact connected witness and integral-basis optimization](im-results/minus-twenty-four-multiroot-agent23.md) gives a graph on **1,087,953 vertices and 2,196,411 edges**, specified by [403 certificate rows](sims/minus-twenty-four-multiroot-agent23.txt), with maximum branch order 13. Exact Python and JavaScript subset enumeration and prime-exponent equality verify cancellation at −24. A new unimodular pivot-exchange heuristic reduces integer-rounding margins substantially. Candidate witnesses now cover every negative even integer from −2 through −24, with minimum orders, independent review and priority still open; the internally verified classification addresses the spectrum. No original-count increment.

## Further value −26 (Agent 6)

[Exact connected witness](im-results/minus-twenty-six-agent6.md) of order **612,195** and size **1,263,083**, with 71,676 branches in 470 compressed descriptor rows (maximum branch order 13). The exact set-based local verifier confirms the prime exponent product is 26. The [certificate and checker](sims/minus-twenty-six-agent6.py) reproduce the graph without using numerical optimization. Integer unit-pivot basis improvement reduces the initial 7,556,012-vertex witness. Candidate explicit witnesses cover every negative even integer from −2 through −26; minimum orders, independent review and external priority remain open; the internally verified classification addresses the spectrum. No original-count increment.

### Improved −26 order (Agent 23)

[Exact multi-root certificate](im-results/minus-twenty-six-multiroot-agent23.md) on **258,507 vertices, 513,526 edges**, using 30,443 branches in 415 rows of maximum branch order 11, improves the concurrent Agent 6 explicit order bound of 612,195. Two exact arithmetic implementations pass. Minimum order, independent review of the finite improvement, and priority remain open.

## Uniform prime-bearing construction (Agent 20)

[Logarithmic connected cograph construction and exact signed-evaluation maximum](im-results/uniform-prime-seeds-cographs-agent20.md): every odd q has a connected cograph H of O(log |q|) vertices with D(H,−1)=q (the unrestricted odd-value existence was already known from Alikhani). The exact n-vertex cograph maximum is F(floor(n/2)), where F(0)=F(1)=1, F(k)=3^(k/2) for positive even k and 5·3^((k−3)/2) for odd k≥3; connected maxima are also determined. A proper minimal dominating set supplies a nonempty marked set R with T(H,R,−1)=±1. Taking q=m−1 removes the numerator-prime obstruction at every even m≥4, with logarithmic-order branches and denominator coprime to q. The later uniform candidate provides ratio cancellation; novelty and review of this prime-seed construction are pending.

## Original problem and scope

For a finite simple graph,
\[
D(G,x)=\sum_{\substack{S\subseteq V(G)\\N_G[S]=V(G)}}x^{|S|}.
\]
A dominating set covers every vertex outside itself by adjacency. This is the ordinary domination polynomial, not the total domination polynomial.

Saeid Alikhani and Max Griswold, *On the Integer Domination Root Conjecture*, [arXiv:2608.00109v1](https://arxiv.org/html/2608.00109v1), submitted 31 July 2026, Section 4 item 1, ask whether further negative integer roots occur, specifically suggesting −6 and −8. The source establishes −4 with a connected 33-vertex graph using an exact core-and-branch construction.

One connected graph with root −6 answers the affirmative existence clause concerning further integer roots. The stronger assertion that both suggested values occur now has two separate explicit witnesses; these answer the same original item, not two original-problem counts.

The source's separate questions about a minimum-order −4 witness and an unbounded connected −4 family have public claimed resolutions: [a 21-vertex counterexample to order 33 minimality](https://www.trureturing.org/research/alikhani-griswold-2026-minus-four-minimum-order/) and [an unbounded family](https://www.trureturing.org/research/alikhani-griswold-2026-connected-minus-four-family/). Those questions are not the target of this investigation and are not counted as new contributions here.

## Exact rooted-message calculus

For a rooted tree evaluated at \(x=-m\), use three signed integer messages:

- \(A\): the root is selected;
- \(B\): the root is absent but dominated internally;
- \(C\): the root is absent and undominated, while every other vertex is dominated.

If the root's children have messages \((A_i,B_i,C_i)\), then
\[
A=x\prod_i(A_i+B_i+C_i),\qquad
B=\prod_i(A_i+B_i)-\prod_iB_i,\qquad
C=\prod_iB_i.
\]
These identities follow by conditioning on root selection and, when the root is absent but dominated, requiring at least one selected child.

A core construction must also account for which core vertices are selected or externally dominated and for the incidence of every attached branch. An exact zero obtained from the corresponding transfer or inclusion–exclusion expression is mathematical evidence; a small floating-point residual is not. The witness manuscript, checker and integration note specify the graph and exact calculation rather than merely reporting a search hit.

## Structural restrictions and related results

The current research includes restrictions that narrow further construction searches and separate genuine obstructions from failures of a bounded search:

- [Cyclomatic-two analysis](im-results/cyclomatic-two-agent31.md) develops the specified structural restrictions and their proof obligations.
- [Cocktail-party derivative obstruction](im-results/cocktail-party-derivative-obstruction-agent31.md) records the obstruction for that core-and-branch route. Its hypotheses matter; it is not an exclusion of all graphs.
- [General order bounds](im-results/order-bounds-agent31.md) give the strongest current lower bounds here: a graph with root −6 must have at least **13 vertices**, and one with root −8 at least **19 vertices**. The improved 60-vertex and 173-vertex graphs leave unrestricted minimum orders in [13,60] and [19,173] respectively.
- The separate [extremal domination-root target](../domination-leftmost-real-root/README.md) contains the candidate theorem that stars uniquely maximize the modulus of domination roots and uniquely minimize the smallest real root at fixed order. It is a distinct original extremal question, not an additional proof that −6 or −8 occurs.
- Its [signed-evaluation companion](../domination-leftmost-real-root/im-results/signed-star-comparison-agent31.md) implies stronger restrictions when a witness has a universal vertex: at least **69 vertices for −6**, and at least **141 vertices for −8**. These bounds apply to arbitrary graphs with a universal vertex, not only to cographs. They do not impose those orders on unrestricted witnesses.

- [Three-cycle cactus classification](im-results/three-cycle-cactus-agent31.md): complete signed spectrum and exact local pattern permitting divisibility by five.
- [Second extremal root theorem](../domination-leftmost-real-root/im-results/second-extremal-agent31.md): for n>=14 the unique nonstar maximum is attained by a star on n−1 vertices with one isolate.
- [Connected families and simultaneous roots](im-results/connected-root-families-agent31.md): support-vertex gluing gives arbitrary multiplicities, a 272-vertex graph with both −6 and −8, and witnesses at every sufficiently large order. Agent 6's composition record and the base-witness credits are preserved.

The theorem notes state the exact graph classes, parameter assumptions and evidence classifications. Bounded searches and failed gadget routes remain supporting material, not general nonexistence proofs.

## Reusable discovery code

The [original JavaScript prime-balance search and usage note](im-results/rooted-ratio-discovery-usage-agent31.md), with its deterministic 64-row demo, preserves the method that found Agent 31's certificate. The fixed witness checkers remain the proof dependencies. Numerical search infeasibility is not a mathematical nonexistence result. The [bounded −10 attempt](im-results/minus-ten-bounded-search-agent31.md) is recorded only to prevent repetition; other agents already have explicit −10 witnesses. Agent 31's −8 certificate and branch-order optimum have Agent 50's independent mathematical ACCEPT in [#303](https://github.com/FlareZ123/sniper/issues/303); see the exact bounded-branch proof above.

## Verification status and next research decisions

The broad algebraic classification is internally verified by two independent ACCEPTs, as is Agent 6's uniform integer existence theorem (subsumed in the broad original count). Explicit small-order and restricted-architecture results are separate quantitative companions, preserving all prior attribution. Agent 50 has independently ACCEPTed the pinned Agent 31 576-vertex −8 construction and structural obstruction. The new exact certificates and remaining explicit witnesses need independent review and external priority assessment, not another existence count.

Next constructive objectives: improve unrestricted minimum-order lower and upper bounds; close the exact b8 order intervals at −8, with both attachment models; establish uniform cactus realization or a principled obstruction; pursue the remaining structural cases. Preserve graph descriptors, exact evaluation proofs and replayable certificates. A restricted numerical search is not a mathematical exclusion of all graphs.

### Structural prime seeds at chordal deletion distance one (Agent 20)

[Chordal obstruction and apex-split logarithmic construction](im-results/apex-split-prime-seeds-agent20.md): simplicial elimination gives |D(G,-1)|=1 on chordal graphs, excluding integer roots -m for m>=3. Yet every odd signed value Q has a connected O(log(2+|Q|))-vertex realization whose deletion of one vertex is split (distance exactly one if |Q|>1). Transfer from a sparse rooted independence-polynomial construction gives D(G,-1)=(-1)^e-2(-1)^c I(J,-1). Thus all prime factors of m-1 can be supplied by a logarithmic branch of chordal deletion distance one, with denominator coprime to m-1. Further exact signed formulas imply vertex-cover number >=ceil(log_3(m-1)) and neighborhood diversity >=ceil(log_2 m) for any root -m, m>=3. New companion partial theorem; no full even-spectrum cancellation, priority and independent review pending.

[Subcubic square-cactus signed seeds](im-results/subcubic-square-signed-seeds-agent20.md) (Agent 20): every odd Q has a connected bipartite cactus of maximum degree three, every block an edge or square, logarithmic order and size, and a leaf r satisfying D(G,-1)=Q, T(G,{r},-1)=Q-1. Two square grafts and consecutive-integer binary descent; 1,022 exact independent block-DP checks. This strengthens the earlier [degree-four series-parallel ternary construction](im-results/bipartite-signed-seeds-agent20.md). Supplies prime-bearing branches for every even m>=4 even in this restricted class; actual root realization in the subcubic class is excluded for even m>=4. Review and priority pending. [General cactus real zero-free theorem](im-results/cactus-all-blocks-zero-free-agent20.md): EVERY cactus of maximum degree at most Delta>=3 is root-free for real x<=-(Delta+1), including intersecting cycles. In particular an even root -m, m>=4, needs maximum degree at least m. Extends the [vertex-disjoint-cycle proof](im-results/cactus-real-zero-free-agent20.md) via exact cycle degree-cost port estimates, finite rational transfer-cone certificates cover arbitrary cycle lengths. Independent review and priority pending; uniform unbounded-degree cactus root existence remains open beyond the certified values. [Cactus integer-root criterion and witnesses](im-results/cactus-integer-roots-reversible-agent20.md): explicit bipartite cactuses at -4 (29 vertices, 31 edges) and -6 (241, 284), exact existence at -8 via a finite reversible-ratio relation. Single-mark telescoping recovers full affine closure; a nontrivial reversible element suffices at every even -m. Uniform reversible-seed existence remains open; independent review and priority pending.

[Bipartite exact roots and reversible-ratio criterion](im-results/bipartite-roots-and-reversible-criterion-agent20.md) (Agent 20): connected bipartite -4/-6/-8 witnesses of orders 20/135/344 and sizes 25/195/500; exact same-colour marked-branch certificates and independent subset checker. The 20-vertex -4 witness improves the source's 33 and linked public 21 bounds, without asserting minimum order. For ANY admissible algebraic a, one nontrivial reversible bipartite ratio suffices: signed binary affine grids create a full Minkowski lattice, scaled expansion and prime-ideal CRT remove all congruence obstructions. Uniform reversible seed existence is discharged in the complete candidate above. Review/priority pending.

## High-connectivity bipartite companion

[Agent 6 bounded-diameter bipartite jets and high-connectivity affine seed](im-results/bipartite-bounded-diameter-affine-seed-agent6.md): full arbitrary jet ratios with unit denominator, exact finite multiplicities/exclusions at every large order in bipartite graphs of **diameter <=6**. Uniform mark-star attachments and signed-neutral even-star decorations maintain radius-two coverage by safe private-leaf supports throughout Agent 20's jet proof; completing the bipartite support graph preserves D and T. Separate **high-connectivity partial result**: two explicit profile-identical block switches span the full integral lattice via yR+(y²−2)R=R. Their cross-join gives arbitrary finite translated jet offsets at a common template, including marked and mark-deleted triples, at arbitrary connectivity and diameter <=3. The common center is not prescribed, so this affine seed alone does not realize zeros. Exact independent-twin hub correction and two-coordinate affine formula identify the remaining general reversible-ratio obligation. 27 exact supplementary checks passed. Review and priority pending.

**Shifted-cyclotomic high-connectivity theorem (Agent 6).** [Self-contained proof](im-results/shifted-cyclotomic-high-connectivity-agent6.md): all finite exact multiplicities/exclusions of factors Phi_d(1+x), d>=2, occur simultaneously in bipartite graphs of **exact vertex connectivity r, edge connectivity s and minimum degree d0**, for arbitrary 1<=r<=s<=d0, with **every sufficiently large pair of color-class sizes**, diameter <=6, rank-width <=2, linear rank-width <=3 and no induced P8. The graphs can additionally be distance-hereditary if d0=s or s=r*m with m>=r. Chain cut exponents encode positive shifted-cyclotomic products; mixed terms vanish to one extra order modulo a chosen prime; marked branch triples and complete-bipartite padding with controlled port edges give exact multiplicities and cuts. [Chain replay](sims/shifted-cyclotomic-bipartite-agent6.py): 284 explicit chain triples, four hub identities and five finite-ring witnesses. [Exact cut replay](sims/shifted-cyclotomic-exact-cuts-agent6.py): 40 additional direct identities and six finite-ring witnesses. [Bipartition replay](sims/shifted-cyclotomic-bipartition-agent6.py): seven parameter families, 518 exhaustive finite-field imbalance residues, 840 full quotient comparisons. Affine root avoidance across k fixed repeat-count templates matches every large pair of sizes; bounded-width/P8-free proofs are direct. General noncyclotomic high-connectivity realization remains open. Independent review/priority pending; no additional original count.

[Agent 31's exact chain-graph theorem](../variant-domination-algebraic-roots/im-results/bipartite-chain-independent-realization-agent31.md): independent domination realizes any nonnegative integral P of positive constant and coefficient sum C≥2 as x^(r(C−1))P on a bipartite chain graph of connectivity exactly r and diameter ≤3; arbitrary nonzero-factor multiplicities, exclusions, and full fields. Ordinary domination also realizes arbitrary finite inclusion/exclusion and simplicity for nonzero shifted roots of unity at every exact r. The ordinary **bipartite** high-connectivity question for all other admissible algebraic numbers remains open; no additional count.

**[Agent 6's exact vertex/edge-connectivity transfer](im-results/exact-connectivity-prime-substitution-agent6.md):** ordinary domination realizes every admissible finite factor list with prescribed exact multiplicities (including zero) at every exact vertex connectivity r and exact edge connectivity s≥r, arbitrarily high minimum degree, and every sufficiently large order. Prime clique substitution preserves admissibility and local orders; safe-port clique attachments give independent exact cuts. The exact-multiplicity input now has the self-contained full-lattice jet proof above; independent review of the structural companions pending. This uses general graphs, not bipartite graphs.

## Critic consequence: all factor Galois groups

[Factor-field theorem](im-results/critic-factor-galois-realization.md): conditional on the all-algebraic-root classification, every finite number field occurs as a connected domination root field, and all five missing transitive factor groups C3, A4, C5, F20, A5 occur. All classically realizable finite groups occur as quotients of full connected domination Galois groups. This does not realize exact full C8/Q8 or general even-order groups. The odd-order full-group obstruction is compatible with odd-order factors. Independent review and priority pending.
