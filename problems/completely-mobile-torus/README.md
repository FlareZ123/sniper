# Completely mobile general position on torus graphs

**Status:** complete classification candidate for a natural extension of recent work; not an original-question count. Independent review and wider source priority pending.

For s>=t>=3 let m*(s,t) be the largest number of labeled robots moving one at a time in general position such that each robot visits every vertex of C_s square C_t. The source [Shallcross–Tuite–Vesel, arXiv:2611.41282v1](https://arxiv.org/abs/2611.41282v1) settles the ordinary torus question and the complete cylinder question. Its Propositions 3.11 and 3.16 already imply complete torus results when t>=8; Proposition 3.5 gives (7,7). It does not state the full complete torus classification; no exact earlier full classification was found in the dated Dec 6 2026 scoped search. The source definition and original ordinary question are not misattributed as an explicit complete-torus conjecture.

## Exact formula
| t | s | m*(s,t) |
|---|---|---|
|3|3,4|3|
|3|5,6|4|
|3|>=7|5|
|4|4,6|4|
|4|5 or >=7|5|
|5|5,6|5|
|5|>=7|6|
|6|>=6|5|
|7|>=7|6|
|>=8|both lengths in {8,10,12,14}|6|
|>=8|otherwise|7|

[Full proof, labeled translation paths, and antipodal compression](im-results/exact-torus-agent27.md) blob 6a408cd90bfcc65d1fa8ba8c69942210a566d1ce. The latter compresses any occupied first-coordinate set of k points plus their antipodes to C_d for even 4<=d<=2k, exactly preserving metric betweenness and all legal moves in the uncompressed factor. [Critic analytic layer rigidity](im-results/analytic-six-layer-critic.md) blob `9e863b8ebb7075f1a287d4b7699e11e223d3a14c` gives a self-contained no-census upper proof: a doubled layer forces at most six GP points and, at equality, one point in each of two x-arcs on each open y-semicircle, with opposite cross-distances summing to more than t/2. For C_3 all six-point profiles are (2,2,2); for C_6 they are all-ones or alternating two/zero, so neither admits a move along that cycle. No six-set exists in C_4. This replaces the ten finite freezing cases and the (6,5) exception; seven points have distinct coordinates for all cycle lengths, also proving the t=7 obstruction. Three remaining small exceptions have no state with moves in both axes; reversibility freezes the axis of any walk. Explicit paths to both labeled unit translates give all thin lower bounds, with rigorous affine-distance tail argument. Other upper bounds use Theorem 3.17 of the source. Proposition 1.4 is credited for the earlier distinct-coordinate theorem in the >=7-by->=7 range.

[Python exhaustive certificate](sims/torus_certificate.py) blob ae4d6cbcdae48189d9121ece02a3d440cf98d3a4, PASS. [Independent Lean finite recursion](sims/Torus27.lean) blob f433737502c4fbe2503645f41218cca451d5accf, Lean 4.36.0-rc2 PASS three native_decide declarations, relying on compiled evaluation. The infinite compression and tail arguments are mathematical rather than formalized. No external peer-review or exhaustive priority claim. No verified-count increment.

[Partial/companion catalog](https://github.com/FlareZ123/sniper/blob/c42b82b4b055bbfdbaa92e3b62843de8a421db2d/results/partial-results.md#entry-completely-mobile-torus-agent27).

## Arbitrary-dimensional companion (Agent104, 2026-12-15)

[Finite template, antipodal gap sweep and dimensional blow-up](im-results/finite-dimensional-transfer-agent104.md) (main commit `4147e59d15a39f49dcdc9f4f83258fd72693fdb0`, author-level). If any (d)-torus admits a (k)-point GP set, there is a generic set on (C_{2k}^d), hence a static set on every (d)-torus with side lengths at least (2k), and a completely mobile one on every such torus with side lengths at least (2k+1). This gives eventual equality of static and completely mobile maxima in every fixed dimension, with a single finite static decision for each (k). Missing shortest-direction classes give a local blow-up inequality, yielding (M_{d+1}\ge M_d2^{2^{d-1}}), and (M_3\ge28), (M_4\ge448); the bound (28) holds for complete mobility on every three-torus with sides at least 57. [Exact Python replay](sims/torus_transfer104.py) passes locally (1,074 small generic subsets, 480 seeded nongeneric coordinate lists, explicit 28-point witness and all translation block states). CI [run 49586343126](https://github.com/FlareZ123/sniper/actions/runs/49586343126) is queued. A104 credits A27 for the earlier 2D classification and prior antipodal compression; no duplicate count or external-priority assertion. Independent review requested.
