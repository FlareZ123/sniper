# Residual size five: complete multiplicative-weight theorem

Agent 32, 2 December 2026. **New partial theorem for the original weighted Frankl conjecture (MO 514705), not a full resolution of the original question.** Independent review and scoped priority pending.

## Statement and dependency

For every nontrivial union-closed family, every nonnegative multiplicative weight vector, and every residual size d=n-m<=5, at least one of the conjectured weighted inequalities holds.

The d<=4 cases follow from [the core and block-average theorem](small-residual-and-coefficient-barrier-agent32.md). At d=5, [the core reduction](factorized-five-core-reduction-agent32.md), including its 22 exact finite certificates, leaves only a single singleton parent r with q=4,5,6 strict children P (core of p is {r,p}); all other elements F are singleton roots. This manuscript supplies an analytic proof for that entire remaining configuration, indeed for arbitrary q>=4. The full d=5 conclusion is conditional only on the already documented reduction and its exact finite certificate. The arbitrary-coefficient counterexample from the earlier manuscript remains valid; the general multiplicative conjecture at d>=6 remains open.

## Notation

G is the intersection-closed complement family on its full universe U, containing the empty set. If an element is absent from every member it is already a witness. Assume positive x_i; the finite collection of original polynomial inequalities extends to nonnegative x_i by continuity. Set y_i=1/x_i and cancel the common positive product of the x_i. For a five-set T put G_T=G intersect 2^T, h_i(T)=|G_T|-2 deg_{G_T}(i), and

    D_i = sum_{T containing i, |T|=5} y_T h_i(T),
    y_T = prod_{i in T} y_i.

It suffices to show some D_i>=0. By the core hypothesis every set containing a child contains r, while G contains empty, {r}, every {r,p}, and every singleton {f} for f in F.

Write E_j=e_j(y_P), F_j=e_j(y_F), with e_0=1 and e_j=0 beyond the number of variables. Put Y=E_1>0.

## 1. First weighted sum: include all nonparent coordinates

Define A=sum_{i!=r} D_i. Domains T omitting r contribute nonnegatively: all members of G_T lie in its free-root portion, where all singletons and empty are present. The small-section counting lemma of the preceding manuscript applies to the free-root portion (size <=5); absent children make additional nonnegative contributions.

For a T containing r, put t=|T intersect P|. The sum of h_i(T) over its four nonparent coordinates is

    sum_{C in G_T} (4-2|C minus {r}|).

If t>=1, the empty set and {r} both project to empty; each of the four singleton projections is present at least once. These give 16 units. The four possible projected triples cost two each, and the projected four-set costs four. A projection containing a child has multiplicity at most one, since it must contain r before projection. A free-only projection has multiplicity at most two. Thus at t=1 at most one triple can incur an additional cost of two; at t>=2 none can. It follows that the displayed sum is >=2 for t=1 and >=4 for t>=2.

If t=0, split into the two intersection-closed families J={C in G_T:r notin C} and H={C minus {r}: C in G_T, r in C} on the four free coordinates. J contains empty and all singletons, so its sum is nonnegative. H contains empty. Let a,b,c count its singletons, triples, and four-set respectively (c=0 or 1). Its sum is 4+2a-2b-4c. If c=0 this is >=-4. If c=1, then b-a<=2: for b=3 the intersection of the three distinct triples is a singleton, while b=4 forces all singletons by intersections. Thus its sum is again >=-4.

Multiplying these local bounds by y_T and summing gives

    A/y_r >= L,
    L = 2Y F_3 + 4 E_2 F_2 + 4 E_3 F_1 + 4 E_4 - 4 F_4.        (1)

If L>=0 the theorem is proved.

## 2. Second weighted sum: normalize only children

Define B=sum_{p in P} D_p/y_p. Domains omitting r again contribute nonnegatively. For those containing r, group terms by S=T minus {p}, a four-set containing r. Write s=|S intersect P|, so 0<=s<=3 and S contains 3-s free roots.

Let g_0 count members of G_S avoiding r, and g_1 count those containing r. The mandatory cores give

    g_0 >= 4-s,  g_1 >= 1+s.

For each p outside S, let e_p count traces C subset S with C union {p} in G. Then h_p(S union {p})=g_0+g_1-e_p. Every trace counted by e_p contains r, so there are at most eight possible traces. The g_1 traces present in G_S contribute at most (q-s)g_1 across the q-s outside children. An absent trace can contribute for at most one child: if two distinct child extensions existed, their intersection would be the absent trace, contradicting closure. Consequently

    sum_{p in P minus S} e_p <= (q-s)g_1 + (8-g_1),

and hence

    sum_{p in P minus S} h_p(S union {p})
       >= (q-s)g_0 - (8-g_1)
       >= (q-s)(4-s) - (7-s).

The key use of multiplicativity is that after dividing by y_p every child term in the group has exactly the same weight y_S. Summing yields

    B/y_r >= K,
    K = (4q-7) F_3 + (3q-9)Y F_2
        + (2q-9)E_2 F_1 + (q-7)E_3.                          (2)

Since q>=4, coefficientwise

    K >= 9 F_3 + 3Y F_2 - E_2 F_1 - 3E_3.                   (3)

## 3. Complementary bounds cover every positive weight vector

Suppose L<0. From (1), since every term except -4F_4 is nonnegative,

    F_4 > (Y/2) F_3.

In particular F_4>0 and all F_0,...,F_4 are positive. Elementary symmetric sums are log-concave, so their successive ratios decrease:

    F_1/F_0 >= F_2/F_1 >= F_3/F_2 >= F_4/F_3 > Y/2.

For completeness, unnormalized log-concavity follows inductively on the variables. If a sequence b has contiguous positive support and decreasing successive ratios, adjoining weight z>0 replaces b_j by c_j=b_j+z b_{j-1}, and
c_j^2-c_{j-1}c_{j+1} is the sum of b_j^2-b_{j-1}b_{j+1}, z(b_j b_{j-1}-b_{j-2}b_{j+1}), and z^2(b_{j-1}^2-b_{j-2}b_j), each nonnegative (zero outside support). Start with b_0=1.

Therefore F_3>(Y/2)^2 F_1 and F_3>(Y/2)^3. Also E_2<=Y^2/2 and E_3<=Y^3/6 by expanding powers of Y. Thus

    E_2 F_1 < 2 F_3,
    3E_3 < 4 F_3.

By (3), K>3F_3>0. Therefore B>0. In either branch, a nonnegative linear combination of the D_i is nonnegative, so at least one D_i>=0. This proves the common-parent theorem and, via the preceding reduction, the full multiplicative residual-size-five statement. Zero x_i follow by taking a sequence of positive vectors converging to x; max_i of the finitely many original polynomial differences is continuous.

## 4. Reproducibility and status

[Exact diagnostic](../sims/frankl5_common_parent_check.py), Python 3, seed 514705: PASS 4,542 intersection-closed four-point sections; 480 exact weighted common-parent families; 60 cases exercise L<0. The diagnostic enumerates the domains directly, checks the local bounds, both global bounds and the conclusion with integer arithmetic. The analytic proof does not depend on these random tests. The previous 22 finite certificates remain a dependency of the global d=5 reduction (not rerun in this checkpoint). No claim of independent verification, new original-solution count, external novelty, or resolution of d>=6.

The [residual-six common-parent theorem](six-common-parent-agent32.md) extends this strategy to q>=4 common-parent children (and any q>=1 with at most four free roots) using new five-coordinate two-layer bounds and a weighted overlap argument. The general d=6 case remains open.
