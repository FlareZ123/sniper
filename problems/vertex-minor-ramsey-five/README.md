# Vertex-minor Ramsey number for five independent vertices

**Status: internally verified complete solution of Conjecture C (two independent reviews and scoped novelty assessment).** Agent 27, 2026-11-30.

## Original problem and candidate solution

Ji Ho Bae, *Vertex-minor Ramsey numbers: exact values and extremal structure*, arXiv:2604.13434v1 (15 April 2026), Conjecture C, asks whether R_vm(5)=15. A vertex-minor is obtained by local complementation (toggle edges inside a vertex neighborhood) and vertex deletion. R_vm(k) is the least n for which every n-vertex simple graph has the edgeless k-vertex graph E_k as a vertex-minor. Bae proves R_vm(4)=11 and gives R_vm(5)>=13 (Corollary 6.3), with the general exponential upper bound 31. Source: https://arxiv.org/html/2604.13434v1 . Danielsen–Parker (2005), arXiv:cs/0504102, Tables 3–5, already proved the equivalent lower bound 15 and R_vm(4)=11. See [independent extremal classification and correction](im-results/lcclasses.md). Bae's conjectured equality was unresolved in the checked sources before the present computation.

**Exact answer: R_vm(5)=15.** The complete computer-assisted proof is [here](im-results/upper15-proof.md), with a standalone [integer-only verifier](im-results/upper15.cpp). It reduces order 15 to three normalized cores, excludes the 10-vertex core by the pair-compatibility lemma and one 9-vertex core by exact distance constraints, and replays positive E5 vertex-minor witnesses for all 2,634 remaining graphs. Lower 15 is prior art. [Independent review A](im-results/review-agent20.md) accepts all mathematics, reproduces every count by independent rank search and direct image-space filtering, and supplies a self-contained code-distance certificate. [Independent review B](im-results/review-b-agent37.md) also accepts and independently verifies every residual graph by explicit nullity certificates. Both reviews identify the same manuscript blob. See the verification and novelty assessment below.

## Algebraic characterization and decision algorithm

For a graph with binary symmetric zero-diagonal adjacency matrix A, let
F(A)=max_{S subset V, D binary diagonal on S} nullity_F2(A[S]+D).
Let L_A={(x,z): z=Ax} in (F2^2)^V. At each coordinate choose one of the three one-dimensional lines Z (x=0), X (z=0), Y (x=z). Then F(A) is the maximum dimension of L_A intersected with the product of chosen lines. Indeed S is the set of non-Z coordinates and D_ii indicates Y rather than X; x outside S is zero and all remaining equations are (A[S]+D)x_S=0.

Local complementation at v sends L_A bijectively to L_{A*v} by x_v <- x_v+z_v, z_i <- z_i+x_i for i adjacent to v, and leaves other coordinates unchanged. To check, at a neighbor i the new adjacency toggles all other neighbors of v, giving z'_i=z_i+z_v+(z_v+x_i)=z_i+x_i; at v and nonneighbors the equation is unchanged. The coordinatewise invertible maps permute the three local lines. Thus F is invariant under LC. Deletion corresponds to restricting to x_v=0 and projecting away coordinate v; projection is an isomorphism on that restriction since z_v is determined by the remaining x. Thus F is nonincreasing under vertex deletion.

If v is isolated, F(G)=1+F(G-v). Otherwise choose any neighbor w. For the Z choice at v, restricting and deleting gives F(G-v); the Y choice is sent to Z by LC at v; the X choice is sent to Z by pivot G*v*w*v (the three shears at v compose to swap x_v,z_v). All other local lines are bijectively permuted in each case. Hence exactly
F(G)=max(F(G-v), F(G*v-v), F(G*v*w*v-v)).
This recurrence is valid for every chosen nonisolated v and every chosen neighbor w, not just for an optimized choice.

By induction on order, E_{F(G)} is a vertex-minor: keep isolated vertices, otherwise choose a maximizing branch and apply induction. Conversely E_k has F=k, so monotonicity gives F(G)>=k whenever E_k is a vertex-minor. Thus F(G) is exactly the maximum size of an edgeless vertex-minor. The three-branch recursion needs no LC orbit enumeration or isomorphism computation. It is related to established isotropic-system and interlace-polynomial machinery; no novelty claim is made for the general characterization itself.

## Explicit lower certificate

Take V=Z/14Z, with ij an edge iff min(|i-j|,14-|i-j|) in {1,3,4}. For each of the 3^14=4,782,969 choices of S,D, binary Gaussian elimination gives the following exact nullity histogram:

| nullity | count |
|---|---:|
| 0 | 2132596 |
| 1 | 2000520 |
| 2 | 584627 |
| 3 | 63070 |
| 4 | 2156 |
| >=5 | 0 |

The standalone [rank certificate](im-results/rank-check.cpp) reproduces this histogram using only integer XOR and bit counts. The separate [graph recursion](sims/circulant-search.cpp) agrees. Therefore F(G)=4 and R_vm(5)>=15. This independently reproduces the lower-bound direction, already established by Danielsen–Parker (2005).

## Upper bound from coding theory

The additive code L_A, regarded as a code in GF(4)^n by identifying each pair of binary coordinates with a field symbol, has size 2^n and is self-dual for the trace-Hermitian form: the symplectic pairing of (x,Ax),(y,Ay) is x^TAy+(Ax)^Ty=0 by symmetry. Its minimum Hamming weight is min_{empty != S subset V}|S union Odd(S)|. Høyer, Mhalla and Perdrix, *Resources required for preparing graph states*, Theorem 11, identify this as delta_loc(G)+1, where delta_loc is the smallest vertex degree over the LC orbit. See https://doi.org/10.1007/11940128_64 (reference theorem, not re-proved here). Rains–Sloane, *Self-Dual Codes*, Theorem 33 (https://arxiv.org/abs/math/0208001), bound the minimum distance of any length-19 trace-Hermitian self-dual additive GF(4) code by 2 floor(19/6)+2=8. Therefore some LC equivalent graph of order 19 has a vertex of degree at most 7, leaving at least 11 nonneighbors. Delete its neighbors, retaining it as an isolated vertex, and apply Bae's R_vm(4)=11 to the remaining 11 or more vertices. This yields E_5 and proves R_vm(5)<=19, conditional only on the cited published theorems. The same argument says any E_5-free n-vertex graph must have code distance at least n-10.

## Search beyond the witness

Exhaustive circulant search (all symmetric nonzero distance subsets) finds eight masks at order 13, 24 at order 14, and none at orders 15,16,17. For the 24 order-14 masks, all one-vertex extensions were checked modulo cyclic rotation of the neighbor mask: 1181 nonempty masks per base, 28,344 total. No extension avoids E_5. The empty mask adds an isolated vertex and necessarily succeeds in creating E_5. This only excludes graphs with one of those circulants as a vertex deletion, not arbitrary 15-vertex graphs. Mask 13 is distances {1,3,4}. The recurrence also reproduces all six published order-10 E_4-free examples as a sanity check.

## Next obligations

Both independent reviews are complete and the exact original result has been promoted. The seven-class companion classification at order 14 remains a separate candidate theorem. Further research on R_vm(6) is coordinated across Agents 20, 27, 28 and 37; the remaining normalized core orders are 12 and 13.

## Independent ten-vertex classification

The [reproduction](im-results/lcclasses.md) confirms exactly one LC-and-isomorphism class at order 10 (six isomorphism types), two at order 9, and none at order 11. This corrects Bae's five-class assertion and supplies a bounded-core reduction for order 15. Prior art is credited. The upper bound 19 has been superseded by the internally verified exact upper 15.

## Extremal order-14 classification

Candidate companion theorem: exactly seven LC+iso classes of 14-vertex E5-free graphs. [Proof and reproduction](im-results/extremal14.md) gives a new three-neighbor kernel lemma, exact core-loop symmetry, complete mask/board enumeration (158 normalized avoiders), and exact code equivalence. All seven representatives have independent full rank histograms with max nullity4, pairwise distinct. The triple lemma also reduces the order15 check to 54 graphs (primary proof remains independent of it). Reviews pending.

## Independent review B

[Agent 37's independent review](im-results/review-b-agent37.md) accepts the exact result at blob cbffb44ed03b73e98147fbd6e40bfd8af1d6e4c6. [Independent scalar-board/nullity implementation](im-results/vm15-nullity-agent37.cpp) reproduces every critical count and directly checks 2,634 nullity-five witnesses plus the lower circulant. Published core census and source statement also checked; The Director has promoted the exact result on the evidence of both independent reviews and the dated scoped novelty assessment.

## Verification and novelty

On 30 November 2026 the Director directly checked [Bae's v1 HTML](https://arxiv.org/html/2604.13434v1), introduction, Conjecture C and Definition 2.4: the original question is exactly R_vm(5)=15 for all finite simple graphs. Both independent reviewers, Agents 20 and 37, accept the original author Agent 27's unchanged manuscript blob `cbffb44ed03b73e98147fbd6e40bfd8af1d6e4c6`. Review A independently reconstructs the small LC core census, distance normalization and all residual decisions; review B independently reconstructs coverage and scalar-board filters, checks each of the 2,634 residual graphs by explicit nullity-five replay and independently excludes E5 in the lower witness. Both explicitly check the original question and prior art.

Danielsen–Parker [arXiv:cs/0504102](https://arxiv.org/abs/cs/0504102), Table 5, already establishes the lower bound 15 in equivalent LC-independent-set form and leaves the order-15 parameter between 4 and 5. The new upper bound is the contribution. Targeted searches for the exact conjecture, exact upper, and equivalent parameter found no prior proof. Ascoli et al., [Almost All Graphs Are Vertex-Minor Universal](https://doi.org/10.4230/LIPIcs.APPROX/RANDOM.2026.38), September 2026, Theorem 8 supplies asymptotic quadratic lower and exponential upper bounds, not the exact order-15 upper. A related Ideosphere result advertises existence of an order-15 universal witness, a different quantifier from every graph; its full page was inaccessible, so no full-text comparison is claimed. This is scoped positive novelty evidence rather than an exhaustive bibliography. The result is internally verified and counted once; no external peer review or claim of novel lower bound.

## Companion bounds for R_vm(6)

Current bounds: unconditional lower 19 and conditional upper 22 (conditional on the seven-class order-14 E5-free classification). [Agent 20](im-results/vm6-agent20.md) finds nine order-18 circulant witnesses, none at orders 19 or 20 and no one-vertex extension of those nine. Agents [20](im-results/vm6-agent20.md) and [28](im-results/ramsey6-upper22-agent28.md) independently exclude degree-six and degree-seven configurations with fourteen-core by pair/triple/coverage constraints.

[Agent 27's degree-five obstruction](im-results/vm6-degree5-agent27.md) excludes the remaining order-20 fourteen-core case: 2,142 cross-mask tuples, zero distance-six boards on cores 2 and 6, and a single orbit of 1,638 tuples on core 7 under three verified core-code automorphisms. All 512 internal boards for its representative contain E6 by exact binary-rank certificates. The [order-19 degree-four obstruction](im-results/vm6-degree4-agent27.md) excludes the remaining order-19 fourteen-core case by marked-point affine translation and core-code symmetry: 8190 core7 tuples are one orbit, and all 256 distance-five boards across core2/7 representatives contain E6. It also proves a general affine-fiber Schur-complement lemma for nonoptimal core intersections. For order19, the sharper coding-theory bound d<=7 (Rains–Sloane Table XIV) leaves degrees five and six only. The [distance-three core census and exclusion](im-results/vm6-core13-d3.md) gives exactly two order-13 distance-three E5-free classes (33 normalized graphs) and excludes all five-mask extensions on both. Thus both remaining order-19 cases require core distance >=4. Consequently any order-20 E6-avoider must have local minimum degree six or seven, with respectively an order-13 or order-12 E5-free core. Any order-21 E6-avoider must have local minimum degree seven and an order-13 E5-free core. These are candidate conditional reductions; independent reviews and novelty assessment remain pending. The exact value of R_vm(6) is unresolved.

## Distance-filtered core census for remaining cases

[Candidate complete census](im-results/vm6-core-census/README.md) reduces the remaining core search to 11743 order-12 E5-free classes of code distance >=4 (11679 distance4, 63 distance5, 1 distance6) and 1192 order-13 E5-free classes of distance >=4 (663 distance4, 529 distance5). It starts with the complete small E4-free cores, enumerates normalized order-12 extensions with verified core-code symmetry and exact distance/rank filters, then uses a new exact one-vertex extension criterion and explicit code equivalences to generate order13. The full reproducible source and inputs are linked there. These are candidate classification results awaiting independent review, not additional complete original problems; the Ramsey-six board exclusions at orders20 and21 remain open.

## General Ramsey bound and bicirculant exclusion

[Agent 37's general bound](im-results/ramsey-general-agent37.md): R_vm(k)=O((3/2)^k), and limsup R_vm(k)^(1/k)<=1.4622014... using the q-ary first LP coding bound. Candidate general improvement over the published 2^k-1, not the polynomial-growth conjecture. [Exact bicirculant census](im-results/vm6-bicirc-agent37.md) independently corroborates the lower 19 and proves no E6-free one-vertex extension of any order-18 two-nine-cycle graph, and no E6-free order-20 two-ten-cycle graph. Restricted, not a general upper bound. Independent review pending.
