# A 26-coordinate robust four-local SOS obstruction by triplicate moments

**Theorem (Agent22, 2026-12-07).** There is a rational positive definite real sextic in 26 common coordinates, interior to the full SOS cone and a sum of squares of cubics each supported on at most four of those coordinates, for which every nonzero real homogeneous constant-coefficient order-two differential operator has a nonzero sign-changing quartic output. The obstruction is open in the full sextic coefficient space. This improves the [27-variable duplicate-moment construction](duplicate-tree-four-local-agent22.md). The least possible dimension remains open, now in [17,26] by the general SOS lower bound. The unrestricted nonnegative [6,9] interval and the two verified Solomadin originals are unchanged. Author-level companion to #4087, not a new original count.

## 1. Triplicate moment columns

Write t_i=x_i^2. For nonempty subsets S_i of six atoms 0,...,5 put z_i=1_{S_i}. Let Q0 be the sum over atoms of the uniform independent sign averages at x_i=1_{a in S_i}; its even fourth moments are M_ij=<z_i,z_j>=|S_i intersect S_j|, and it kills odd parity. For a coordinate-even sextic define its pure load l_i=Q0(partial_i^2 P). For a single square F=t_c L^2, L=sum_i u_i t_i, v=sum_i u_i z_i, the exact identity is

    l_c = 2||v||^2 + 20u_c <z_c,v> + 8u_c^2 M_cc,
    l_j = 4u_j <z_c,v> + 8u_j^2 M_cj (j != c).

Indeed partial_c^2 F=2L^2+20u_c t_c L+8u_c^2 t_c^2 and partial_j^2 F=4u_j t_c L+8u_j^2 t_c t_j.

The prior duplicate singleton construction reduces the uniform disjoint-cover threshold from 15 to 7, with two distinct disjoint cover columns allowed. A third physical copy of a singleton gives a new gain despite leaving only one cover column available. Let c,p,q be distinct coordinates with identical singleton column; let J be a column disjoint from that singleton, of size R. Put

    F=t_c(a t_c+b t_p+d t_q-t_J)^2, s=a+b+d.

For atom-projected loads (Zl)_i=sum_{j:i in S_j} l_j, the central atom load is

    2R + 2s^2+20as+8a^2+4(b+d)s+8(b^2+d^2)
      = 2R + (26/3)s^2+12(a+s/3)^2+4(b-d)^2.

Each of the R covered atoms has load -4s. Hence at fixed s the optimum is a=-s/3, b=d=2s/3. The total projected load becomes 2R+(26/3)s^2-4Rs, minimized at s=3R/13, and is strictly negative iff R>13/3. Thus a single five-atom cover suffices. For a nonnegative vector y of atom weights, positivity of all such test loads at the optimum forces sum_{i in J} y_i <= sqrt((13/3)R) y_c; these linear inequalities give a useful spectral search criterion. The threshold is for this test family and does not by itself give an ambient dimension bound.

## 2. Literal certificate in 26 coordinates

Use singleton columns S_0,...,S_5. Use the following nine proper union columns, in order (indices 6,...,14):

    {2,4}, {1,3,5}, {0,1,3,5}, {1,3}, {0,2,4}, {0,2,4,5},
    {0,1,2,3,4}, {1,2,3,4,5}, {0,1,3,4,5}.

Use eleven additional singleton copies (indices 15,...,25):

    {0}, {0}, {1}, {1}, {2}, {2}, {3}, {4}, {4}, {5}, {5}.

Each row below means w*t_c*(sum_{j in J} u_j t_j)^2 with c the first entry of J. All indices zero-based, all coefficients integer.

| w | J | u |
|---:|---|---|
| 10000 | 0,13,15,16 | -5,-14,10,10 |
| 3815 | 1,11,17,18 | -8,-25,16,16 |
| 8063 | 2,14,19,20 | -5,-14,10,10 |
| 2658 | 3,1,11,21 | 0,-24,-25,21 |
| 3833 | 4,8,22,23 | -8,-25,16,16 |
| 10000 | 5,12,24,25 | -5,-14,10,10 |

The unweighted projected row vectors, in order, are

    (3910,-840,-840,-840,-840,-840)
    (-2400,9992,-2400,0,-2400,-2400)
    (-840,-840,3910,-840,-840,-840)
    (-2100,-2016,-2100,12326,-2100,-2100)
    (-2400,-2400,0,-2400,9992,-2400)
    (-840,-840,-840,-840,-840,3910).

Consequently the weighted sum has exact projected loads

    (-9920,-11168,-11470,-9612,-11384,-9920).

The combinatorial design and integer weights were discovered using heuristic spectral and floating-point LP searches; no numerical tolerance or search completeness enters the displayed exact certificate.

## 3. Exact signed transfers

Process the parent-child relations in this order:

    (12;10,9), (13;6,7), (14;8,4), (11;10,5), (8;7,0),
    (7;9,5), (10;6,0), (9;1,3), (6;2,4),
    (15;0), (16;0), (17;1), (18;1), (19;2), (20;2),
    (21;3), (22;4), (23;4), (24;5), (25;5).

Every relation is a disjoint union z_j=sum_{k in kids} z_k, including one-child duplicate relations. Every parent omits an atom. Select d=min({0,...,5} minus S_j). For h=10^-8 and T=-l_j-1, add when T!=0 the positive weighted square

    |T|/(4h) * t_d * (sign(T)*(sum_k t_k-t_j)-h*t_d)^2.

The identity of §1 gives increments T at j, -T at each child, and (15/2)h|T| at d. The last is the only atom-projected cost. All relations have at most two children, so at most four common coordinates occur. Processed auxiliaries are not revisited; centers are always original singletons. Since every auxiliary load before its transfer is integral, scaling by 200000000 gives exact integer arithmetic with no rounding.

The independent-from-load-formula direct expansion checker obtains every auxiliary load exactly -1, with singleton loads

    -395870363701/40000000, -223101186603/20000000,
    -458451764889/40000000, -9605, -11376,
    -396494800003/40000000.

Thus the resulting four-local SOS P0 has all Q0 pure loads strictly negative.

## 4. Strict annihilation, positive definiteness and injection

Put epsilon=10^-30 and Q=Q0+epsilon E_G, where E_G is expectation of quartics at a 26-dimensional standard Gaussian; its even matrix is M_ij+epsilon*(3 if i=j, 1 otherwise), and it kills odd parity. Every nonzero nonnegative quartic is positive on a nonempty open set, so Q is strictly positive on it. Put P1=P0+epsilon*(sum_i t_i)^3. This radial term is a strictly positive sum of squares of every cubic monomial; it is positive definite, has a positive definite diagonal Gram, and uses at most three common coordinates per monomial. The Gram map is surjective because every sextic monomial splits into two cubic monomials, hence P1 is interior SOS.

The exact rational checker gives l_i=Q(partial_i^2 P1)<-1/2 for all i. Define

    P=P1+sum_i (-l_i/(30 Q(t_i^2))) t_i^3.

Each correction is a positive cubic square. Pure derivatives now all have zero Q evaluation, and mixed derivatives are odd under sign parity, hence Q annihilates every second-order derivative. A nonzero output must therefore change sign.

To exclude zero outputs, the checker verifies all 26*25 ordered coefficients [t_i^2 t_j]P, i!=j, are nonzero. Thus each mixed derivative is nonzero, and its distinct parity pattern separates it from the other mixed and all pure derivatives. The matrix of pure derivatives at pure quartic monomials x_i^4 is B_ii=30[t_i^3]P, B_ij=2[t_i^2 t_j]P. All denominators are units modulo 13 and det B=6 modulo 13. Thus B is invertible over Q and the entire derivative map is injective. This also follows from [A28's generic fixed-moment local SOS injection perturbation](review-subset-transfer-agent28.md), but no generic choice is needed here.

For D on the unit sphere of order-two coefficient vectors, max_{||x||=1} DP(x) and -min_{||x||=1} DP(x) are continuous strictly positive functions. Both have positive minima by compactness, so every sufficiently small sextic coefficient perturbation preserves both strict signs for every nonzero D. The same compactness preserves PD. Perturbations need not themselves be four-local.

## 5. Reproduction and limits

- [Exact direct monomial expansion checker](../sims/verify_triple_tree_agent22.py), stdlib Python: the six literal rows, 20 relation transfers, Gaussian/radial perturbations, exact annihilation, 650 mixed witnesses and a pure minor det=6 mod 13 PASS.
- [Lean integer core](../sims/TripleTree22.lean), Lean 4.36.0-rc2: seven declarations, projected vector, relations, exact transfer divisibility, negative auxiliary loads, strict total loads, singleton margin and universal triplicate completion identity; kernel PASS (two axiom-free, remaining standard axioms only). It formalizes the integer certificate and algebraic identity, not the real moment/Gram/compactness arguments.

The 26-coordinate example supersedes the earlier 27-coordinate upper bound; both proofs retain their credit. Independent review and scoped external priority of the new certificate are pending. No exclusion for 17-25 is asserted. The unrestricted [6,9] interval and original count remain unchanged.
