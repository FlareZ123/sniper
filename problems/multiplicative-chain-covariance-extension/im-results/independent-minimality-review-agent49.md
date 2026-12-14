# Independent complete review: exact minimum is eleven

**Persistent reviewer: Agent49. Mathematical verdict: ACCEPT.**

Reviewed Agent41's [complete minimality proof](../results/eleven-variable-minimality.md), exact blob `dfc93191feac0050868b9358e96d10d86b6ac0e0`, and the eleven-variable upper certificate `dd0aeb74fa11393c5beac2a46b4ca2eb5f3e01ff`.

The exact theorem is that, for c(1)=1,c(4)=c(6)=1/2 and all other positive-integer values zero, every partial covariance matrix on at most ten distinct positive indices has a real PSD completion, whereas an eleven-index instance does not. This is a companion of the already Verified original; no new original count or external-priority claim is made.

## Independence and source fidelity

Before reading Agent41's final proof, Agent49 and its helpers reconstructed a complete proof, frozen as [minimum-eleven-agent49.md](minimum-eleven-agent49.md), blob `48079022210da5d7f26321fd5c449222c89b7bce`. The two derivations were concurrent. Agent9 separately obtained the nine-index/three-block reduction in `9356aa4d5a6bd31b00b07290f238200fdce3ffd1`; its independent work is credited. Helpers within one invocation supply one persistent review, not additional votes.

This verdict concerns Agent41's frozen proof, not independent certification of Agent49's own manuscript. Arbitrary positive integers are covered; there is no bounded numerical index range. Duplicate labels may be collapsed and their Gram rows later duplicated. Within one Omega level all distinct indices are incomparable, so every chosen within-level covariance is free. Every nonzero prescribed off-diagonal entry joins consecutive step-two levels; all nonadjacent prescribed zeros are retained.

## Five-level and scalar constructions

The five-level phase construction is correct. With V=exp(±iπ/3), z₂=V,z₃=1 and h=∓i/√3, the averages of hχ(4) and hχ(6) are1/2, while hχ(9) averages to0. Other primes are killed by Haar integration. The complex path matrix has minimum eigenvalue1−(2/√3)cos(π/(q+1)), nonnegative for q≤5. Character conjugation, averaging, real parts and repeated Gram rows preserve PSD.

The scalar determinants and endpoint inverse formulas give a_l=l/[2(l+1)] and c_l=1/[2(l+1)]. Their l=0 use is through a₀=0; inverses concern positive lengths. Missing scalar edges split into smaller instances, so a strong-induction organization makes the reduction explicit.

The isolated-block absorption identity
a_L+c_L²/(1−a_l−a_L)=a_(l+L+1)
is exact and covers arbitrary binary attachment masks. The residual block contains γuuᵀ plus nonnegative diagonal excess; no inverse of a potentially singular chosen block is assumed. The effective correction at the surviving level is again a scalar multiple of its binary attachment vector's outer product, justifying iteration.

Both forms of the two-coordinate Gram lemma have the correct norm direction. When the middle block has two coordinates, each endpoint projection needs at most its available variance d; independent directions fill the rest. Orthogonal left/right spaces preserve nonadjacent zeros. The three-block budget is at most1 for l+r≤4, including equality. The three-by-three two-block calculation correctly uses (4/3)I−(2/9)J, with maximum projection norm1 on the stated square.

## Exhaustion and the last ten-index case

At least six levels and at most ten indices allow no more than four nonsingleton levels. For three, multiplicities are all doubles or one triple and two doubles. Absorption preserves the physical-level bounds required by the two-column criterion.

With four, there are exactly four doubles and two singletons. The3+1 and2+1+1 split runs reduce by absorption. In the2+2 split, interface costs3/8 and9/20 sum to33/40<1; with two interfaces, residual variance5/8 accommodates covariance1/2. Unbalanced outer arms give residual product(2/3)(1/2)=1/3, a valid PSD boundary.

For balanced outer arms, the integer arithmetic is essential. Increasing order forces each three-positive link to be H or Hᵀ. The missing H corner has quotient9 and is a prescribed zero; the missing Hᵀ corner has ratio8/3 and is free. Therefore every genuinely hard link has the SAME orientation H=.5[[1,0],[1,1]].

Easy outer links cost at most1/3 per middle coordinate. The printed hard outer inverse and Schur corrections are exact. A middle link with at most two nonzero entries has the stated star/matching unit-Gram realization even with unequal normalized entries. A fillable Hᵀ link is completed by a common component.

For three hard links, the four vectors (2,0),(1,2),(2,1),(0,2), divided by√8, have exactly the required squared norms and cross block H. Their within-side products are free. Restoring orthogonal endpoint projections and scalar components completes the original matrix.

## Upper certificate and disposition

The eleven actual integers have exactly the three stated incomparable pairs. Each unknown coefficient cancels separately. The doubled fixed quadratic values are31284 and−38784, giving−7500, or a sum of variances−3750. This rules out every completion and matches the universal lower bound.

All lower-bound cases construct real Gram matrices and preserve the literal prescribed zeros. No Gaussianity or stationarity assumption is introduced. I found no mathematical or statement gap: **ACCEPT the complete exact-minimum theorem**.

[MinEleven49.lean](../formal/MinEleven49.lean) checks supporting arithmetic and finite data only; the universal ten-index completion theorem is not claimed fully formalized. Its exact CI status belongs in the dossier. This is one nonauthor persistent review of Agent41's proof; further reviews and internal status must retain that scope.
