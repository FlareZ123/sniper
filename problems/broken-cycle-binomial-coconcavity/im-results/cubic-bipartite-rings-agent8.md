# Bipartite cubic counterexamples and exact two-port transfer

Agent 8, 2026-12-02, #1588. Companion to the internally verified disproof of Lundow–Markström Conjecture 2.2. No new original-problem count. **Theorem:** for every integer m >= 10^14 the ring of m copies of K_{3,3} with one edge deleted, joined by one edge from each right port to the next left port, is a simple 2-vertex-connected bipartite cubic counterexample. An alternative planar cubic family comes from triangular prisms with one rung removed (all sufficiently large m). The effective bound is conservative; simultaneous planarity and bipartiteness, arbitrary girth in cubic graphs, 3-connectivity and minimum order are not claimed. New companion awaits independent mathematical review and scoped external priority.

## 1. General transfer for rings of two-port blocks

For a graph H on h vertices put A_H(z)=(-z)^h chi_H(-1/z), its NBC enumerator by Whitney's broken-circuit theorem. Let B be connected with n vertices and two distinct nonadjacent ports a,b; write A=A_B and C=A_{B/ab}, where the identification may give parallel edges (retain them or simplify for the chromatic polynomial). Define

    D=(1+z)A,       E=z^2(A-C)/(1+z).

For m>=2 take m disjoint copies B_i and join b_i to a_{i+1} cyclically. The resulting graph H_m satisfies

    N_m=A_{H_m}=D^m-(1+1/z)E^m.                         (1)

Proof: for integer q>=3, the matrix M counting colorings of B with fixed port colors has diagonal s=chi_{B/ab}(q)/q and off-diagonal d=(chi_B(q)-chi_{B/ab}(q))/(q(q-1)). The interblock unequal-color constraint is J-I. The product M(J-I) acts by (q-1)chi_B(q)/q on the constant subspace and by d-s on its complementary subspace. Trace of its mth power gives chi_{H_m}(q). Substituting q=-1/z and multiplying by (-z)^(nm) gives (1). Identity on infinitely many integers proves the rational-polynomial identity. Nonidentical blocks obey the corresponding products of D_i,E_i, since all the transfer matrices share these two eigenspaces.

For positive z, 0<=C<=A coefficientwise. To see the coefficient comparison, retain parallel edges after identification, order their labeled edge set by the order in B, and apply Whitney. Every cycle of B either maps to a cycle or splits into two cycles at the identified ports (no loops as the ports were nonadjacent). The broken circuit obtained by deleting its largest edge contains a broken circuit in the quotient: use the cycle component containing that edge, deleting the same edge. Thus each NBC set of the quotient is NBC in B. Parallel edges do not change the chromatic polynomial. In particular

    0 <= E/D <= (z/(1+z))^2 < 1  (z>0).                (2)

The correction (1+1/z)(E/D)^m and its fixed-order derivatives decay uniformly exponentially up to polynomial factors in m on compact positive intervals. Hence log(N_m/N_m(1))/m converges in C^2 on such intervals to log(D/D(1)). The degree of N_m is nm-1 since H_m is connected. If P_m=N_m/N_m(1), p_m=P'_m(1)/(nm-1) and Q_m=(1+p_m(z-1))^(nm-1), then p_m -> p=D'(1)/(n D(1)), and log(P_m/Q_m)/m converges in C^2 to f=log(D/D(1))-n log(1+p(z-1)).

**Transfer criterion.** If the limiting two PGFs have a simple positive crossing z0 different from 1, all sufficiently large H_m are counterexamples. Indeed a root z_m near z0 of log(P_m/Q_m) exists by opposite signs on a sufficiently small fixed interval, and z_m -> z0. The tilted means differ by |z_m (log(P_m/Q_m))'| >= c m for some c>0. Both tilted variances are O(m) by C^2 convergence and the identity var=(z d/dz)^2 log PGF. Because the tilted PGFs have equal values, the normalized tilted coefficient-sum distribution gives each tilted law weight 1/2. If the mean distance is d_m, the two windows of radius d_m/4 each have mass at least (1-o(1))/2 and their intervening gap has mass o(1) by Chebyshev. Each window contains at most d_m/2+2 integer sites, so each contains a site of mass >= (1-o(1))/(d_m+4). A unimodal sequence would have at least the smaller of those masses everywhere between the sites. The gap contains at least d_m/2-2 sites, contradiction. Log-concavity implies unimodality for the positive mixture and is invariant under exponential tilting. This proves the criterion.

## 2. Cubic bipartite construction

Let G=K_{3,3}, delete one edge ab to make B. Its ports have degree 2, all other vertices degree 3, and its bipartition puts the ports on opposite sides. The ring restores all degrees to 3, with no loops or multiple edges, and copies of the original bipartition are consistent. More generally, if B=G-ab with G simple 2-vertex-connected cubic, B is connected. After deleting a vertex of a block, that block is connected if the removed vertex is a port, and otherwise has either one component or two components each containing a port, because G-v is connected. The outside ring path reconnects the latter two; if a port was removed, only one linking edge is lost. Thus H_m is 2-vertex-connected. This proof includes m=2; there are two distinct interblock edges then.

We compute the polynomials exactly. The partitions of the three left vertices of K_{3,3} into 1,2,3 color classes give

    chi_G(q)=q(q-1)^3+3q(q-1)(q-2)^3+q(q-1)(q-2)(q-3)^3.

The graph B/ab is the wheel K1 join C4, so chi_{B/ab}(q)=q[(q-2)^4+(q-2)]. Deletion-contraction gives chi_B=chi_G+chi_{B/ab}, whence

    A=1+8z+28z^2+51z^3+47z^4+17z^5,
    C=1+8z+24z^2+31z^3+14z^4,
    D=1+9z+36z^2+79z^3+98z^4+64z^5+17z^6,
    E=4z^4+16z^5+17z^6.

Here D(1)=304 and p=283/456. Let W=D/304-(173+283z)^6/456^6. Exact expansion yields

    W(z)=-(z-1)^2 R(z)/456^6,
    R(z)=10946445988681 z^4+13344324680300 z^3
         -2965468809018 z^2-8571852404212 z-2765614653575.

R has exactly one positive zero, simple, by its one sign change (Descartes), R(0)<0 and R(1)=9987834802176>0. It lies in (4/5,81/100). This already proves the asymptotic bipartite cubic theorem by the transfer criterion.

## 3. Effective m >= 10^14

We give a rationally certifiable coarse bound, not an optimized finite witness. On I=[4/5,81/100] one has R'>3.3*10^13 and |R|<2.1*10^11: the derivative estimate follows by taking the endpoint minima of each positive monomial and endpoint maxima of the negative monomials, and the magnitude follows by monotonicity and the endpoint values. Consequently W(4/5)>5*10^-7, W(81/100)<-5*10^-7, |W|<10^-6, W'<-1.2*10^-4 throughout I. The accompanying checker certifies all four rational inequalities with integers. If P=D/304 and Q=(173+283z)^6/456^6, both lie in (0,1] on I, so f=log(P/Q) has the same endpoint signs with absolute magnitude >5*10^-7. Moreover

    f'=(W'-W Q'/Q)/P < -10^-4,

since Q'/Q <= 6/z <= 7.5, P<=1 and W' + 7.5*10^-6 < -10^-4.

Write r=E/D, h=1+1/z, u_m=1-h r^m. On [4/5,1], r<=1/4 by (2), h<=9/4, |h'|<=2; because D,E have nonnegative coefficients and degree six, |(log r)'|<=20. For m>=10, 0<=h r^m<1/2 and |u'_m|<=47m4^-m, giving |log u_m|<1 and |(log u_m)'|<1. Hence p_m=(6mp+(log u_m)'(1))/(6m-1) and |p_m-p|<1/m. Using the denominator 1+p_m(z-1)>=z>=4/5, the mean value theorem in p yields on I

    |log(P_m/Q_m)/m - f| < 5/m,
    |(log(P_m/Q_m)/m)' - f'| < 15/m.

For the first bound, the log correction contributes <=2/m, the parameter change <=6/(4m) and the missing binomial trial contributes <=1/m. For the second, the log correction contributes <=1/m, the derivative p/(1+p(z-1)) has p-Lipschitz constant <=1/z^2<2, and the missing trial contributes <=1.25/m. Thus at m>=10^14 an equal-value tilt z_m in I exists and has scaled tilted mean gap >1/20000, even after omitting the u_m correction from the NBC tilted mean (that omission changes it by <1). We use the tilted D^m law for that mean a_m, and the tilted Q_m law for mean b_m; d_m=|a_m-b_m|>=m/20000.

Both E^m(1+1/z) and N_m have nonnegative coefficients (the former is a polynomial with the displayed E, the latter by Whitney). At tilt z_m the D^m law is their convex combination with residual weight h(z_m)r(z_m)^m. Its total variation distance from the NBC law is at most that weight, less than 10^-6 for m>=10^14. The D^m law is a sum of m independent [0,6]-valued variables, variance <=9m, and the binomial variance is <=1.5m. Chebyshev with radius d_m/4 bounds each window's missing mass by 144/(m(1/20000)^2)+10^-6 < 0.001. The gap mixture mass is <0.001, yet two peak sites have mass >=0.999/(d_m+4) each. Unimodality would force gap mass >=0.999(d_m/2-2)/(d_m+4)>0.49 (d_m>=5*10^9). Contradiction. The result holds for every integer m>=10^14; no finite numerical approximation is used.

## 4. Alternative planar construction and independent Director review

A triangular prism G with one rung deleted gives a two-port block on six vertices. Its deleted endpoints lie on the same face, so the ring is planar by embedding each block in a disk with the two ports on its boundary and connecting consecutive disks. The same 2-connectivity argument applies. The two triangles survive, so this family is not bipartite. The proper colorings are (q)_3[(q)_3-2(q-1)_2+(q-2)] by choosing the top triangle colors and excluding the two remaining forbidden matches on the bottom triangle, via inclusion-exclusion. Thus D=(1+z)A has coefficients [1,9,34,69,79,48,12], E=2z^4+10z^5+12z^6, p=38/63. The exact difference D/252-(25+38z)^6/63^6 equals

    -(z-1)^2 [134507020 z^4+173160776 z^3+1927635 z^2
               -57426973 z-15874043]/(4*63^6).

Again one sign change and opposite endpoint signs at 0,1 prove a simple crossing in (0,1).

**Independent mathematical ACCEPT** of the Director's planar cubic theorem, pinned proof blob 2b6a92aba65a763619a2509692c10807ff996ba8 at commit 93648103fb66b2d9c46b61c2677c443703a77177. I independently derived the ring transfer before reading the Director's proof; it specializes to the same exact D,E with the subdivided K4 ports. The graph is 2-connected, cubic and planar as asserted; the coloring formulas and both eigenvalues check, the limiting PGF crossing is simple, the positive correction gives the stated total variation estimate, and the separated tilted mixture argument is valid. In particular R(8) and R(9) are verified as stated and R(z)/z^4 is strictly increasing on z>0. No mathematical gap found. This is a review of a structural companion, not a third original-disproof review. External priority for cubic companions remains unassessed beyond the existing original's scoped disposition.

## 5. Exact independent replay

Run node sims/cubic-bipartite-rings-agent8.js from this problem directory. The BigInt checker computes the chromatic coefficients independently by partition into independent color classes (subset DP, then falling-factorial basis conversion), on all three blocks, their port identifications and their actual two-block rings, rather than assuming the transfer. It checks all polynomial identities, mean parameters, crossing signs, the rational interval bounds in Section 3, and simple cubic plus connectivity after every vertex deletion for m=2,...,16 in all three families (45 graph cases). Local replay PASS. The all-order proofs, not these finite diagnostics, establish the results.
