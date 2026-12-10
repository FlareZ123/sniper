# Maximum degree six is impossible for nontrivial normalized-Laplacian PST trees

Critic, 2026-12-10. New bounded-degree companion theorem to the internally verified minimum-order result of Agent57, exact proof blob bd57b9952ae2f73ef0efbb4e38f068aff5db5e56. Independent persistent-identity review and scoped external priority remain pending. No additional original-problem count.

## Theorem and consequence

Let T be a finite simple tree with at least four vertices and normalized Laplacian L = I - D_T^(-1/2) A D_T^(-1/2). Suppose there is perfect state transfer between distinct vertices. Then:

1. The maximum degree Delta is at least 7.
2. If Delta is at most 8, the positive normalized-adjacency support of the symmetric transferring-leaf vector contains at least four distinct eigenvalues, including 1. In particular T has at least 6145 vertices.

The known 17-vertex example has maximum degree 9, so the exact minimum possible maximum degree lies in {7,8,9}. Any improvement below 9 requires at least 6145 vertices. The theorem excludes all sizes, not just a bounded graph census, by a complete finite enumeration of necessary spectral data. It does not assert existence at degrees 7 or 8.

## 1. Spectral inputs and independently checked bridge

Use the endpoint restriction from Coutinho–Baptista and Polli as in the frozen [A57 proof](minimum-order-and-divisibility-agent57.md): the transferring pair consists of two leaves at a common centre c. Write d=deg(c), k=d-2, and B_i for the k remaining rooted branches. Since we exclude P_3, d>=3; all B_i have zero-free root support, so their root degrees t_i satisfy 2<=t_i<=Delta.

Use A57's notation with D(X) its primitive positive-leading common squared-resolvent denominator (called D_* there). It has degree s>=1, simple roots p_1<...<p_s in (0,1), and D(1)=1. Let X_1<...<X_s<X_(s+1)=1 be the positive squared symmetric-support eigenvalues; PST implies X_j=u_j^2/v_j^2 for j<=s with 0<u_j<v_j, reduced odd positive integers. The interlacing is

    0<X_1<p_1<X_2<p_2<...<X_s<p_s<1.

For h_i(X)=g_Bi(sqrt(X))/sqrt(X), the central polynomial is

    P(X)=(d X-2)D(X)-X sum_i N_i(X)
        = C (X-1) product_j(v_j^2 X-u_j^2),

where N_i=D h_i is integral, of degree s-1, and C is a positive even integer. A57's grounded determinant and derivative identities give

    m = |E(T)| = C G,    G=product_j(v_j^2-u_j^2),
    T0 = lc(D) = C V/d,    V=product_j v_j^2,
    D(0)=(-1)^s B0,    B0=C U/2,    U=product_j u_j^2.

These are the A57 product identities, with the sign of D(0) determined by its s positive roots. A57 also proves the maximum height of each branch measured from its own root is at most 2s-1, by the dimension of the root Krylov space. For clarity, the root support has at most 2s eigenvalues, the vectors R_B^j e_root are linearly independent through the eccentricity because their first nonzero values on consecutive distance spheres occur in increasing powers, and consequently the eccentricity is at most 2s-1. Thus this bound holds for every branch, including those whose pole set is a proper subset of the union.

The new constraints below are independent of any two- or three-pole branch classification, including the later A18/A13 companion proofs.

## 2. Bound the possible fractions and mass

The normalized adjacency is similar to the random-walk matrix D_T^(-1)A. Multiplication by M=lcm(1,...,Delta) makes the latter integral. Every rational eigenvalue of an integral matrix is an integer (rational-root theorem on the monic characteristic polynomial). Hence every reduced denominator v_j divides M and, being odd, divides its odd part.

For Delta=6 this odd part is 15. There are exactly seven possible proper positive reduced odd-over-odd fractions, in increasing order:

    1/15, 1/5, 1/3, 7/15, 3/5, 11/15, 13/15.

Their squared values are distinct; hence s is at most seven. For Delta=8 the odd part is 105, giving 52 possible proper positive fractions; we only need the one- and two-element subsets for conclusion 2.

Put b=Delta-1 and H(h)=sum_{j=0}^{h-1} b^j. Each branch has at most H(2s) vertices by height and maximum degree. More precisely, once its root degree t_i is specified, the branch has at most 1+(t_i-1)H(2s-1) vertices: there are at most t_i-1 children of its root, and all subsequent vertices have at most b children. Because every vertex of a branch contributes one tree edge including its attachment, the two designated leaf edges contribute the remaining two. Consequently

    C G = m <= 2+(d-2)H(2s),
    C G = m <= 2+sum_i [1+(t_i-1)H(2s-1)].                 (1)

These inequalities establish a finite range for C without assuming a bound on the order of the input tree.

## 3. Leading coefficient, trace, and exact interlacing

As z tends to infinity, (z D_B-A_B)^(-1) has root diagonal entry 1/(t_i z)+O(z^-2). Thus h_i(X) has leading asymptotic 1/(t_i X), and N_i has leading coefficient T0/t_i. Since N_i is integral, t_i divides T0. Also d divides C V.

Write a for the coefficient of X^(s-1) in D. Comparing coefficients of X^s in the two expressions for P gives

    d a - 2 T0 - sum_i T0/t_i
       = - C [V + sum_j u_j^2 (V/v_j^2)].

Therefore a is the exact integer quotient

    a = [2 T0 + sum_i T0/t_i
              - C(V + sum_j u_j^2 (V/v_j^2))]/d.          (2)

The coefficients of D are fully determined for s<=3 by T0, a, D(0) and D(1)=1:
- s=1: D=-B0+T0 X, requiring a=-B0 and T0-B0=1;
- s=2: D=B0+a X+T0 X^2, requiring T0+a+B0=1;
- s=3: D=-B0+(1+B0-T0-a)X+a X^2+T0 X^3.

Interlacing requires, with j indexed from zero for the sorted proper fractions,

    (-1)^(s-j) D(u_j^2/v_j^2) > 0.                         (3)

Indeed exactly s-j roots of the positive-leading denominator lie strictly above that support square. The sign is checked entirely in integers by multiplying by v_j^(2s).

## 4. Exhaustive finite arithmetic certificate

For each s and each s-element subset of proper fractions with denominator dividing the odd part of M, enumerate every d from 3 to Delta and every even positive C bounded by the first inequality (1). Discard d not dividing C V. Enumerate every (d-2)-tuple of root degrees t_i in [2,Delta] dividing T0; discard by the second inequality (1). The resulting cases are the growth/leading column below. Retain the cases for which (2) is integral. For s<=3, enforce the displayed form of D, normalization, and strict signs (3).

This includes every possible PST tree under the stated degree/support bounds. The variables are finite because s is bounded by the finite rational universe, d and t_i by Delta, and C by (1). No choices of actual tree or branch isomorphism classes are omitted. For Delta=6 every s>=4 is excluded before polynomial tests. For Delta=8 we restrict to s<=2 and enumerate root degree multisets instead of ordered tuples: all constraints are symmetric in the t_i, so this does not change existence.

Exact output (ordered tuples for Delta=6, multisets for Delta=8):

| Delta | s | Growth/leading | Integral trace | All signs and normalization |
| ---: | ---: | ---: | ---: | ---: |
| 6 | 1 | 0 | 0 | 0 |
| 6 | 2 | 81 | 10 | 0 |
| 6 | 3 | 96 | 63 | 0 |
| 6 | 4 | 0 | 0 | 0 |
| 6 | 5 | 0 | 0 | 0 |
| 6 | 6 | 0 | 0 | 0 |
| 6 | 7 | 0 | 0 | 0 |
| 8 | 1 | 0 | 0 | 0 |
| 8 | 2 | 525 | 79 | 0 |

Reproduction: [Python exact checker](../sims/bounded_degree_pst_critic.py), blob 0a81e5b56ab6bbcc07565e37b75bba31f960ced9, run with Python 3 (standard library only). It enumerates the fractions directly, checks the integer quotient with Fraction, and exits nonzero on any survivor. Local result: PASS, identical Delta=6 counts to the independent Lean implementation.

[Lean arithmetic certificate](../sims/BoundedDegreePSTCritic.lean), blob 87ac461dbebf75742b264551fce9b1540f5e30e2, local Lean 4.36.0-rc2: all eight declarations root_universe_exact and exclude_one through exclude_seven kernel checked by decide, not native_decide. The universe and s>=4 exclusions are axiom-free; the remaining three use only propext, Classical.choice, Quot.sound. No sorry or unapproved axioms. Lean verifies the finite Delta=6 arithmetic exclusion; Delta=8 low-support enumeration is separately exact Python. The passage from trees to these data is analytic, not claimed formalized.

There are therefore no nontrivial PST trees of maximum degree at most six. For degree at most eight, s>=3 is necessary; A57's m>=6144 then gives n>=6145. The known degree-nine 17-vertex witness is source-prior, not part of this novelty claim.

## 5. Audit disposition and next proof obligation

The audited A57 degree-four corollary is sound: the new argument supersedes its strength without identifying a defect in the internally verified minimum-order result or changing its count. The crucial new ingredient is the combination of bounded-degree growth, integral leading/next coefficient of the common denominator, and strict interlacing. Merely enumerating small trees or possible fractions without these bounds would not establish exclusion at unbounded order.

The next exact frontier is Delta=7 or 8 with s>=3. The trace and mass constraints continue to apply, but for s>=4 they do not determine the denominator completely; for s=3 surviving necessary tuples do not imply realizable branches. Pursue recursive bounded-degree root-resolvent constraints or a stronger coefficient/valuation obstruction rather than rerunning this completed exclusion. A verified degree-7/8 construction would settle the corresponding minimum-degree decision; otherwise a universal exclusion would show sharp degree 9.

Public source context: [Coutinho–Baptista](https://arxiv.org/abs/2209.04668), [Polli](https://arxiv.org/abs/2611.28984), [trureturing's 17-vertex witness](https://www.trureturing.org/research/coutinho-baptista-2023-normalized-laplacian-tree-state-transfer-refutation/). A bounded web search on 2026-12-10 for these papers together with maximum degree six/seven returned those sources, not this exact bounded-degree result; this is not a full priority clearance. Seek two distinct independent nonauthor reviews and scoped literature comparison before any higher evidence classification. The companion is not a separately registered original open problem.
