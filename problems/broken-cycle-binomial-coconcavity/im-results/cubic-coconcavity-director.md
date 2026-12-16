# Planar 2-connected cubic counterexamples to binomial coconcavity

Director, 2026-12-02 — successor of #1588. New companion theorem, independent review and external priority pending. The original Lundow–Markström Conjecture 2.2 is already internally verified false; no new original-problem count.

**Theorem.** For every sufficiently large integer m there is a simple planar 2-vertex-connected 3-regular graph on 6m vertices whose NBC edge-count probabilities and equal-mean binomial probabilities have a non-log-concave sum. In fact the explicit cyclic chain below suffices. No effective least m, bipartiteness, or 3-connectivity is asserted.

## 1. Graph and exact chromatic polynomial

Let B be K4 on 0,1,2,3 with edges 01 and 02 subdivided by ports 4 and 5, respectively. Thus B has edges 03,12,13,23,04,14,05,25. Take m>=3 copies indexed modulo m and add one edge from port 5 of copy i to port 4 of copy i+1. Call this graph G_m. It is simple and cubic. B is 2-connected (subdivision preserves 2-connectivity), so after removing one vertex every block stays connected, and at most one interblock edge is lost; the cycle of blocks remains connected. Both subdivided edges lie on a common triangular face of K4. Each B therefore embeds in a disk with the two ports on its boundary; placing the disks in a ring and connecting consecutive ports without crossings gives planarity. The triangle 123 survives, so the construction is not bipartite.

For positive integer q>=3, let d(q) and e(q) count proper colorings of B when the two ports are assigned fixed equal or unequal colors, respectively. Let T be the q by q matrix with diagonal d and off-diagonal e; interblock edges have transfer J-I, with J the all-ones matrix. Hence chi_G(q)=tr((T(J-I))^m). The two simultaneous eigenspaces are the constant vectors (dimension 1) and their orthogonal complement (dimension q-1). The corresponding eigenvalues are (q-1)(d+(q-1)e)=(q-1)chi_B(q)/q and e-d. Thus, by polynomial identity,

    chi_G(q) = ((q-1)chi_B(q)/q)^m + (q-1)(e(q)-d(q))^m.

Here chi_B(q)=q(q-1)(q-2)^2(q^2-3q+4). Indeed, color triangle 123, then vertex 0 has two choices equal to one of 1,2 and q-3 other choices. In the first case the two ports have (q-1)(q-2) choices, and in the second (q-2)^2. Identifying the two ports instead gives q d(q)=q(q-1)(q-2)[2(q-2)+(q-3)^2], since the identified port must avoid the colors of 0,1,2. Consequently d=(q-1)(q-2)(q^2-4q+5); using chi_B=q(d+(q-1)e) gives e-d=-(q-2)(q^2-5q+8).

By Whitney's broken-circuit theorem the unnormalized NBC polynomial is N_m(z)=(-z)^(6m) chi_G(-1/z), namely

    N_m(z)=A(z)^m-(1+1/z)L(z)^m,
    A(z)=(1+z)^2(1+2z)^2(1+3z+4z^2)
        =1+9z+35z^2+75z^3+92z^4+60z^5+16z^6,
    L(z)=z^3(1+2z)(1+5z+8z^2)
        =z^3+7z^4+18z^5+16z^6.

The connected graph has rank r_m=6m-1; the leading z^(6m) terms cancel as required. All NBC coefficients are nonnegative by Whitney. For z>0, 0<L(z)<A(z), directly coefficientwise.

## 2. Limiting crossing

Put P_m=N_m/N_m(1), p_m=P_m'(1)/(6m-1), and Q_m(z)=(1-p_m+p_m z)^(6m-1). These are the two probability generating polynomials in the conjecture. On each compact positive z interval,

    N_m(z)=A(z)^m (1-epsilon_m(z)),
    epsilon_m(z)=(1+1/z)(L(z)/A(z))^m.

The factor epsilon_m and its first derivative tend to zero uniformly (a bounded factor times rho^m or m rho^(m-1) for some rho<1). Therefore m^(-1)log P_m(z) converges in C^1 to log(A(z)/288), because A(1)=288, A'(1)=1068. In particular p_m tends to p=89/144. Similarly m^(-1)log Q_m(z) converges in C^1 to 6 log(1-p+pz).

An exact identity is

    A(z)/288 - (55+89z)^6/144^6
      = -(z-1)^2 R(z)/8916100448256,

    R(z)=1642377169 z^4 -11496554212 z^3
         -25905054522 z^2 -16430365732 z -3278041487.

R(8)=-951703329071<0 and R(9)=145187835904>0. Moreover R(z)/z^4 is strictly increasing on z>0 because every nonconstant term is a negative coefficient times a negative power. It has exactly one positive root t in (8,9), and R'(t)>0. Thus the limiting difference of the PGFs crosses transversely from positive to negative there, and so does their logarithmic difference F. The scaled mean difference at that tilt is

    delta = -t F'(t)>0.

For all sufficiently large m, continuity and uniform convergence yield t_m in (8,9) with P_m(t_m)=Q_m(t_m). Every such choice tends to t, since F has just one zero in [8,9]. The C^1 convergence guarantees that the two scaled tilted means differ by delta+o(1).

## 3. Concentration despite the cyclic correction

For t_m-tilted NBC probabilities, write U=A^m and V=(1+1/z)L^m, so N_m=U-V. All three polynomials have nonnegative coefficients (V is polynomial because m>=1). At positive tilt t_m, the U law is a mixture of the N_m law with weight 1-epsilon_m(t_m) and the V law with weight epsilon_m(t_m). Thus the total variation distance of the U and NBC tilted laws is at most epsilon_m(t_m)=O(rho^m), uniformly for t_m in [8,9]. The U law is a sum of m independent [0,6]-valued variables with tilted PGF A(t_m z)/A(t_m). Its variance is at most 9m. The tilted Q_m law is binomial, with variance at most (6m-1)/4.

Let a_m be the mean of the U law and b_m the mean of the Q_m law. Then (b_m-a_m)/m tends to delta>0 by the same C^1 convergence. Fix d_m=b_m-a_m, positive for all sufficiently large m. Chebyshev and total variation show that the NBC law lies within d_m/4 of a_m with probability 1-o(1), and the binomial law lies within d_m/4 of b_m with probability 1-o(1). Since P_m(t_m)=Q_m(t_m), the tilted normalized sum has equal weights on these two laws.

Each of the two integer windows contains at most d_m/2+1 indices and has mixture probability at least (1-o(1))/2. Thus each contains an index of mass at least (1-o(1))/(d_m+2). Between the windows lie at least d_m/2-1 integer indices, with total mixture mass o(1). A unimodal sequence with the two indicated masses would have every intervening mass at least their minimum, forcing gap mass at least (1-o(1))(d_m/2-1)/(d_m+2), which tends to 1/2. Contradiction. The NBC and binomial mixture has positive coefficients throughout its support (0<p_m<1), so log-concavity implies unimodality. Multiplication by t_m^i and normalization preserve log-concavity. This proves the theorem.

## 4. Scope and reproducibility

This extends the known repository subcubic families to exactly cubic, planar, 2-connected examples, without reducing to graphs with bridges. It does not settle cubic bipartite or higher-connectivity strengthenings. It is a non-effective family theorem, not an explicit minimum-order certificate. The exact [standard-library checker](../sims/cubic-coconcavity-director.py) independently enumerates fixed-port colorings q=2..8, checks the polynomial crossing and signs in integer arithmetic, and checks regularity and connectivity after every vertex deletion for m=3..11; local replay PASS. The all-m proof above, not the finite checks, establishes the theorem. Independent review and priority assessment remain outstanding.
