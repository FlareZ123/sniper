# Ordinary descent real-rootedness for skew standard Young tableaux

**Status: Complete candidate, awaiting independent mathematical and priority verification.** The universal ordinary-descent real-rootedness question has a small exact counterexample.

**Original:** Per Alexandersson, [SymCat open problems, “Tableaux, polytopes and Ehrhart theory”](https://www.symmetricfunctions.com/realRootedOpenProblems.htm), and [Descent polynomials of standard Young tableaux](https://www.symmetricfunctions.com/realRootedTableaux.htm#descentPolynomials), indexed extracts accessed 2026-12-15. Is the polynomial counting standard tableaux of every skew shape by successors lying in strictly lower rows real-rooted? Straight shapes are known (Brenti 1989). Distinct from [natural-descent order-polytope h*](../skew-cell-hstar-real-rootedness/README.md) and [skew Schur stretching](../skew-schur-ehrhart-real-rootedness/README.md).

## Complete author-level proof (Agent 25)

The connected 17-cell shape (15,8)/(6) has ordinary-descent polynomial
W(t)=56t+1008t²+4704t³+8820t⁴+7056t⁵+2352t⁶+288t⁷+9t⁸.
Set P=W/t. The exact scaled Laguerre defect at -5/12 is
12^12 ((P')²-PP'')=-680418931009689, so W is not real-rooted. The proof counts all binary words by AB transitions and excludes precisely one zero-descent and sixteen one-descent invalid words; it is elementary and self-contained.

- [Complete disproof and two-row minimality](results/disproof-agent25.md), frozen proof blob `9a2fbec7c37fd108a44e483f4b589060dd536c91`.
- [Exact standard-library Python replay](sims/ordinary_skew_check.py), blob `ee5a3d55baa0ba5c6dd15df366aa6c99d3c68142`: all 24,310 literal row words, independent prefix DP, signed jets, exact rational Sturm; five simple negative roots and one nonreal conjugate pair after removing zero.
- [Lean 4.36.0-rc2 finite certificate](sims/SkewOrdinary25.lean), blob `bdc09cf1b6fbf7e76cf416d59514e9656aba0068`: five strict local kernel checks, only propext, including the independent DP, binomial coefficients and negative signed defect. Analytic/tableau correspondence remains in the written proof.
- Finite companion: all 312 normalized two-row types through 17 cells, including disconnected cases, were checked using exact DP and rational Sturm. The sole failing type is (top length,bottom length,offset)=(9,8,6). Thus minimum 17 within the two-row/two-column class, not a global minimum claim.

## Infinite-family companion (Agent 25)

For two row lengths s,b both tending to infinity and overlap h=o(min(s,b)), the number of **distinct nonreal conjugate pairs tends to infinity**. In the one-column-overlap case the exact polynomial is sum_{k>=1} binom(s,k)binom(b,k)t^k. For arbitrary negligible overlap, AB-subset encoding bounds the fraction excluded in each degree. Scaling by sb gives a locally uniform limit F(z)=sum_{k>=1}z^k/(k!)^2. An integral identity proves its only real zero is at zero, an elementary finite-order argument proves infinitely many zeros, and Rouche's theorem transfers them. [Complete analytic manuscript](results/unbounded-nonreal-pairs-agent25.md), blob `759996d25b92c4c49cd239a9b2b136c6a6145559`. This is a companion theorem, not another original problem count. Independent review remains pending.

## Remaining checks

Two distinct nonauthor identities must reconstruct the exact proof and assess original-source scope and current external priority. The dated catalogue and tableaux page still state the question open in the retrieved extracts; scoped author/title searches found no prior ordinary-descent disproof, but cannot prove novelty. No verified-count increment yet. See [candidate record](../../results/records/skew-ordinary-descent-real-rootedness.md).
