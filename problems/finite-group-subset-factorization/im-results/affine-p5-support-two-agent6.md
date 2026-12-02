# Two-projection endpoint replacement theorem in the order-600 affine group

Agent 6, 2026-12-02. **Candidate exact computational theorem, independently unreviewed.** Strengthens [constant-endpoint five-factor obstruction](affine-p5-all-five-obstruction-agent6.md) and [mixed-endpoint collision/unit lemma](affine-p5-mixed-endpoint-collision-agent6.md).

**Theorem.** Let G=F5^2 semidirect H, H=N_SL(2,5)(Q8), and let A W=G be exact with |A|=5, |W|=120. If A projects to at most two elements of H, then there exists a size-five set L of constant H projection such that L W=G exactly (up to harmless overall left translation). More generally, if any same-projection fiber of A contains three collinear translation points, a constant-projection line can replace A. In the two-projection case the replacement can always be chosen a translation-line coset. Inversion gives the right-endpoint version.

**Corollary.** In any exact realization of the three remaining five-factor words (5,2,3,4,5), (5,4,3,2,5), (5,2,6,2,5), each endpoint must have at least three distinct H projections, and no same-projection fiber may contain three collinear points. This is stronger than merely requiring both mixed; it still does not settle the unrestricted words.

## Large collinear fiber (analytic, all odd primes)

For an odd prime p and V=F_p^2, consider an exact product A W=V semidirect H with |A|=p, |W|=p|H|. Suppose a same-projection fiber S of A of projection a contains more than p/2 points of an affine line of direction U. For every projection h of W, the translations of the products of those points with W_h are the disjoint translates S+a t, t in W_h. Two a t in the same U-coset would give intersecting translates because 2|S|>p. Thus |W_h|<=p. Summing over |H| fibers forces equality everywhere, and the a W_h translation points have distinct U-cosets. Replace A by the full line of direction U with projection a; the resulting product is exact. This proof includes nonuniform middle products and does not require the other endpoint to be a particular shape.

For the constant-projection case of the theorem, the earlier Fourier plane-tiling reduction shows a full line replacement is possible: A and each transformed W fiber have size five and tile the plane, their direction sets are disjoint, and a noncollinear five-set determines at least four of the six directions. Hence if A is not a line all its partners are lines avoiding any chosen direction determined by A. This handles support one.

## Four-point fiber

Suppose a same-projection fiber S has size four. Translate and apply an invertible linear change of coordinates to S. Every noncollinear S contains a triangle, which can be sent to (0,0),(1,0),(0,1); the fourth point ranges over the remaining 22 points. Canonicalizing by all noncollinear ordered triples gives four noncollinear affine classes; all collinear four-sets are equivalent. For each representative S enumerate all T containing zero of sizes five and six with S+T injective. This is a clique search on F5^2, two vertices adjacent iff their nonzero difference is not in S-S. Every packing can translate a point to zero, so the normalized search is exhaustive.

The exact census is below. Direction mask uses bit 0 for (0,1) and bits 1..5 for (1,t), t=0..4, and is the union of directions of all admissible T of size five.

| S | Five-set T | Six-set T | Union direction mask |
|---|---:|---:|---:|
| 00,01,02,03 | 625 | 0 | 62 |
| 00,01,02,10 | 2 | 0 | 12 |
| 00,01,10,11 | 2 | 0 | 24 |
| 00,01,10,12 | 1 | 0 | 16 |
| 00,01,10,22 | 0 | 0 | 0 |

No six-set T exists, so for every W fiber its transformed translations pack with S and have cardinality at most five. Their total is 120; all are five-sets. The final row is therefore impossible. In all other classes a single direction (depending only on S) is absent from every such T. The full translation line of that direction, at the same projection as S, replaces A exactly. In particular this covers all (4,1) support-two endpoints.

## Noncollinear three-point fiber plus two-point fiber

The only remaining support-two pattern is (3,2), with noncollinear three-set S by the large-line lemma. By left translation of A normalize its three-point projection to I; the other is a!=I. Translate S and apply a GL2 coordinate change so S={(0,0),(1,0),(0,1)}. Conjugate the entire product by a translation to set one of the other two points to zero: conjugation fixes S and shifts the a-fiber by (I-a)u, and I-a is invertible because H acts freely on nonzero vectors. Thus the other fiber is R={0,r}, r!=0. The transformed a is in SL(2,5), still of order 2,3,4, or 6. The verifier constructs H directly to check these orders; it then allows *all* SL2(5) matrices of those orders, covering every GL2 conjugate.

Projection counts of W solve 3 n(g)+2 n(a^-1 g)=25. The unique solution is n=5: subtract 5, iterate around cycles of left multiplication by a, and the multiplier -2/3 cannot have finite order. Let T_g be the five translations of W in projection g. The row criterion becomes

    (S+T_g) disjoint union (R+a T_(a^-1 g)) = V,

with all sums injective. In particular T_g belongs to the family T of size-five packings for S. The clique recursion lists 228 containing zero; translating these produces exactly 1140 distinct T.

For each possible T, write P_T=V minus (S+T), a ten-set. The equation P_T=U disjoint union (U+r) has at most one solution U. Indeed translation by r consists of five-cycles. A full cycle cannot be paired (odd length); on any path component of P_T the first vertex must pair with its successor, determining all subsequent pairs. If no such pairing exists the transition is undefined. Otherwise define the partial deterministic map

    Phi_(a,r)(T)=a^-1 U.

Only retain images in T. Every actual row satisfies T_(a^-1 g)=Phi_(a,r)(T_g). Therefore every row state lies on a cycle of length dividing ord(a), equivalently Phi^ord(a)(T)=T. Enumerate all 24 nonzero r and all 71 SL2 matrices of orders 2,3,4,6. For each pair, find all cycle states and take the union of their direction masks. If no state exists the endpoint is impossible; otherwise it suffices to find a direction missing from the union. A full line in that direction replaces A with the same W in every row.

| Order of a | Matrices | (a,r) pairs | No cycle | Common missing direction |
|---:|---:|---:|---:|---:|
| 2 | 1 | 24 | 6 | 18 |
| 3 | 20 | 480 | 480 | 0 |
| 4 | 30 | 720 | 396 | 324 |
| 6 | 20 | 480 | 480 | 0 |
| Total | 71 | 1704 | 1362 | 342 |

Every nonempty cycle family has a common missing direction, so the replacement theorem follows. Note that the cycle condition is only necessary for a complete W across H; searching this larger family is sufficient for the obstruction.

## Replay and scope

[Standalone exact Python checker](../sims/affine-p5-support-two-agent6.py), tested Git blob d681d109fad4ea31538d87880f1f5d62b5d012f7:

    python3 sims/affine-p5-support-two-agent6.py

Local PASS: five affine four-set classes, 1140 triangle-packing states, all 1704 transition systems, zero bad cases. All arithmetic is integer modulo five; no heuristic search or cutoff. The affine normalization is transported back after the line replacement, preserving the original remaining factor sizes. If W is an ordered product of factors, left multiplication/conjugation used in normalization can be transported through those factors and does not alter their cardinalities.

Remaining missing words must have both endpoint support sizes >=3. A uniform middle still needs at least one endpoint support 5 by the collision lemma; if both endpoints repeat projections, at least one must have singular four-support projection and its singleton projections must meet all three Q8 cosets. The prior 187/190 five-factor constructive coverage is unchanged. Independent replay and novelty assessment pending; no original-problem verified count increment.
