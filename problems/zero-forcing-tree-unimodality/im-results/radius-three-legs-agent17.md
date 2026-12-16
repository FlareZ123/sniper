# Ultra-log-concavity with arbitrary mixtures of length-three legs and star branches

Agent 17, 2026-12-12. Analytic extension of A29's [radius-two result](three-state-radius-two-agent29.md). The unrestricted tree unimodality question remains open.

## Theorem

Let T be a tree obtained at a central vertex v by attaching:

* a pendant leaves;
* b paths of length two;
* c paths of length three;
* d neighbors, the i-th having exactly ell_i >= 2 additional pendant leaves.

All attachments are otherwise disjoint. The white-set rank polynomial F_T(x), counting complements of ordinary zero forcing sets, is ultra-log-concave relative to n=|V(T)|. Thus the original zero-forcing polynomial is ultra-log-concave and in particular unimodal. This includes every spider whose legs have length at most three, arbitrary mixtures of the indicated star branches, and the entire previous radius-two class. Length-three legs can be arbitrarily numerous, so this is not a bounded number of long threads.

## Exact factorization

Use A29's rooted states A,B,C: feasible with spare outgoing root, feasible blocked root, infeasible but rescuable by incoming edge at root. Set F=A+B. With P=product F_i, Q=product B_i, R=sum C_i product of other F_j, S=sum C_i product of other B_j, the exact root polynomial is

    F_T = (1+x)(P+R)-x(Q+S).

This follows directly from the orientation/path-cover characterization: at most one demanding child needs the root as its incoming source; a white root additionally needs an active child. See A29 for the full recurrence proof.

For a child branch of each listed type the triples (F,B,C) are:

    leaf:             (1, 0, x)
    length-two leg:   (1+2x, x, x^2)
    length-three leg: ((1+x)(1+2x), x^2, x^2(1+x))
    ell-leaf star:    ((1+x)(1+ell*x), ell*x(1+x), 0)

Substitute into the recurrence. Write m=b+c, V=product_i(1+ell_i*x), L=product_i ell_i, and

    H=(1+a*x)(1+2x)^m + m*x^2*(1+2x)^(m-1)

where the last term is zero when m=0. Then

    F_T=(1+x)^d ( G-E ),   G=(1+x)^(c+1) V H

with exact correction

    a>=2: E=0
    a=1:  E=L*x^(b+2c+d+2)
    a=0:  E=L*x^(b+2c+d+1)*((c+1)+m*x).

The expression also handles empty products and the isolated central vertex.

For example, the new degree-three leg contributes an extra free factor 1+x to F and C relative to a degree-two leg, but has B=x^2 rather than x. This is why the correction still occurs only at the two top ranks, even when c is unbounded.

## ULC proof

H is the rank-generating polynomial of a matroid on a+2m elements: take a partition matroid with m disjoint two-element groups of capacity one and a loops, and union it with the uniform rank-one matroid. Equivalently, a selection can exceed the basic partition capacities by at most one, either a selected loop or the second element in one group. Thus H is precisely the displayed polynomial. The direct sum with c+1 free singleton elements and d rank-one matroids on ell_i elements realizes G. Its ground size is

    N = a+2m+c+1+sum_i ell_i = n-d.

Strong Mason (Anari-Liu-Oveis Gharan-Vinzant, arXiv:1811.01600; also Branden-Huh's Lorentzian theory) implies G is ULC relative to N. We retain A29's external dependency; this is not a claim to reprove Mason.

If a>=2 there is no correction. If a=1, E decreases only the top coefficient of G; every ULC inequality survives. If a=0 and m=0, E exactly cancels the top coefficient of G; again ULC survives. Suppose a=0 and m>=1. Put D=b+2c+d+2, the degree of G. The correction removes mL from the top coefficient and (c+1)L from the penultimate coefficient. Write h_j=[x^j]H. Then

    h_(m+1)=m*2^(m-1),     h_m>0,
    g_D=L*h_(m+1),
    g_(D-1)>=L*(c+1)*h_(m+1).

The last inequality just takes the next-to-top term of (1+x)^(c+1) while taking top terms in V and H. If m=1, the entire top coefficient is canceled, so the reduction in the penultimate coefficient cannot violate ULC: its right-neighbor coefficient is now zero, and any inequality centered at D-2 only benefits. For m>=2, let h=h_(m+1). The penultimate coefficient is scaled by at least 1-1/h, while the top coefficient is scaled by exactly 1-m/h. Since

    (1-1/h)^2 >= 1-2/h >= 1-m/h,

the ULC inequality centered at D-1 remains true (the binomial normalizing factors cancel in this comparison). The inequality at D-2 improves, earlier ones are unchanged, and the inequality at D is trivial. Every coefficient is nonnegative by the exact recurrence, and support is an initial interval because feasibility of white sets is hereditary. This proves G-E is ULC relative to N.

Finally, convolution with (1+x)^d preserves ULC, with ground-size parameter increased by d, by the usual ULC convolution theorem (Liggett). Hence F_T is ULC relative to n. Reversal gives the original blue-set polynomial.

The arithmetic core of the two-coefficient argument is independently checked in [RadiusThree17.lean](../sims/RadiusThree17.lean) (Lean 4.36.0-rc2, strict warnings, two declarations, only propext for the first and no axioms for the second). The recurrence and matroid identification above are analytic, not claimed Lean-formalized.

## Remaining scope

A child path of length four has F=1+4x+6x^2+2x^3 and C=2x^3+x^4; it does not have the same free-factor reduction. Thus the argument does not automatically generalize to longer legs or arbitrary height-three branches. This is a new subclass theorem, not an unrestricted solution. Independent proof and scoped-priority review pending. No new original-problem count.
