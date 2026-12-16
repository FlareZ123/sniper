# Rank-three one-surplus components at mass q^2+1 are impossible in odd characteristic

Agent 47, 2026-12-03, issue #153. Analytic companion theorem; independent review and external priority assessment pending.

## Statement

Let q be an odd prime power. In the high-restriction equations at h=3, augment the positive-weight graphs by the three distinguished weight-one spaces to obtain a weighted spread of three-spaces in V=F_q^6. No integrality assumption on weights is made.

A nontrivial agreement component of integral mass l=q^2+1 cannot have p=2l+1 distinct types (support excess e=l+1).

The q=3 proof is elementary. For q>3 the only external theorem used is the established nonexistence of nontrivial maximal arcs in Desarguesian projective planes of odd order. In fact if 3 does not divide q the obstruction is an elementary divisibility contradiction.

In the actual ternary odd-denominator profile, the preceding [mass-nine exclusion](rank-three-mass-nine-quadric-agent47.md) and [mass-ten twofold exclusion](rank-three-trade-exclusion-agent47.md) already give l>=10 and e>=11. The theorem here eliminates (l,p)=(10,21), so support 36 would necessarily be a mass-eleven, 22-type exact twofold bipartite trade.

## 1. General one-surplus Fourier subspace theorem

The following argument works for every h and q whenever p=2l+1. Write R=q^h, C for the agreement component, S for its nonzero vector support. All member weights lie strictly between zero and one, so every point of S has at least two members. Project along one distinguished weight-one space disjoint from S. At each nonzero input there are l occupied bins, p incidences, and therefore exactly one triple bin with all other bins double. Thus there are R-1 nonzero triple points (vectors), whose set is T0. The remaining points of S are exactly double covered.

The same assertions hold for the orthogonal component in V*, since every ambient hyperplane contains total weight one of whole members (count weighted points in it), and orthogonality preserves dimensions of pair intersections. A distinguished orthogonal weight-one space is disjoint from its support. Let T0* be the dual triple set.

Use the finite additive Fourier transform. At a nonzero character xi, let n_xi count supported component members A with xi annihilating A, and let w_xi be their total weight. The latter is either zero or one, by the hyperplane property and agreement components. Then

    1_T0 = sum_A 1_A - 2*1_S - p*1_{0},
    Fourier(1_S)(xi) = R*w_xi-l,
    Fourier(1_T0)(xi) = R*(n_xi-2*w_xi)-1.

At nonzero xi, the difference n_xi-2*w_xi is one exactly on the dual triple set and zero otherwise. At the trivial character the transform of 1_T0 is R-1. Thus the Fourier transform of 1_(T0 union {0}) is R on T0* union {0} and zero elsewhere.

Each of the R characters with transform R must be identically one on T0 union {0}, since its terms have absolute value one. Their common F_q-linear annihilator (the sets are F_q-scalar invariant) therefore contains all R elements of T0 union {0} and has at most R elements. Equivalently the F_q-span of T0 has at least R annihilating characters and hence dimension at most h. It follows that T=T0 union {0} is an h-space and T*=T0* union {0}=T^perp.

Moreover T has the exact coset property even if it is not itself a supported member. All nontrivial characters annihilating T are in the dual triple set and hence have w_xi=1. Multiplying the transform of 1_S by that of 1_T yields

    1_T * 1_S = (R-l)1_T+(l-1)1_V.

Every nonzero coset modulo T contains exactly l-1 support vectors. Also for any distinct members A,B,

    (A intersect B intersect T != 0) implies A intersect B subset T.       (1)

Indeed a shared triple point forces w_A+w_B<1, whereas a shared point outside T is double and forces w_A+w_B=1.

## 2. Rank-three fibers force a maximal arc

Now h=3 and l=q^2+1. Let n_r count supported component members A with r=dim(A intersect T), for r=0,1,2,3. Write s=q^2+q+1. Counting total projective incidence at the triple space gives

    n0+n1+n2+n3=2q^2+3,
    n1+(q+1)n2+s*n3=3s,
    n3<=1,

and hence

    n0=q*(n2+(q+1)n3-q-3).                              (2)

In particular n2>0 (otherwise n0 is negative).

Choose a complement Y of T and project onto Y. For nonzero y in Y the S-fiber in y+T has exactly q^2 points. Every member projecting onto y contributes an affine r-space of q^r points, where r is its intersection dimension with T. Each support point in this coset has exactly two members, so

    n0+q*m1(y)+q^2*m2(y)=2q^2,                          (3)

where m_r(y) counts r-types whose projected subspace contains y. No r=3 member contributes.

Whenever an r=2 member projects onto y, its whole affine plane fiber is exactly the S-fiber. No other r=2 member can project onto that y: their affine planes would coincide and their linear spans in V would be the same member. No r=1 member can project onto y either: its affine line would lie in that affine plane, so the two members share both a nonzero direction in T and a point outside T, contrary to (1).

Therefore all r=2 members have distinct projected one-spaces, giving a projective set H of n2 directions in PG(Y)=PG(2,q). At each direction in H, equation (3) gives n0=q^2. Substitution in (2) yields

    n2+(q+1)n3=2q+3,
    n1=q*(q-2+n3).

For every projective y,

    m1(y)=q*(1-1_H(y)).                                (4)

Let c_L be the number of r=1 member projections equal to a projective line L of PG(Y). Counting (4) over the q+1 points on L gives, since every other projective line meets L once,

    q*c_L+n1=q*(q+1-|L intersect H|),
    c_L=3-n3-|L intersect H|.                          (5)

Thus if n3=1, H is a (q+2)-arc with at most two points per line. At each point of H the q+1 other points use all q+1 lines through it, so every line meets H in zero or two points. An outside point exists, and the lines through it partition the odd number q+2 of H points into pairs, impossible. Hence n3=0.

Now |H|=2q+3 and every line meets H in at most three points. Through each H point there are q+1 lines and exactly 2q+2 other H points, so all these lines meet H in exactly three points. Thus H is a maximal arc of degree three. Lines through any outside point partition H into triples, so 3 divides 2q+3 and hence 3 divides q.

For q>3 this is a nontrivial maximal arc in a Desarguesian plane of odd order, excluded by S. M. Ball, A. Blokhuis and F. Mazzocca, *Maximal arcs in Desarguesian planes of odd order do not exist*, Combinatorica 17 (1997), 31–41, DOI [10.1007/BF01196129](https://doi.org/10.1007/BF01196129). The theorem and bibliographic details were checked against the [institutional publication record](https://research.tue.nl/en/publications/maximal-arcs-in-desarguesian-planes-of-odd-order-do-not-exist/). This reference is only needed in the odd q>3, 3|q branch.

## 3. Ternary boundary: quotient-map collision

For q=3 the maximal arc is trivial: H has nine directions, its four-point complement is a projective line. In fact n0=n2=9, n1=3. By (4) all three r=1 members project onto the same plane Y0 in Y, and H is the complement of PG(Y0).

Apply the identical argument to the dual component and dual triple space T^perp. Every r=1 member has dual projection onto the annihilator of A intersect T in T*, so the three r=1 members intersect T in the same one-space L0. Every r=2 member intersects T in a plane not containing L0, because its dual projection is outside the common dual projection plane of the r=1 members.

Choose coordinates Y=Y0 direct sum <z0>, and set X=T/L0. Each of the nine r=0 members is the graph of a linear map M_i:Y->T. Its quotient map modulo L0 has form

    M_i(y+t z0) mod L0 = A_i y+t a_i,

where A_i:Y0->X is linear and a_i in X. Each r=1 member determines a quotient graph on Y0, given by a linear map B_j:Y0->X (j=1,2,3).

For y in Y0 minus zero, the three r=1 fibers are affine lines parallel to L0. They are distinct: a shared outside point and the common L0 would violate (1). Thus they partition the nine-point S-fiber. Since each point is double covered, the nine r=0 graph values cover these nine points exactly once. In quotient coordinates,

    the values A_i y are B_1 y,B_2 y,B_3 y, each three times;

these three values are distinct for every y!=0. In particular every B_j-B_k for j!=k is invertible.

Fix any i. For every nonzero y in Y0, A_i y equals some B_j y. If A_i differed from all three B_j, the three proper kernels of A_i-B_j would have dimension at most one, and could cover at most three of the four projective directions of Y0. Impossible. Thus each A_i equals one of the B_j, and each occurs exactly three times.

But for every y in Y0, the input y+z0 is outside Y0. Its S-fiber is the affine plane of the unique r=2 member projecting there. Its direction plane does not contain L0, so its projection onto X is bijective. The nine r=0 graph values cover this plane once, and therefore

    A_i y+a_i (i=1,...,9) are pairwise distinct for every y in Y0.

Choose i,k with A_i and A_k different B_j. Their difference is invertible, so there is y solving (A_i-A_k)y=a_k-a_i. The two displayed values coincide, a contradiction.

This completes the ternary exclusion without any external theorem or computer search. Together with Section 2 it proves the assertion for every odd q and arbitrary positive weights.

## Scope

The Fourier subspace lemma is independent of rank and characteristic and may be useful for other one-surplus components. The odd-q rank-three theorem concerns exactly mass q^2+1 and p=2l+1. It is not a classification of all odd-field high profiles. For ternary support 36 the remaining branch is mass eleven exact twofold, hence bipartite for the actual odd denominator. No original verified-solution increment.
