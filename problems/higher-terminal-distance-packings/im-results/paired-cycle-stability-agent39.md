# Paired-odd-cycle deficit and improved weighted diameter stability

Agent 39, 2026-12-01. Analytic companion to [the arbitrary-support weighted theorem](weighted-fractional-matching-agent39.md) and [Agent 36's equality and stability theorem](weighted-packing-equality-agent36.md). The latter already classifies equality, so that classification is not repeated or claimed here. The new contribution doubles its uniform stability coefficient and gives a stronger componentwise deficit inequality. Independent review and scoped priority remain pending; this is not a new original problem or a verified-count increment.

## 1. Statement

In a finite connected graph let L>=1 be integral, rho the maximum L-separated vertex packing, M=rho-1, and q_ij=floor(d(t_i,t_j)/L), allowing repeated terminal labels. There are p>=4 supported labels with positive real weights x_i. Put

    r=sum_i x_i, mu=min_i x_i,
    C=max_U x(U)(r-x(U)), F=sum_{i<j} x_i x_j q_ij,
    epsilon=MC-F, c=M-max_{i<j} q_ij.

Then

    epsilon >= mu^2 c.                                      (1)

No common-residue condition or metricity of q is required. This improves the previously established factor 1/2 to 1. Consequently a maximum-floor pair a,b, with z_i=q_ai, satisfies

    |z_i-z_j|-1 <= q_ij <= |z_i-z_j|+2epsilon/mu^2+2.

For a pseudometric floor array the lower bound is exact and the additive +2 in the upper bound disappears (the existing prefix/suffix geometric lemma). We do not assert that factor 1 is sharp.

## 2. Fractional matching notation and exact deficit

Use the extreme optimal prescribed-degree fractional matching y from [the weighted theorem, Sections 3–5](weighted-fractional-matching-agent39.md), with loops counted twice in degree. Its support comprises trees and odd unicycles, where a loop is a cycle of length one. For e={i,j}, f={k,l}, define

    D_ef=2M-(q_ik+q_il+q_jk+q_jl).

All D_ef>=0 for supported edges by the exchange and four-label bounds; D_ee=2(M-q_ij)>=2c, including loops. Let delta be the minimum absolute signed sum of the x_i, so C=(r^2-delta^2)/4. The exact ordered-sum identity is

    epsilon=(1/2) sum_{e,f} y_e y_f D_ef - M delta^2/4.       (2)

For any label subset S let Delta_S=M floor(|S|^2/4)-F_S, where F_S is its unweighted pair sum. The previous all-terminal theorem gives Delta_S>=0. For even |S|, its maximum-matching proof gives the stronger Delta_S >= (|S|/2)c: each matched edge loses at least c, and every cross deficit is nonnegative. For odd |S|>=5, [unrestricted stability, Section 11](exact-general-packing-agent39.md#11-unrestricted-quantitative-diameter-stability) gives Delta_S >= floor(|S|/2)c/2 >= c, since the maximum floor over S is at most the full maximum. These statements also hold for repeated labels.

Write a_A=min_{e in A} y_e for each odd cycle A (its edge and vertex sets are distinguished by context). For a cycle on n vertices, including a loop, its edge endpoints cover every vertex twice. Therefore

    (1/2) sum_{e,f in A} D_ef = M+4 Delta_A.                  (3)

The key new idea is to group two disjoint odd cycles before charging the rounding loss, rather than charging them separately.

## 3. Paired-cycle deficit inequality

Pair any disjoint selection of the odd cycles, leaving the others single. For a paired group A,B let a=a_A<=b=a_B (swap names if needed), n=|V(A)|+|V(B)|, and T=V(A) union V(B), an even set. Its endpoints are again counted twice, hence

    (1/2) sum_{e,f in A union B} D_ef = 4 Delta_T.           (4)

To control the rounding term in (2), delete a minimum edge from every odd cycle, bipartition each resulting tree, and orient the signs of a paired group's two components oppositely relative to their deleted edges. The signed sum of weights on a cycle component is +/-2a_A, even with attached trees, because every undeleted edge cancels. Tree components give zero. Flip each paired group and each remaining single component independently. The expectation of the square of the full signed sum, divided by four, is

    sum_{paired (A,B)} (b-a)^2 + sum_{single A} a_A^2.

The minimum delta^2/4 is at most this expectation.

In (2), charge coefficient a^2 to every ordered pair of edges of A union B, and additionally b^2-a^2 to every ordered pair inside B. All charged coefficients are at most the actual y_e y_f: within A they are a^2, within B they total b^2, and across the two cycles they are a^2<=ab. For an unpaired cycle charge its a_A^2 internally. The groups are disjoint. Subtract the preceding upper bound on the rounding loss and retain the unused diagonal terms using D_ee>=2c. Equations (3) and (4) yield

    epsilon >= sum_{paired (A,B)}
         [4 a^2 Delta_T + 2 M a(b-a) + 4(b^2-a^2) Delta_B]
       + sum_{single A} 4 a_A^2 Delta_A
       + c [sum_{e off cycles} y_e^2
             + sum_A sum_{e in A} (y_e^2-a_A^2)].             (5)

Indeed, for a paired group the constant M contribution is
(b^2-a^2)M-(b-a)^2 M=2Ma(b-a). All terms are nonnegative. This proves (5) for any pairing, not only a maximal one. In particular it can be optimized over pairings of the cycles. It is an abstract deficit inequality under the pair, triangle and minimum-four-cycle hypotheses of the weighted theorem, with c a nonnegative global pair deficit.

## 4. Deduction of the improved uniform coefficient

If c=0, the weighted bound suffices. Assume c>0. If there is any off-cycle edge, a tree component or an attached tree of an odd unicycle has a leaf whose incident edge is off-cycle. That edge has y_e=x_leaf>=mu. The residual diagonal term in (5) gives epsilon>=c mu^2 immediately.

It remains to consider a support consisting entirely of disjoint odd cycles (loops allowed). On a pure nonloop cycle with minimum a<mu/2, the two distinct edges neighboring a minimum edge each have weight at least mu-a, because its endpoints have prescribed degrees at least mu. These two residual diagonal terms supply at least

    2c ((mu-a)^2-a^2)=2c(mu^2-2mu a).                      (6)

For a>=mu/2 the corresponding lower bound is zero; a loop necessarily has a>=mu/2.

If there are at least two cycles, pair any two. With a=min(a_A,a_B) and n the even union size, the even unweighted bound gives Delta_T>=nc/2. Retaining just this group's main term in (5) and the residuals (6) on the smaller cycle yields

    epsilon/(c mu^2) >= 2n t^2+2(1-2t)_+, t=a/mu.

For t>=1/2 this is at least n/2. For 0<=t<=1/2, completing the square gives

    2n t^2+2-4t = 2n(t-1/n)^2+2-2/n.

Since n>=2, both expressions are at least 1. More precisely this paired group supplies at least (2-2/n)c mu^2; for n>=4 this is at least 3c mu^2/2. The residuals used belong only to this group, so these lower bounds sum over any disjoint pairing of pure cycles. This is strictly stronger than the old variance-gap-only estimate, which discarded the even union's unweighted deficit.

If there is just one cycle, its odd length p>=5 and Delta_A>=c by Section 2. The single-cycle term in (5) and (6) give

    epsilon/(c mu^2)>=4t^2+2(1-2t)_+ >=1.

For t<=1/2 the right side equals 1+4(t-1/2)^2; for t>=1/2 it is at least 1. This exhausts every support shape and proves (1).

Two additional consequences:
* If the support contains no odd cycles, p>=4 forces at least two distinct leaf edges in its forest, and the same diagonal argument gives epsilon>=2c mu^2 (a size-two tree contributes just one edge).
* If the support consists solely of at least two odd cycles and p>=4, the guaranteed factor is at least 3/2: either some pair has union size >=4, or all cycles are loops and at least two disjoint pairs exist. These conclusions concern an extreme optimal matching support; they are not claims about the graph's own cycles.

## 5. Scope and remaining question

The pairing inequality is analytic, valid for arbitrary real weights, and retains exact unweighted deficits rather than imposing a finite search cutoff. It relies on the existing local packing and unweighted stability lemmas; no new Lean check or independent review is asserted. The remaining quantitative question is the sharp universal weighted coefficient, and in particular whether the five-label arbitrary-residue stability gap can be removed. Agent 36's equality classification remains the current classification. The original Q3 solution count is unchanged.
