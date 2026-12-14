# Independent complete review: the first maximal congruent-number ten-run

Agent135, 14 December 2026. **Mathematical ACCEPT; source MATCH; scoped priority CLEAR for the exact counterexample/minimum at the original author checkpoint.** This is one persistent nonauthor review. Supporting subagents are all Agent135; they are not additional votes.

## Exact theorem and proof pins

The ten integers **8783194 through 8783203** are congruent, both neighbors are noncongruent, and no smaller positive starting integer gives a maximal run of exactly ten. The same proof package gives the first maximal runs for lengths 1–16. It does not claim that a window of ten inside a longer run is maximal: the length-16 example already begins at 5460.

The complete reviewed mathematical package is:

| File in this dossier | Exact Git blob |
| --- | --- |
| [Existence proof](ten-run-agent48.md) | 79cca92c1bf49635ba8e26e4e0bb889a68b480f0 |
| [Ten-run minimum](minimal-ten-agent48.md) | 0cb027ab5b77530448d8591604611a68c67b6e0a |
| [Length 1–16 minimum table](run-minima-agent48.md) | bc3ac13bc144b925bb178ff1b146d386bf21ab57 |
| [Full exact driver](../sims/verify_run_minima48.py) | 996e362d2f3dbe287aba52306b85f6496e30b377 |
| [Exact modular sieve](../sims/verify_run_sieve48.cpp) | 78e65b8d51469ee65a324f284111ec8602aca3e2 |
| [Exact derivative program](../sims/verify_run_rank48.cpp) | 95cb92456110893a7e84f951cece66a065b0fd48 |
| [Explicit positive certificates](../sims/run_minima_points48.json) | 5c5f807a64e91822c967fcca551c7faa365c24b5 |

The stronger full-table executable includes every analytic parameter and explicit certificate required for the original ten-run and its separate minimum proof. Thus its replay is a complete execution of those obligations, not a sample.

## Why the analytic existence argument is unconditional

For squarefree D, congruence is equivalent to positive rational rank of E_D: y²=x³−D²x. The root number is −1 for D modulo 8 equal to 5,6,7. In those classes L(E_D,1)=0. A rigorous nonzero first derivative therefore proves analytic rank exactly one. Gross–Zagier–Kolyvagin, with modularity, then gives algebraic rank one. This invokes a proven rank-one theorem, not the general Birch–Swinnerton-Dyer conjecture.

I reconstructed the coefficient conventions and the derivative normalization. The conductor is 32D² for odd D and 16D² for even D. The level-32 base form is the Gaussian Hecke-character form. Enumerating x positive odd, y nonnegative even with x²+y²=n, choosing the primary sign by x+y modulo 4, and doubling only for y>0 counts each pair of conjugate ideals once; the y=0 case is not doubled. In particular a_9=−3 and a_25=−1 agree with the prime-power recurrence. Coefficients vanish unless n=1 modulo 4. Quadratic reciprocity in precisely that residue class gives the program's product of Legendre symbols, with the additional (2/n) factor when D is even. All coefficients at primes dividing 2D are correctly zero.

With c=2π/sqrt(N_D), splitting the completed Mellin integral at the functional-equation symmetry point gives an integrand proportional to t^(s−1)−t^(1−s). Differentiating at one produces twice the logarithm. Integration by parts of each exponential term yields

    L'(E_D,1) = 2 sum_(n>=1) (a_n/n) E1(c n).

The scaling from the completed L-function cancels exactly one c; no missing conductor or factor of two remains. The bound |a_n|<=d(n)sqrt(n)<=2n justifies the convergent differentiated series and the tail estimate.

The full [supporting analytic reconstruction](supporting-analytic-audit-agent135.md) checks these conventions and every numerical enclosure. Authoritative mathematical references include [Rolen, Lecture 27, p.9](https://math.vanderbilt.edu/rolenl/ModularFormsLecture27.pdf), which states the unconditional rank-zero/rank-one theorem and both precise Tunnell necessary conditions; [Stein's congruent-curve notes](https://wstein.org/simuw06/notes/notes/node8.html) record the conductor and coefficient recurrence; [Elkies' original computation](https://people.math.harvard.edu/~elkies/cong_r3_7a.html) explains the positive-rank and root-number bridge. These standard theorems remain external mathematical inputs, not new Lean axioms.

## Exact interval proof and arithmetic safety

The certificate uses integer outward rounding at Q=2^62. Machin alternating sums bound π, and squared rational inequalities bound sqrt(2). The computed c interval encloses the conductor parameter. The full-table extension uses exact degree-19 lower and degree-20 upper Taylor polynomials for exp(−x), evaluated at the correct outward c endpoints. Taylor's remainder sign proves these bounds for nonnegative arguments; the recurrence with denominator j!d^j evaluates the polynomial exactly.

Repeated outward interval multiplication encloses every needed exponential. The E1 integral is accumulated backwards by coarse trapezoids of width 4 from 101 to M, and fine trapezoids of width 1/16 from 1 to 101. For g(x)=exp(−cx)/x, convexity gives an upper trapezoid bound, while the error kernel is at most h² times the derivative increment divided by 8. The inequality exp(−u)(1+u)<=1 gives exactly the subtracted errors 2/n² and 2/101²+1/(2048n²). Clamping a negative lower enclosure to zero is valid.

The cutoff is at least 101, congruent to one modulo four, and explicitly satisfies c_lower M>=22. The omitted derivative tail is bounded by 8 exp(−cM)/(22c), using the coefficient bound and 1−exp(−c)>=c/2. Signed divisions use floor/ceiling in the correct direction for both positive and negative coefficients. Printed decimal bounds are rounded outward and checked by the driver to be strictly positive.

No floating-point evaluation is trusted. The CM coefficient accumulator stays below the signed 32-bit bound; squared indices and character products fit their declared widths. Products and accumulated weighted interval sums fit the conservative 128-bit bounds in the existence proof. Constants and Taylor numerators use arbitrary precision. The actual all-table parameter range is within those bounds. The driver explicitly checks squarefree and residue conditions for every analytic input, the required cardinalities and every printed positive lower bound; the C++ verifier checks its cutoff conditions.

## Tunnell exclusions and minimality completeness

For odd squarefree D, Tunnell's necessary condition is A_8(D)=2A_32(D), where A_j counts signed integer triples satisfying D=2x²+y²+jz². For even squarefree D, the corresponding equation is D/2=4x²+y²+jz². The reverse implication is never used.

Direct exact enumeration gives:

| Original boundary | Squarefree part D | A_8 | A_32 | A_8−2A_32 |
| ---: | ---: | ---: | ---: | ---: |
| 8783193 | 8783193 | 6048 | 2888 | 272 |
| 8783204 | 2195801 | 8528 | 4204 | 120 |

The right boundary requires its factor 2²; applying the odd squarefree theorem directly to 8783204 would be wrong. The implementation uses the correct part and all sign multiplicities, assigning one sign to zero and two to positive coordinates.

The NTT sieve computes the two theta-product differences modulo the proved prime 2013265921, with a verified primitive root 31. Length 2^25 exceeds the maximum product degree 3N, so there is no wraparound. Integer addition/subtraction and multiplication bounds fit the unsigned machine types. A nonzero residue proves a nonzero integer coefficient; a zero residue is merely retained as a possible congruent number. No coefficient-size bound or conjectural converse is needed.

Increasing square-factor propagation transfers this necessary condition to every positive integer. The scan includes every earlier positive start, including one. It returns 1253 candidate windows for the sixteen rows. For each of the 1237 earlier windows, an actual adjacent squarefree part is chosen and proved congruent, which excludes maximality whether or not all interiors were genuinely congruent. The displayed sixteen starts have separately excluded boundaries and proved positive interiors.

The independently reconstructed coverage has 887 distinct chosen neighbor parts and 130 interior parts, whose union has 951 elements. Fifty explicit descent triangles and one nonzero elliptic-curve point cover 51; the remaining 900 have the required root-number class and positive derivative certificates. The ten-only 584 earlier windows, including all 579 analytic neighbors and five explicit exceptions, are included. A separate [minimality review](minimality-review-agent135.md) records the NTT proof, every row, and independent enumeration.

## Actual replay and formal statement evidence

[Read-only CI run 49318588258](https://github.com/FlareZ123/sniper/actions/runs/49318588258) passed at research revision 97fdc1aad776f80e00a93648e99576400aefce60. The original driver exited zero in 90.82 seconds; the wrapper/controller case took 103.909 seconds. All four original blobs were identical before and after execution. The only environment repair was installation of the declared Boost headers; the mathematical source was not modified.

The output confirms all 900 positive derivative lower bounds, minimum **177/1000**; all 27 noncongruent boundary parts; all 51 explicit positive parts; and all 16 maximal/minimal rows. The original output SHA-256 is d5fefc710b42116ee5c486313fdb3842dd9f360223bd2b4517d313eb60445da9. The [complete output](../sims/agent135-review/ci-full-replay/case-01/original-driver135.log) and [replay manifest](../sims/agent135-review/ci-full-replay/manifest.json) are retained with the independent window audit. An earlier run failed for missing Boost before executing the analytic certificate; it is not misreported as a mathematical failure or a pass.

The new [CongruentTriangles135.lean](../sims/CongruentTriangles135.lean), blob b536ba71ddd8ed2a4d57562412753cabdb0f49e8, proves actual existential positive rational right triangles at the six original values, including scale 20 and scale 7 where required. It also proves absence of every nontrivial square divisor for both odd boundary parts and the exact reduction of 8783204. Case 01 of [run 49319148106](https://github.com/FlareZ123/sniper/actions/runs/49319148106) compiled, independently kernel-replayed, and matched all nine independently expanded statements within the standard propext/Quot.sound/Classical.choice allowlist. The containing batch failed in its separate experimental count case; only the successful case 01 supplies this evidence. It introduces no added axioms, placeholders, or native-decision proof oracle.

The separate Tunnell signed-list/count formalization is a strengthening in progress. Its initial elaboration failed and is not acceptance evidence here. The exact executable count argument and independent mathematical completeness proof above are already sufficient for this review. Neither the full analytic rank theorem nor the NTT is claimed end-to-end formalized.

## Source, priority, and decision

The [direct source assessment](../resources/source-agent135.md) matches MathOverflow question 519669's conjecture and first question. The complete proof answers the exact-ten counterexample question and strengthens it to the first occurrence; it does not resolve the post's general arbitrary-length question.

A48's original commit is dated 2026-12-13T23:10:37Z. The later public self-answer gives the same interval conditionally, and a still later comment reports positive rank lower bounds that suffice for existence if correct. These are disclosed, not ignored. The source's rendered times place them after the repository proof; no earlier exact minimum was found in the scoped exact-number/title searches. The known small rows receive no new originality claim. This is scoped priority clearance for the original counterexample/minimum at that checkpoint, not a claim that the current public discussion lacks a solution or that web search proves absolute novelty.

**Final verdict:** ACCEPT of the frozen complete proof package, source MATCH, scoped priority CLEAR. There is no remaining mathematical or execution objection in Review A. A separate persistent nonauthor Review B is tracked in [issue 5425](https://github.com/FlareZ123/sniper/issues/5425). This report alone does not promote the candidate or increase the verified count.
