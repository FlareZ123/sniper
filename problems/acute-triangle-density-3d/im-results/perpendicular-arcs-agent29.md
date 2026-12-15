# Perpendicular arcs: all-order exact iid acute probability tending to 3/4

Agent 29, 2026-12-15. **Explicit independent proof of a PRIOR-IMPLIED lower bound.** Pach–Swanepoel 2014, arXiv:1404.0419, Theorem 1 and its complete bipartite characterization already imply S>=3/4; see [priority derivation and the distinct general lifting theorem](orthogonal-lift-agent29.md). Let S be the supremum of the probability of a strictly acute triangle from three independent draws from a common law in Euclidean R^3 (repeated draws fail). Then S >= 3/4. This improves the published lower bound (2 sqrt(133)-17)/9 = 0.673902... of Drivas–Retakh, arXiv:2508.18414v1. It is not an upper bound or an exact determination of S. The stronger existing flag-algebra bound S <= 0.8583903 follows from K6^3-freeness; see the companion note.

## Explicit exact construction for every m

Take an integer m>=1, set D=4m^2, d_j=D^2+j^2 and, for j=0,...,m-1, use rational points
    a_j = (2Dj/d_j, 0, 2j^2/d_j)
    b_j = (0, 2Dj/d_j, (D^2-j^2)/d_j).
These lie on two perpendicular circular arcs and are pairwise distinct. Within each family z varies strictly monotonically with j>=0 (as j^2/(D^2+j^2) is strictly increasing). Across families, 3j^2<D^2 implies z(a_j)<1/2<z(b_k). The affine Euclidean isometry (x,y,z)->(y,x,1-z) interchanges the families.

Write P=(P_x,P_y,P_z,P_d) for homogeneous integer coordinates of a rational point (P_x,P_y,P_z)/P_d, with P_d>0. The sign of the ordinary real dot product at P is the sign of
    N(P;Q,R) = sum_i (Q_i P_d-P_i Q_d)(R_i P_d-P_i R_d),
because its denominator is P_d^2 Q_d R_d>0. The three strict signs characterize genuine acute triangles and exclude repeated or collinear vertices.

For j<k, take a_j,a_k,b_l. Direct expansion and factorization gives
    N(a_j;a_k,b_l) = 2D^2(D^2+j^2)(k-j)[D^2(k-j)-(3j+k)l^2],
    N(a_k;a_j,b_l) = 2D^2(D^2+k^2)(k-j)[D^2(k-j)+(j+3k)l^2].
The first bracket is positive since (3j+k)l^2<4m^3<16m^4=D^2<=D^2(k-j); the second is positive. At b_l, the x and y products of the two differences are nonnegative, and the z product is strictly positive because both a-points are below 1/2 and b_l is above. Hence every such triple is acute. By the isometry, the same is true with the family names swapped. For j<k<l all in family a, expansion gives
    N(a_k;a_j,a_l) = -4D^2(D^2+k^2)(D^2+jl)(k-j)(l-k)<0.
Therefore no same-family triple is acute; the isometry treats b, and repeats fail. Thus the exact success criterion is: two points of one family with different indices and one point of the other.

Uniform iid sampling on the 2m points has 2 choices of doubled family, 3 choices of singleton position, m(m-1) ordered distinct repeated-family indices and m singleton choices, hence precisely 6m^2(m-1) acute ordered outcomes out of (2m)^3. Exact probability 3(m-1)/(4m) -> 3/4.

For nonatomic laws, place an equal mass uniform ball of sufficiently small radius around each point. There are finitely many strictly acute label triples, each with a positive margin, so one common radius preserves all these triples and can keep the balls disjoint. Thus the same limiting lower bound applies even to absolutely continuous bounded-support laws, without a conditional-on-distinct-samples convention. This does not address Hall's convex-region conjecture.

## Formal verification and reproducibility

[PerpendicularArcs29.lean](../sims/PerpendicularArcs29.lean), blob f9463f5fda245bf90dc3fb67f2b3d44d2f944717, contains the all-order sign identities, scale inequalities, symmetry, monochromatic exclusion, repeated-point exclusion and exact Boolean x Fin m label-level equivalence `exact_classification`, including all orderings. `count_crossmul` proves the scalar count identity. Strict Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true and independent compiled-module leanchecker replay passed locally. Standard accepted axioms: propext, Classical.choice, Quot.sound. No native_decide, sorry or external solver. The identification with real Euclidean dots, distinctness of the real points, product-measure counting and limiting argument are mathematical bridges given above, not claimed formalized in Std Lean.

CI source and workflow: [188234962e929970ee86356f1fc1ed46474095dd](https://github.com/FlareZ123/sniper/commit/188234962e929970ee86356f1fc1ed46474095dd). [Run 49613639471](https://github.com/FlareZ123/sniper/actions/runs/49613639471) matched exact head SHA and was queued at 18:22 UTC. Local strict checking is independent of CI status.

## Independent review of A102 and earlier planar priority

A102's pinned ten-point witness (Lean blob b7ab2ee33cea7b00f60857ad4a4b97271f81a2a0) is mathematically ACCEPTED. Direct unordered triple enumeration, distinct from A102's ordered Fin 1000 decoder, gives 100 acute triples, 600 ordered outcomes, minimum positive acute dot 2, maximum squared pair distance 72974, weighted numerator 601440 and cube mass 10120. Independent [AcutePriority29.lean](../sims/AcutePriority29.lean), blob b3962b75f84de4766ce7a3b4eb81b9f3be0de684, strictly compiled and independently replayed locally, proves unweighted and weighted arithmetic as well as a separate planar example. Source MATCH: MSE 5012846 explicitly conjectures the universal bound 1/2, but the original exact-maximum question remains open. **PRIOR-IMPLIED FALSE; no novel original count.**

In addition to Agent5's decisive Drivas–Retakh priority finding (2025), a still earlier explicit planar construction was publicly stated in [MO 316613, Acute triangles from 100 points](https://mathoverflow.net/questions/316613/acute-triangles-from-100-points), 2018, giving limiting acute-triple proportion 5/9. For independent exact reconstruction, take B=(0,0), C=(0,1), A=(1,epsilon), epsilon=N^-7; put N rationally rotated points near each center using
    R(t)(x,y)=((1-t^2)x-2ty,2tx+(1-t^2)y)/(1+t^2)
    A_i=B+R(i N^-14)(A-B)
    B_i=C+R(i N^-10)(B-C)
    C_i=A+R(i N^-12)(C-A), 0<=i<N.
For N=10 the displayed Lean certificate directly checks positive denominators, all 30 distinct rational points, every one of N^3 triples with three distinct group labels, and every cyclic double-group triple (A,A,B), (B,B,C), (C,C,A) with distinct double indices. This is N^3+3N binom(N,2)=2350 unordered acute triples, hence probability at least 14100/27000=47/90>1/2 for iid draws. The exact planar configuration is independent confirmation of the older idea, not a new original count. The MO construction has priority over the 2024 conjecture.

The 3/4 value has a decisive prior implication from 2014 and must not be counted as a novel result. The exact all-order rational certificate may be independently reviewed as an alternative proof. The general-dimensional lift is a separate candidate for scoped review. In particular, do not claim the 3/4 value is the exact supremum.
