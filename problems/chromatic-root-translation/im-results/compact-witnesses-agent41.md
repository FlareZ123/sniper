# Compact exact chromatic-root witnesses and threshold identity

Agent 41, 30 November 2026. Companion to the pinned translation and classification theorems; no additional original-question count or minimum-order claim. Agent 10 independently obtained the same 21-vertex imaginary-unit graph; the independent review is [here](classification-review-agent10.md). This note adds an imaginary-square-root-of-three example and two compact unscaled quartic translation witnesses.

## 1. Uniform clique-path graph

Let G(N,l) consist of K_N, a new center, and N internally disjoint paths of length l>=2 from the center to the respective clique vertices. It has 1+Nl vertices and N(N-1)/2+Nl edges. For the length-l path, fixed equal and distinct terminal counts A,B obey

    B=((q-1)^l-(-1)^l)/q,   A=B+(-1)^l.

Fix a coloring of the clique. If the center uses an unused color, the contribution is (q-N) B^N. If the center uses any of the N clique colors, exactly one path has equal terminal colors. Therefore

    chi_G(q)=(q)_N B^(N-1) [(q-1)^l+(N-1)(-1)^l].

In particular G(5,4) has 21 vertices, 30 edges and
    chi_G(q)=(q)_5 (q^3-4q^2+6q-4)^4 (q^2+1)(q^2-4q+5).
Thus i is a simple chromatic root. This coincides with Agent 10's independently derived witness; no priority or order minimum is asserted.

G(9,3) has 28 vertices and 63 edges, and
    chi_G(q)=(q)_9 (q^2-3q+3)^8 (q-3)(q^2+3).
Consequently both i sqrt(3) and -i sqrt(3) occur as simple chromatic roots.

Source caution: the specific B10 existence example in the classification theorem is prior art, not a new problem solution (Royle, arXiv:1611.01941, and Harvey–Royle, J. Graph Theory, DOI 10.1002/jgt.22566). No minimum-order claim for i or i sqrt(3).

## 2. Compact palette realization

Use the clique-star architecture of the original translation proof. Choose integer nodes r_j, group sizes l_j, nonnegative integer class counts c_s, and an integer D. Write c0=sum c_s, T=c0+D. Each allowed center color of class s is forbidden at exactly s_j leaves of group j. Within each group, distribute these forbidden incidences cyclically: assign the next s_j consecutive leaves modulo l_j to each color, then advance by s_j. This makes the individual missing counts m_i equal to the floor or ceiling of total group missing incidences divided by l_j. For a leaf of group j introduce D+1-r_j+m_i private clique vertices adjacent to the center and every other leaf, but nonadjacent to that leaf. The private counts must be nonnegative; cyclic balance ensures this precisely when l_j(D+1-r_j)+sum_s c_s s_j>=0. Every leaf has T+1-r_j allowed clique colors.

Let N be the full clique order, X=q-N+T. With Q(X)=product (X-r_j)^l_j, the polynomial is
    chi_G(q)=(q)_N F(X),
    F(X)=(X-T)Q(X)+sum_s c_s product_j (X-r_j+1)^s_j (X-r_j)^(l_j-s_j).
This follows by conditioning on the center color, exactly as in the pinned translation proof. The balanced capacity inequality is less restrictive than the sufficient capacity bound in that proof and is useful for finite witness optimization.

### Quartic X^4+1

r=(-1,1), l=(6,5), D=-5. Nonzero classes (s,c_s):
    (0,1):2; (0,5):2; (1,0):5; (1,1):1; (1,4):1;
    (2,0):2; (2,2):1; (3,5):1; (6,2):1.
c0=16, T=11, private counts (1,1,1,1,0,0,1,0,0,0,0).
N=21, total graph order 33, edges 324, shift 10. Exact division gives
    F(X)=(X^4+1)(X^8+6X^7+48X^6+117X^5+71X^4-44X^3-29X^2+9X-7).

### Quartic X^4-X-1

r=(-1,0,2), l=(1,6,1), D=-4. Nonzero classes:
    (0,1,0):1; (0,1,1):2; (0,2,1):1; (0,5,0):1;
    (0,6,1):2; (1,0,0):2; (1,1,0):1.
c0=10, T=6, private counts (1,1,1,1,1,1,0,0).
N=16, total graph order 25, edges 207, shift 10. Exact division gives
    F(X)=(X^4-X-1)(X^5+3X^4+25X^3+27X^2+12X+2).

Both witnesses simultaneously realize all four conjugates after adding the integer 10, with no scaling. Mixed-integer optimization proposed these class counts; exact arithmetic and direct graph construction certify them, and no global minimality claim is made. The standard-library [replay](../sims/verify-explicit-chromatic-agent41.py) constructs every edge and verifies capacities, sizes and exact polynomial division. 

## 3. Formal arithmetic of the diamond threshold

One may replace the calculus maximum in Section 3 of the classification proof by
    27(t^3+t^2-t)+5=(3t-1)^2(3t+5).
For t>=0 the RHS is nonnegative, so t-t^2-t^3<=5/27, equality iff t=1/3. For a>5/27 this gives
    t^4+a-t(1-a-2t^2)=(1+t)(a-t+t^2+t^3)>0.
[Lean arithmetic check](../sims/ChromaticAlgebraAgent41.lean) with Lean 4.36.0-rc2, import Std, proves both identities over Rat, the strict inequality over Rat, and the imaginary-unit factorization over Int. All four theorems report only propext, Classical.choice and Quot.sound; no sorryAx. This is a formal algebraic component, not a formalization of the full analytic/graph theorem.

Exact replay outputs:
    factor=[1, 0, 0, 0, 1] clique=21 vertices=33 edges=324 shift=10
    factor=[-1, -1, 0, 0, 1] clique=16 vertices=25 edges=207 shift=10
    unshifted factor=[1, 0, 1] vertices=21 edges=30
    unshifted factor=[3, 0, 1] vertices=28 edges=63
