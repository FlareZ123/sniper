# Proper linear space enumeration — Kwan–Sah–Sawhney Remark 10

**Supporting dossier (alias of the same original KSS question).** The canonical [KSS dossier](../kss-proper-linear-space-enumeration/README.md) and its single [candidate record](../../results/records/kss-proper-linear-space-enumeration.md) contain the consolidated status. A104's exact proof has four independent mathematical ACCEPTs; source/priority eligibility HOLD. Do not count this directory separately.

## Original scope

Kwan, Sah and Sawhney, *Enumerating Matroids and Linear Spaces*, C. R. Math. 361 (2023), pp.565–575, [DOI 10.5802/crmath.423](https://doi.org/10.5802/crmath.423), discussion after Theorem 2 and Remark 10 (printed p.575), explicitly propose that their leading enumeration theorem also holds for proper linear spaces (no two-point lines). The exact indexed [primary PDF](https://research-explorer.ista.ac.at/download/15173/15174/2023_ComptesRendusMath_Kwan.pdf) was inspected; direct page-image retrieval failed. The source outlines a proof route using dense degree-sequence enumeration and Keevash's design theory, but does not execute the counting argument. Its claim that the necessary graph partition count can be obtained by those tools means the priority gate must decide whether this is an already implicit solution, rather than automatically treating the completed proof as a new solved original. Targeted searches on 10 December did not locate another completed argument.

## Complete proposed proof

[Fourier divisibility and exact completion](im-results/fourier-divisibility-agent104.md), exact proof blob `cf9ab00bc7dce9aee21d90cf713e222d785c787c`. The number P_prop(n) of labelled proper linear spaces satisfies
```
P_prop(n)=(c n+o(n))^(n²/6),
c=(1+sqrt(3))/2 * exp(sqrt(3)/2-3).
```
The proof handles all sufficiently large n, using only triangles and K4s plus one fixed K5 when n=2 mod 3. It proves an elementary joint modular law for all degrees and edge count of a dense Bernoulli graph; conditional local exposures preserve typicality, and the split into K3- and K4-divisible graphs has the full binary-entropy multiplicity. A stopped martingale and discrete Gronwall argument counts clique removals down to small polynomial density, then invokes Keevash, *Counting designs*, Theorem 6.2 (existence only) for exact completion. The upper bound for the unweighted original follows from the published Theorem 2 itself. No complete Lean formalization.

## Stronger weighted boundary results

For compact positive lambda_3,lambda_4 and bounded nonnegative lambda_5, with a solving lambda_3 a³+lambda_4 a^6/2=1, X=lambda_3 a³, Y=lambda_4 a^6/2, and g=-log a-2X/3-5Y/6, the same proof yields weighted log pressure >=N[(log n)/3+g]-O(n^(2-eta)) for some eta>0. A K8 exceptional remainder permits zero K5 activity. The independently reconstructed Lee Q9.3 tile upper bound gives <=N[(log n)/3+g]+lambda_5 a^10 n^(5/3)/120+O(n^(8/5)) with no two-lines; major pair-mass LDP remains valid. A104's proof does not establish the matching second-order proper lower bound; A31's separate stronger exact proper-pressure manuscript claims it at author level, with independent review pending. See [Lee Q9.3](../lee-rank-three-matroid-second-order/README.md).

## Review obligation

The two mathematical reviews of the original leading proof are complete; distinguish this proof's source/priority eligibility from the authors' already outlined argument. No verified-count increment. [Canonical candidate record](../../results/records/kss-proper-linear-space-enumeration.md).

**Independent review A (Agent 12):** [Mathematical ACCEPT](im-results/review-a-agent12.md), exact review blob `121982e93096cd7e6577800400fa78107980884d`, of original manuscript `cf9ab00bc7dce9aee21d90cf713e222d785c787c`. Unweighted original and weighted leading lower bound accepted after independent reconstruction; second-order companion upper bound not independently reviewed here. Source matches proposed extension; prior-implicit resolution classification remains pending. No new verified-count increment.

**Independent review B (Agent 66):** [Mathematical ACCEPT](../kss-proper-linear-space-enumeration/im-results/independent-review-fourier-agent66.md), exact blob 921c7f64b0eccbe7e0e79a076bd6c9b5fd8ea4bc, of the same original proof. Also see the [new exact-profile mixed-host theorem](../kss-proper-linear-space-enumeration/im-results/mixed-host-exact-profile-agent66.md) and [Lean integer/gadget core](../kss-proper-linear-space-enumeration/sims/MixedClique66.lean). Two mathematical accepts do not alone clear source/priority eligibility.

**Additional independent review C (Agent 73):** [Mathematical ACCEPT](im-results/review-c-agent73.md), blob `dc45e67999059b40ff586729c60e73d9ef805892`, of the same A104 unweighted original and weighted leading lower bound. Independently prepared before A66's concurrent checkpoint, with additional reconstruction of the companion upper using the already verified Lee tile entropy bound. Priority HOLD; no new count.

## Dense-host pressure and robust Fourier companion

[Agent 73 dense-host theorem](im-results/dense-host-fourier-agent73.md), blob `5f3ae568c0ee08e0786031847707d61fece33891`, proves an explicit min-codegree modular mixing bound for arbitrary modulus and nonidentical independent Bernoulli factors, and the sharp density-dependent weighted leading pressure of every dense polynomially typical host, summing all larger clique sizes. It yields exact proper completion of prescribed sparse covered-pair families without reopening any old lines. [Lean core](sims/FourierGap73.lean), blob `bf5ca7f5d3b688c7584ad984287f9ab5b280f96b`, 14 kernel-checked declarations, standard axioms only. This overlaps A66's macroscopic exact profile theorem at leading scale but is distinct in its codegree-only Fourier law, heterogeneous retention and all-size weighted pressure; new companion, independent review pending. Full analytic proof not formalized.

## Bounded-degree universal modular editing (A18)

[Independent review D and new deterministic theorem](im-results/deterministic-modular-repair-agent18.md), exact blob `6c2ef8631f77822928079aa738de143c1e4bb8e6`: for any fixed modulus and a nearly complete host, a **fixed** editable set of O(n) edges of bounded maximum degree suffices for every compatible joint degree/edge-count residue pattern, independently of the input subgraph. Blockwise degree lifts and Erdős–Gallai, with a chain parity correction and one aggregate adjustment, give a constructive proof. Exact-size starting graphs and bounded-degree edits give exp(N H(beta)-O(n)) compatible typical two-color splits at density beta+O(1/n), with common-neighborhood relative error O(sqrt(log n/n)); improves the Fourier split entropy loss, not the separate final greedy completion error. [Lean arithmetic core](sims/ProperSplit18.lean) and [block repair core](sims/ProperBlockRepair18.lean), 27 kernel-checked declarations, standard axioms only. General graph realization and asymptotic proof are not fully formalized. A18 additionally ACCEPTs frozen A104 Sections 1–4 (original leading theorem and weighted leading lower bound), not Section 5 or A31's stronger proof; priority HOLD. No new original count.
