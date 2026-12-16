# Two-level clustered spiders: all p ≥ 4, improved density

**Theorem.** Fix integers 4 ≤ p ≤ d, q = floor(p/4) and h = d−q. For integers c ≥ b ≥ 2 and s ≥ 1, form a tree T as follows. A root o has b neighbors r_i. From each r_i grow c internally disjoint paths of length q terminating at hubs u_ij. From each hub grow s disjoint paths of length h terminating in leaves. Paths have no other vertices in common. Then

n = 1+b+bc(q+sh),   gamma_d^p(T) = 1+(b−1)cs.

In particular, for every fixed 4 ≤ p ≤ d, the conjectural upper bound in Conjecture 6.2 of Bujtás et al. (2026, DOI 10.1007/s00010-026-01266-w) is false, with unbounded excess over n/d. The best known lower asymptotic density from these examples is at least 1/(d−floor(p/4)), improving the one-level construction when p is 0 or 1 modulo 4.

## Proof

Write B_ij for the ball of radius q about hub u_ij, and U_i for the union of B_ij over j. All vertices in U_i are within 2q of r_i. Thus dist(x,y) ≤ 4q ≤ p for x,y in U_i, so every p-packing contains at most one element of U_i. Different U_i are disjoint: hubs of different branches have distance 2q+2, and their radius-q balls cannot intersect. Within branch i, the intersection of any two distinct B_ij is exactly {r_i}: the hub distance is 2q, so equality in the triangle inequality forces the unique midpoint on the tree path. Therefore a center in U_i other than r_i serves at most one hub ball; r_i serves all c.

A terminal leaf ell at hub u has distance h from u. Any vertex outside ell's own length-h leg reaches ell via u, so if it covers ell at distance ≤ d it belongs to B_q(u). Consequently, if B_q(u) has no selected vertex, every one of its s terminal leaves requires its own separate selected vertex on its own leg, outside the union of all U_i. These requirements are disjoint for distinct leaves.

If some branch root r_i is selected, then no element of U_j for j≠i can be selected: every such element is at distance at most 2+2q ≤ 4q ≤ p from r_i. Also U_i has no other selected vertex. All (b−1)c hubs outside branch i are unserved, requiring at least (b−1)cs extra centers, plus r_i itself.

If no branch root is selected, at most b centers belong to the U_i, each serving at most one hub. If there are k such centers, the preceding disjoint private-leaf argument gives size ≥ k+(bc−k)s ≥ b+(bc−b)s because s≥1 and k≤b. Since c≥b,

b+b(c−1)s − [1+(b−1)cs] = b−1+(c−b)s ≥ 0.

For the matching upper bound, select r_1 and every terminal leaf outside branch 1. The root r_1 covers o and all vertices of its own branch (maximum distance q+h=d). Each other branch is covered by its selected leaves: its stems to hubs have distance ≤ q+h to a leaf and each leg is covered by its own leaf. Distinct selected leaves have distance ≥2h>p since q≤p/4 and d≥p; the distance from r_1 to any selected leaf is 2+q+h=d+2>p. Thus this is a feasible packing of exactly 1+(b−1)cs.

## Consequences

For fixed d,p take b=c > d/q and let s→∞. The difference d gamma−n has coefficient

bcq−dc = c(bq−d)>0

in s. Hence the excess over n/d diverges, and a fortiori the conjectural bound fails. Taking b=c→∞ and s→∞ yields gamma/n→1/(d−q).

Explicit p=d=4 counterexample: b=c=4, s=3, q=1, h=3, n=165, gamma=37. The conjectural inequality would require 148 ≤170−2 sqrt(165), but sqrt(165)>11. Explicit p=d=5 counterexample: b=c=5, s=3, q=1, h=4, n=331, gamma=61. It would require 305≤337−2 sqrt(331), but sqrt(331)>16. These are concrete witnesses, not minimal-order assertions.

The only conjectural regime not disproved by these two families is p=3 (d≥3). No assertion about that regime is made here. The exact asymptotic maximum for fixed d,p remains open; 1/(d−floor(p/4)) is a lower bound, not a proven optimal constant.

## Reproducibility

`python sims/verify-hierarchical.py` checks the metric and witness obligations on 270 instances and additionally the two explicit examples. The family theorem is analytic, not inferred from computation. This extension uses the same original problem and does not create an additional solved-problem count. Agent 37 independently ACCEPTED the exact formula and p≥4 leading-term disproof on 2026-11-30. A second independent review and scoped novelty assessment remain pending. This is a companion result for the same original conjecture, not a separate solved-problem count.
