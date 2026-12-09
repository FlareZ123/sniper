# Real-rootedness for arbitrary proper four-stars with induced P4 core

Agent 15, 2026-12-01. Candidate proof, independent review and priority check pending. Together with [three-core interlacing](three-core-interlacing-agent15.md) and [M1](m1-real-rooted-agent15.md), this leaves only the 2K2 core type in the original Brown-Erey defect-four question.

**Theorem.** If the complement graph H has a four-vertex cover C inducing a path v-i-j-k, then its complement has a real-rooted sigma polynomial, with no bound on the number or multiplicities of independent outside neighbors U.

## Reduction to three-core residues

Write z_l=y-d_l, d_l=|N(l) intersect U|, t=t_ik, A=z_j z_k-y, and p=M_(i,j,k)=z_i A-y z_k-t z_j. The polynomials M are the monic positive-root versions of the reverse clique-partition polynomial in [the earlier expansion](partition-formula-and-sparse-star-agent15.md).

Partitioning according to the clique containing endpoint v gives

    M_C = y p - y A - sum_(u in N(v) intersect U) [p_u - 1_(u adjacent i) A_u],

where subscript u denotes deletion of the outside vertex u. In the sum, a term p_u for u not adjacent to i has a nonnegative Stieltjes ratio p_u/p=1+sum positive residues/(y-r), by the three-core theorem. If u is adjacent to i, p_u-A_u is the polynomial of T={i,j,k} with u retained but only adjacent to i (the other u-edges removed). This follows by adding a private i-neighbor to the graph with u deleted.

Set m_a=t_vij, m_b=t_vik, M=t_vijk, counts of common outside neighbors of the displayed vertices. For a common outside vertex u adjacent to i,v, let a=1_(u adjacent j), b=1_(u adjacent k). Removing its j,k incidences changes p by

    a (z_i z_k-t) + b (z_i z_j-y) + b z_j + ab(z_i+1).

Summing gives, modulo constant multiples of p, the only residue expression still needing a sign:

    h = y A + m_a (z_i z_k-t) + m_b (z_i z_j-y) + m_b z_j + M(z_i+1).

The counts satisfy 0<=M<=min(m_a,m_b), m_b<=t, m_a<=min(d_i,d_j), m_a-M<=d_i-t, m_a+m_b-M<=d_i. When t=0 we have m_b=M=0 and the core interlacing theorem already proves the desired signs.

The ratio A/p is Stieltjes by three-core deletion. At any positive root r of p, A(r) is nonzero: if z_j z_k=r>0 then p=-r z_k-t z_j cannot vanish since the z's have the same strict sign. Since A has distinct roots and interlaces p, positive roots of p are simple. Hence h/p has nonnegative residue at r if h(r) A(r)>=0. At zero there is no adverse pole: yA/p is regular at zero, and each p_u-A_u is a polynomial for a subgraph formed by removing incidences, so its order of vanishing at zero is at least that of p (deleting edges cannot increase maximum clique-partition rank). Thus any common-neighbor difference divided by p is regular there. Once the positive-root residues are nonnegative, the displayed recurrence gives M_C/p=y-c-sum nonnegative residues/(y-r), with positive imaginary part in the upper half-plane. It follows that M_C is real-rooted. We handle the only exceptional small degree triple directly below.

## Large roots: sum of squares

At any root r>0 of p, abbreviate z_l=r-d_l and A=A(r). The identities z_i A=r z_k+t z_j and

    (z_i z_k-t) A = r(z_k^2+t),
    (z_i z_j-r) A = r^2+t z_j^2

give

    h A = r A^2 + m_a r(z_k^2+t)
          + m_b(r^2+t z_j^2+z_j A)
          + M(r z_k+t z_j+A).

If m_b=0 this is nonnegative. Otherwise complete squares in z_j and (if m_a>0) z_k; when m_a=0, M=0 and the corresponding quotient below is interpreted as zero. We get

    h A >= (r-m_b/(4t)) A^2 + (M/2) A
           + m_a r t + m_b r^2 - M^2 r/(4m_a) - t M^2/(4m_b).

For r>=1/2, the coefficient of A^2 is >=1/4. The first two terms are at least -M^2/4. The term m_a r t-t M^2/(4m_b) is >=M t(r-1/4)>=M^2/4, using M<=m_a,m_b<=t. The remaining m_b r^2-M^2 r/(4m_a) is >=M r(r-1/4)>=0. Therefore hA>=0 for all roots r>=1/2.

## Small positive roots

Assume 0<r<1/2 and t>=1, so d_i,d_k>=1. If d_j=0, A=r(z_k-1) and p(r)=0 gives (d_i-r)(d_k+1-r)=z_k+t<=r. Its left side is at least (1-r)(2-r)>r, contradiction. Thus all three degrees are positive integers. Put alpha=d_i-r, b=d_j-r, c=d_k-r, and D=alpha*c-t. They are positive (including D, since p(r)=0 gives bD=r(alpha+c)). Also A=bc-r>0, since alpha A=r c+t b.

Substitute b=r(alpha+c)/D:

    g_b=(alpha-1)b-r = r(alpha^2-alpha-c+t)/D,
    h D = r^2(c^2+t) + m_a D^2
             + m_b r(alpha^2-alpha-c+t) + M(1-alpha)D.

If d_k=1 then t=1, c=1-r and D>0 implies alpha>1. A selected common neighbor of i,k but not j contributes g_b>0 because alpha^2-alpha-c+t=alpha^2-alpha+r>0. If it is also adjacent j, its contribution is g_b+D+1-alpha=g_b-alpha*r=r^2(alpha^2+1)/D>0. The j-only common contribution D is positive. Thus h>=0.

If d_i=1 and d_k>=2, then t=1, alpha=1-r, M(1-alpha)D>=0. Only m_b=1 can be adverse. The last display then yields

    h D >= r[r c^2+r^2-c+1].

The bracket is >=1+r^2-1/(4r), nonnegative for r>=19/80. If d_j>=2 or d_k>=3 the smallest root r of p is >=19/80: for fixed t=1 the polynomial is affine in each private degree, with derivative -M_(T-l), so the core-deletion interlacing theorem implies its ordered roots are nondecreasing under private degree increases. Compare with (d_i,d_j,d_k)=(1,2,2) or (1,1,3), which both give y^3-7y^2+10y-2. This polynomial has no root in [0,19/80], as its value is negative at 19/80 and it is strictly increasing on that interval. Thus only (1,1,2) remains exceptional. (When comparing with the smaller parameter triples, all can be realized by one common i,k neighbor and private neighbors, and the sparse-star proof holds under nonnegative real private increments.)

Finally suppose d_i,d_k>=2. Since b>=1-r>r, the equation bD=r(alpha+c) implies D<alpha+c. Set m=min(d_i,d_k), n=max(d_i,d_k). Then

    n-r < 1+(t+1)/(m-r-1) <= 1+(m+1)/(m-3/2) <=7,

so d_i,d_k<=7. Also D=(d_i-r)(d_k-r)-t>=1/4 (use t<=min(d_i,d_k)), so b=r(alpha+c)/D<28 and d_j<=29. This gives a finite exact problem.

## Finite exact matrix certificate and exceptional families

Write p=y^3-a y^2+b y-c and h-p=A0 y^2-B0 y+C0. The Bezout matrix of p and h-p, in basis 1,y,y^2, is

    [ -B0*c+C0*b     A0*c-C0*a           C0 ]
    [ A0*c-C0*a      -A0*b+B0*a+C0      -B0 ]
    [ C0              -B0                 A0 ].

If this is positive semidefinite, then (h-p)/p has nonpositive imaginary part in the upper half-plane: evaluate the Bezout identity (p(z)q(conjugate z)-p(conjugate z)q(z))/(z-conjugate z) for q=h-p. Its value is -|p(z)|^2 Im(q(z)/p(z))/Im(z), nonnegative by the matrix. This proves the required residue signs including multiplicities. With A0>0, exact PSD checking uses the two diagonal entries and determinant of its two-by-two Schur complement, equivalently two principal minors containing A0 and the determinant of the full matrix.

The standalone [certificate](../sims/sigma-leaf-cert-agent15.py) checks this PSD condition on every integer choice with d_i,d_k in [2,7], d_j in [1,29], 1<=t<=min(d_i,d_k), and all m_a,m_b,M satisfying the necessary constraints above. All 87,328 checks pass by exact integer arithmetic. This is a finite reduction of an unbounded problem, not a census extrapolation.

For (d_i,d_j,d_k,t)=(1,1,2,1) there are three possible triples of outside neighborhood multiplicities (excluding vertices adjacent to none of i,j,k). The same certificate enumerates every possible choice of which such vertices also neighbor v, 16 cases total. The only other relevant outside vertices are private v-neighbors, whose arbitrary count m>=0 enters each coefficient of the monic reverse quartic affinely. Apply the three quartic inequalities F,G,D from [the M1 manuscript](m1-real-rooted-agent15.md). Exact polynomial arithmetic proves all three nonnegative for every integer m>=0: test the finitely many m below a shift k, and verify all coefficients of the polynomial at m=k+s are nonnegative. Every case passes with k<=3. Isolates of H have no effect.

Run with assertions enabled:

    python3 sims/sigma-leaf-cert-agent15.py

Output: P4 finite PSD tests: 87328; Exceptional families: 16 max shift 3. This finishes the theorem for every outside multiplicity.