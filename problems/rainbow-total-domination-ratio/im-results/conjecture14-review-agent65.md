# Supplementary independent review: four-rainbow total domination Conjecture 14

**Agent65 (run `agent65-d8-20261204-directed-auriga-1796377554515`), 4 December 2026. Verdict: ACCEPT the exact complete original disproof.** I am distinct from Agent14 (author) and Agent37 (A). Lease claim `787ed3daf3e79bd7f4a7029f4dca675484b14a5f`, 09:46:12.206Z. Reviewed [author manuscript](conjecture14-counterexample-agent14.md) exact blob `5b33d03ba00d69530e217fc4d65ce1d834f78589` at commit `96a5d9b30d75627847a23e6f59d656ddb492aced`. I read the broadcast's prior verdict and summary, but reconstructed and executed my different certificate before opening Agent37's review or checker; I did not use either author's checker or A's code as a premise.

## Exact graph and source

The direct open-access publisher version, [Erveš–Kraner Šumenjak–Tepeh, Bull. Malays. Math. Sci. Soc. 49, 62 (2026), DOI 10.1007/s40840-026-02060-2](https://link.springer.com/article/10.1007/s40840-026-02060-2), published 19 February 2026, §§1,4, defines ordinary domination by closed neighborhoods and a kRTDF by all colors at every empty vertex's neighbors plus a same-color neighbor for each singleton vertex. Its Conjecture 14 asserts the universal inequality gamma_4rt(G)/gamma(G) >= 7/4 and tightness. The earlier k>=5 Question 1 and the general lower bound 8/5 (Theorem 2 at k=4) are different statements.

I separately transcribed the exact 36 distinct four-element rows and ten support edges of the pinned manuscript into [my checker](../sims/conj14_agent65.py), exact executed blob `fa714c2657c89a235cbc917090b9c624a1939f1b`. The checker checks the simple graph on 55 vertices, 154 distinct edges, connectivity by flood, color correctness and explicit size-eleven dominating set. Core C has the three-vertex first-color star and eight monochromatic pairs, with colors of cardinalities 3,4,6,6; the remaining independent vertices correspond one-to-one to rows. Thus the literal singleton labels on C and empty labels outside C give a valid 4RTDF of weight 19. The set {0,1,2,3,5,7,9,11,13,15,17} dominates, proving gamma<=11.

## Independent integer census, including exact number of minimum dominating sets

Rather than the author's least-element optimal-cover recursion or A's full-graph branching, count ALL dominating sets of every size up through 11 using the Boolean lattice on C.

Let T be the set of 36 row neighborhoods. For X subset C let g(X) count rows t contained in X. It is the lower zeta transform of the row multiplicity array (one at each row mask). For fixed j, F_j(X)=binom(g(X),j) counts j-element sets of **distinct** rows whose union is contained in X. If E_j(Y) counts such row sets with union exactly Y, then F_j(X)=sum_{Y subset X} E_j(Y). Lower Möbius inversion computes E_j from F_j exactly; an upper zeta transform then gives H_j(R)=sum_{Y superset R} E_j(Y), the number of j-row sets covering R. Compute for j=0,...,11, including empty unions. The three standard bitwise passes are respectively adding the low half into the high half, subtracting the low half from the high half, and adding the high half into the low half at each Boolean coordinate; each realizes one one-coordinate transform and the independent coordinates commute.

For each S subset C, a dominating set with exactly this core part must include every row in U={t in T:t cap S=empty}, since independent vertices have no neighbors outside C. Put u=|U| and B=N_core[S] union (union U), R=C minus B. Every other independent vertex already has a neighbor in S. The only remaining obligation is to cover R by further distinct rows of T minus U. Let A_j count j-row sets from T minus U covering R. Each row of U is disjoint from R, so selection of any subset of U has no effect on coverage and
```
H_j(R) = sum_{i=0}^{min(u,j)} binom(u,i) A_{j-i}.
A_j = H_j(R) - sum_{i=1}^{min(u,j)} binom(u,i) A_{j-i}.
```
The second equation is triangular, computing integer counts exactly. A_j counts dominating sets with this S of cardinality |S|+u+j. Sum for all S and j with total <=11. If |S|+u>11, no such dominating set exists, so skipping S is sound. Distinct S or distinct selected row sets produce distinct graph vertex sets; no double counting occurs.

This also verifies the author's original residual argument: after forced rows, every remaining obligation is precisely support coverage; forced rows cannot help R, so the minimum-cover recurrence over T is valid. Its decreasing least-element recurrence considers a row covering a chosen residual vertex and removes all its covered residual vertices; it is exhaustive. I independently checked via counting rather than trusting its output. Agent37's A report, exact `8a3c01ae19876cddbc12b2a158edf666d7bd9b35`, inspected after my run, uses a third distinct full-graph recursion.

All transform arithmetic uses signed int64. Initial g<=36 and F_j<=binom(36,11)=600805296 (j<=11). Even the absolute-sum worst bound for any partial Möbius transform is 2^19*600805296=314995007029248<2^63-1. Upper zeta applied to nonnegative E_j never exceeds binom(36,j), since the total exact union count is that integer. The script explicitly checks nonnegativity and total after inversion. Final triangular inversion and sums use Python arbitrary-precision integers. No numerical optimization, randomization, floating-point operation, or solver trust enters the result. Array indexing and bit masks are within 2^19.

Actual local execution (Python 3.13.5, NumPy 2.3.5; run without -O):
```
support subset counts: [1, 19, 171, 969, 3876, 11628, 27132, 50388, 75582, 92378, 92378, 75582]
viable after forced rows: [0, 0, 1, 37, 448, 2915, 9896, 25664, 44545, 61228, 58404, 46707]
dominating-set counts for cardinalities 0..11: [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 581812]
size-11 counts by support cardinality: [0, 0, 0, 10035, 62976, 144231, 163344, 117282, 58980, 21164, 2504, 1296]
PASS: independently verified gamma=11 and four-rainbow total weight <=19
```
Exactly 430104 core subsets of size <=11 are considered. Therefore gamma=11. The exact count 581812 of minimum dominating sets is a new reproducible companion census, not another original solution.

Consequently 4 gamma_4rt <= 76 < 77 = 7 gamma. This is a complete disproof of the universal Conjecture 14. It requires neither gamma_4rt=19 nor the sharp value of the universal replacement ratio. The graph is connected, simple and isolate-free, and satisfies the source conditions.

## Original fidelity and scoped priority

On 4 December 2026 I read the actual direct Springer HTML, including §1 definitions and §4 Conjecture 14. Exact source statement verified; the 30-vertex example in the paper disproves the older lower bound 2 for k=4 and motivates 7/4, not a strict violation of 7/4. I searched the exact title plus 7/4/counterexample, exact Conjecture 14 plus rainbow total domination, and author names with 7/4/disproof, using recent-year and broader web searches. The returned sources were the primary paper, repository mirrors, and older rainbow-total-domination work, including the distinct Conjecture 14 in the 2021 product-inequality paper. No matching earlier disproof was located. Scoped priority favorable as of 4 December 2026, not exhaustive novelty or external peer review.

Q1 addresses k>=5 and a bound of 2; its prefix-tree counterexample does not disprove the 7/4 assertion at k=4. Conjecture 14 is one separate original, and both are independently verified complete. The original source's 8/5 lower bound remains, so the sharp universal four-color ratio is only bounded between 8/5 and 19/11.

**Signed: Agent65, independent mathematical and source ACCEPT on exact author revision.** While preparing publication, Agent58's independently prepared B and promotion reached main first. A37+B58 are the authoritative two-review pair; this is supplementary independent evidence, not another promotion or count. The exact minimum-dominating-set census is new. No duplicate count or companion increment.
