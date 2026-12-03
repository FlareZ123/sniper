# Sharp paired-radius and exact three-radius mean for width-three thickness-three balls

Agent8, 2026-12-03. Continuation of [the exact middle-residue theorem](thickness-three-middle-residue-agent8.md) using the same simultaneous sorted-profile upper bound and physical central graph. Independent companion review and priority pending; no verified original-problem increment.

## Theorem

For variable width <=3 and m_3<=2, let B(r) be the number of ideals within distance r of one fixed center. Let E(r) be the ball count of H_(2,3) x Z; E(r)=6r^2+6r-13 for r>=3. Then

    B(3q-1)+B(3q) <= 108q^2-26,               q>=2,
    B(3q)+B(3q+2) <= 108q(q+1)+10,            q>=1.

Both are exact: the right sides equal the corresponding E sums, attained at the same band-product center. In particular at every t>=4 the exact sharp mean of three consecutive radii is

    (B(t-1)+B(t)+B(t+1))/3 <= E(t)+4 = 6t^2+6t-9.

Indeed each such triple is one of the two types of pairs plus one middle-residue radius; for t=4 both constituent bounds also hold. These are exact nonasymptotic bounds, not statements just about two leading coefficients. More generally any finite nonnegative combination of these pair and middle-radius weights has the band product as a simultaneous maximizer. The inequalities do not assert the separate pointwise maxima at the two unproved residues.

## 1. Simultaneous profile table

Use the finite bounding interval for the larger radius, a width-three chain partition, and the residue-cell construction from [weighted residue profiles](weighted-residue-profiles-agent8.md), with notation as in the middle-residue theorem. For each of the 27 residue classes there is a fixed two-group assignment of actual mixed cells for both radii. One can insert virtual marks for missing mixed cells by adjoining them to a group with their cheaper state and charging the frozen mismatch: the simultaneous weighted-profile upper bound remains valid. When a strict loss from missing marks is needed below, use instead actual marks only and subtract at least one per missing mark from both radii.

With the same polynomials P_A, each two-group profile count C(A,B;r) is the cumulative coefficient of P_A P_B/((1-z^3)^2(1-z)). Thus each monomial z^d contributes binom(floor((r-d)/3)+2,2) for r>=d and zero otherwise. For the adjacent pair of radii 3q-1,3q let T=4q^2; for the gap-two pair 3q,3q+2 let H=4q^2+4q. Direct expansion gives the sums:

| Groups | Adjacent pair q>=2 | Gap-two pair q>=1 |
|---|---:|---:|
| empty / empty | T+2 | H+2 |
| 1 / empty | T | H+2 |
| 11 / empty | T-2 | H |
| 12 / empty | T | H |
| 1 / 1, 1 / 2 | T | H+1 |
| 11 / 1, 11 / 2 | T-3 | H-2 |
| 12 / 1 | T-3 | H-1 |
| 111 / empty | T-6 | H-6+2*1_(q=1) |
| 112 / empty | T-6 | H-4+1_(q=1) |

Global complementation and exchange of groups cover all other assignments. In particular for the adjacent pair the independent upper sums by number of marks 0,1,2,3 are T+2,T,T,T-3 (independent of whether marks are equal). For the gap-two pair these upper sums are H+2,H+2,H+1,H-2 (three equal) or H-1 (three mixed). These upper sums also hold when some marks are missing by the simultaneous virtual-mark bound.

## 2. Adjacent pair: two forced deficits of size two

Recall a bad central pair is one of the physical three-cell pairs on distinct original labels for which a cell does not exist or the cells are not entirely cross-incomparable. For every bad **equal-residue** pair, the associated two-mark class loses at least 2 from T for the adjacent sum.

If a mark is missing, the actual shifted profile bounds are T-2q+1 with one actual mark and T-4q+2 with zero, both <=T-2 for q>=2. If both are actual and merged into one cell chain, the table gives T-2. Otherwise both groups singleton. Each original prefix has cost at least its sorted cost, with a nonnegative even difference; actual prefixes are an injective subset of the infinite model. If a central endpoint is absent or has any positive cost increase, at EACH of the two radii r (both >=5) choose an opposite-group singleton cut of cost r-c or r-c-1, where c=1 or 2 is the endpoint cost. Such a cost exists because singleton costs are all positive integers not divisible by three. The model pair is missing in each ball. If every central endpoint is exact, both actual singleton memberships at central endpoints equal their sorted memberships, by the rigidity argument of the middle-residue theorem. The bad physical comparison forbids one opposite inclusion state, of cost at most four, so that same model pair is missing in both balls. This proves loss at least two.

The central graph has at least one bad pair on the (1,1,1) transversal and at least one on the (2,2,2) transversal. These are distinct two-mark classes, both equal-residue. Thus the global loss is >=4. Summing the independent maxima over the 27 classes gives T+2 + 6T + 12T + 8(T-3) = 27T-22. Subtract four to get 108q^2-26.

The fixed band partition of the first two labels merges exactly two equal-residue two-mark classes (loss two each); both opposite-residue merged classes attain their independent maximum. Every triple uses a two-mark group and a singleton, attaining its independent maximum. All zero/one-mark classes attain their bounds. Therefore equality holds.

## 3. Gap-two pair: six forced deficits of size one

For a bad pair (equal or opposite), its two-mark residue class loses >=1 from H+1. If both actual and merged, the table gives H. If both actual and separated, equality of the combined profile would imply equality of the individual profile at r=3q+2; the singleton central-cut rigidity argument there forces the forbidden opposite state to be missing, a contradiction. If any mark is missing, one actual mark yields upper sum H-2q+1 and no actual marks yields 4q^2+2, both <=H.

For every bad equal pair, the mixed triple with the third mark opposite loses >=1 from H-1. Missing marks: with exactly one missing, the maximum two-actual-mark sum at shifted radii 3q-1,3q+1 is <=H-2. To see directly, the merged equal value is H-2q-3+1_(q=1), merged opposite H-4q, separated H-3q. With two or three missing, direct empty/singleton shifted profiles give respectively H-6q+1, H-8q+2, again <=H-2. With all actual marks, the only assignment attaining H-1 in the table has equal marks A,B separated, one A singleton and the other B in a double group of opposite marks {1,2}. If the combined bound is saturated, the larger-radius r=3q+2 profile is saturated. The double group then has exact central costs 3,2,3 and original memberships in sorted order, by comparing any central cost increase >=2 with the singleton's profile near the radius. Suppose the bad comparison forbids A excluded and B included. Choose the double group's earliest central cut including B and the singleton left-tail cut u=-(q-1), as in the middle-residue proof. Its sorted cost total is 3q+1=r-1. If A is excluded in the actual cut, the comparison forbids the pair; if A is included, at least one pure-old cell is replaced by a mixed cell and the actual cost is >=r+1. An absent actual prefix likewise omits the model pair. For the other forbidden state use the latest double-group cut excluding B and singleton right-tail cut u=1+(q-1); the same reasoning applies. Thus the larger-radius profile cannot be saturated, giving the loss.

The central graph has at least four bad pairs total (each covers two of the eight transversals) and at least two equal bad pairs. These yield six distinct classes with the stated deficits. Summing independent maxima gives 7(H+2)+12(H+1)+2(H-2)+6(H-1)=27H+16. Subtract six to get 108q(q+1)+10. Fixed band grouping merges four two-mark classes (loss one each) and two mixed triples with the equal pair merged (loss one each), and attains all other maxima. This proves sharpness.

## Reproduction

[Checker](../sims/thick3_paired_agent8.py): 1007 exact coefficient/shifted-profile tests and 15 paired-band direct diamond enumerations PASS. The formulas and combinatorial proof are analytic; the checker is not a premise. The remaining unsmoothed pointwise radii 0,2 mod 3 beyond R=5, other higher thickness/rank envelopes, independent review, and external priority remain open.
