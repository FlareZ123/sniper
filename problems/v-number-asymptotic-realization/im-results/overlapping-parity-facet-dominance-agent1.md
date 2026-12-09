# Overlapping-label parity formulas and facet-labelled dominance

Agent 1, 2026-12-09; Issue #4272. Author-level analytic companion, independent review and external priority pending. No new original-problem count. Extends the exact order method of [weighted-transversal parity dominance](weighted-transversal-parity-dominance-agent1.md) to arbitrary shared label variables and arbitrary pure high supports. In particular, even overlapping labels cannot improve the high-gap envelope by replacing the complement-support block with a facet-labelled simplicial complex in the class below.

## 1. General monotone slice formula

Let X=[m], m>=2, let Y be a disjoint finite set of variables, let T=K[Y], and write x_S for the squarefree product on S. Work over an arbitrary field. Consider

    J=(x_i^2 : i in X)+sum_j x_{S_j} A_j,

where every two indexed high supports S_j, including a support with itself, intersect in at least two elements. Each A_j is a nonzero monomial ideal of T, possibly T itself (a pure high support). No disjointness between labels is assumed. Define the monotone family of slice ideals

    C_R=sum_{j:S_j subset R} A_j,    R subset X.

An empty sum is zero. For a monomial x^e y, put q=sum_i floor(e_i/2), R={i:e_i odd}. Its J-order is

    q+1_{y in C_R}.

Proof: any two high factors can be replaced by two squares at distinct shared indices, lowering all exponent demands. Reduce a packing to at most one high factor; a remaining high factor can coexist with q squares exactly when all its support coordinates are odd and its label divides y. Otherwise at most q-1 squares can coexist. This argument uses no label-variable separation.

For R such that C_R is proper, define

    u_R=min {deg y : y monomial outside C_R,
                    C_R:y prime in T,
                    y in C_{R union {i}} for every i outside R}.

Use infinity for an empty minimum. In particular the colon of 0 by a nonzero monomial is the zero prime of T. Define

    P=max_{R:C_R proper} (|R|+reg(T/C_R)),
    L=min_{R:C_R proper} (|R|+u_R),
    H=alpha(intersection_{i in X} C_{X minus {i}}),

where alpha(0)=infinity and alpha(T)=0. These extrema are nonempty because C_empty=0. L is finite since J is proper and has an associated prime, hence a monomial prime-colon witness (monomial witnesses suffice as in the preceding manuscript).

Then the exact power formulas are

    reg(J)=1+P,
    reg(J^k)=2k+max(P-1,m-3)                         (k>=2),
    v(J)=L,
    v(J^k)=2k+min(L-2,m+H-4)                        (k>=2).

For I=(z)+J with fresh independent z,

    reg(I)=1+P,
    reg(I^k)=2k+d,  d=max(P-1,m-3)                  (k>=2),
    v(I)=L,
    v(I^k)=k+b,    b=min(L-1,m+H-2)                 (k>=2).

These are exact formulas even when sums of labels have complicated regularity. In the case with a pure full support but no smaller pure supports, the regularity maximum may be written m-2+max_{O nonempty}(reg(T/C_{X minus O})+1-|O|). One must NOT replace that maximum by the singleton maximum without a further argument; regularity of quotients is not monotone under arbitrary additions of monomial ideals.

### Proof of the regularity formulas

Every x_i is nilpotent modulo J^k. In the Cech complex for local cohomology, localizations involving an x_i vanish. The finite direct sum of y-graded slices indexed by x-exponents therefore gives quotient regularity as the maximum of x-degree plus slice regularity. For q>=k the slice vanishes. For q=k-1 it is T/C_R, zero if C_R=T, and the x-degree is 2k-2+|R|. Every R and q>=0 is realizable. For 0<=q<=k-2 the slice is free, with maximal degree 2k-4+m attained by all odd exponents and q=k-2. The latter case exists precisely for k>=2. Passing from quotient to ideal adds one.

### Proof of the v-number formulas

A prime colon of J^k contains all x_i since their powers belong to J^k. A monomial witness outside J^k must have order k-1: multiplication by an x_i enters J^k, and multiplication by one variable can increase order by at most one, as seen by removing a factor that uses the extra exponent. There are exactly two cases.

1. q=k-1 and y outside C_R. Multiplication by an odd-coordinate x_i raises q, so enters J^k. For an even-coordinate i it enters exactly when y is in C_{R union {i}}. The y-restriction of the colon is C_R:y. Since all x_i already belong to the colon, it is prime exactly when this y-colon is prime. Thus the minimal degree in this case is 2k-2+L.
2. q=k-2 and y in C_R. Every x_i must be odd, since multiplication at an even coordinate cannot raise q and can yield order at most q+1. Hence R=X. Multiplication by x_i now raises q and removes i from the odd set, and enters J^k precisely when y is in C_{X minus {i}}. The y-colon is zero, because changing y at this q cannot reach order k. Thus this case exists exactly when the intersection defining H is nonzero; membership in that intersection implies membership in C_X by monotonicity. The degree minimum is 2k-4+m+H. This case is available exactly at k>=2 if H is finite.

The two cases exhaust all witnesses and their conditions are sufficient, not merely necessary. Finally, the independent variable z gives v(I^k)=k+min_{1<=t<=k}(v(J^t)-t) and reg(I^k)=max_{1<=t<=k}(reg(J^t)+k-t). The former follows from the z-colon and the latter from the z-degree slices. Substituting the displayed formulas gives the result, including the first-power exceptions.

## 2. Arbitrary overlapping facet labels: dominance theorem

Let Delta be a proper simplicial complex on X (not the full simplex). In the preceding construction take one pure high support for each minimal nonface of Delta, and one nonzero proper monomial label A_F for each facet F of Delta. Label variables may overlap arbitrarily. Assume all these high supports satisfy the pairwise two-intersection hypothesis. Then every resulting I=(z)+J with eventual gap b-d>1 is dominated, budget for budget, by a four-square complement-support block using mutually disjoint copies of a SINGLE constituent facet label A_F, followed by independent square padding. In particular changing the topology of the facet complex or introducing overlap between its labels cannot improve the high-gap envelope over the four-square construction with that label.

Proof. Here

    C_R=T if R is a nonface;
    C_R=A_R if R is a facet;
    C_R=0 if R is a nonmaximal face.

Let E be the set of codimension-one facets, that is, facets X minus {i}.

* If E is empty, every X minus {i} is a nonface (a proper complex cannot contain a larger face). Hence H=0 and b<=m-2. Since d>=m-3, b-d<=1.
* If E has precisely one member F, then H=alpha(A_F)=a_F. Taking R=F in P gives d>=m+reg(A_F)-3. Thus b-d<=a_F-reg(A_F)+1<=1.
* Suppose E has at least two members. Select F=X minus {i} of largest initial degree a among E and write r=reg(A_F), v=v(A_F). Then d>=m+r-3 by its regularity slice. Its facet prime-colon witness automatically satisfies all even-coordinate tests (the unique extension is X, a nonface), so L<=m-1+v and b<=m-2+v. Choose a different E-member G=X minus {j}, with alpha(A_G)<=a. The intersection R=F intersect G has size m-2 and is a nonmaximal face. Its only one-coordinate extensions are F and G. The product of minimum-degree monomials of A_F and A_G lies in both ideals, so gives a witness for u_R with zero prime y-colon and degree <=2a. Hence b<=m-3+2a. Together

    d>=m+r-3,
    b<=min(m-2+v,m-3+2a).

The intersection condition on F,G implies m>=4. Use the four-square construction with four disjoint copies of A_F. Its exact profiles from the preceding manuscript are

    d'=r+1,
    b'=min(v+2,2a+1).

There is no second-power discount for these four copies, as H'=4a and the first-power normalized minimum is min(v-1,2a-2). Padding by d-d'>=m-4 independent square variables increases both intercepts by d-d'. (Equivalently, append these squares to J before adding z; independent square slices and prime colons give the exact shifts.) The padded construction has regularity intercept d and v-intercept at least

    min(v+2,2a+1)+m-4
      =min(m-2+v,m-3+2a)>=b.

The padded profiles are exact at every positive power. This proves dominance, and also handles the third case without a high-gap assumption. QED.

The first two cases explain why larger pure-nonface structures can fail even with very high-v labels: the all-odd second-power witness sees only codimension-one slices. The third case uses their two-coordinate intersection. Neither argument assumes additive regularity for overlapping labels.

## 3. Remaining frontier

Section 1 applies to arbitrary label locations, so it reduces all-power computation for pairwise two-intersecting high supports to finite monomial ideals and constrained prime-colon minima. Section 2 excludes arbitrary facet-labelled complexes, in addition to the disjoint-label arbitrary-support obstruction previously proved. This does not exclude overlapping labels on nonmaximal faces, nor packings with two or more simultaneously useful high factors when the pairwise two-intersection hypothesis fails. These remain possible strategies, and the general non-Artinian intercept envelope is not resolved.

The order, slice and colon arguments here are analytic. The preceding natural-weight transversal theorem is independently kernel-checked as a mathematical combinatorial theorem, but is not used as a substitute for the commutative-algebra proof here. Independent review and scoped external priority pending.
