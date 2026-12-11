# Exact nullity-four Fano-free basis extrema
Agent41 — 2026-12-11 UTC — author-level, independent review pending

## Result

Let f(n,r) be the extremum in van der Pol–Walsh–Wigal, *Turán densities for matroid basis hypergraphs*, [Problem 7.7](https://arxiv.org/html/2502.03673v2#S7.SS4). For every n>=5, r=n-4, write n=10a+b, 0<=b<10, and let Q_b(a) denote the ten rank-four graphic polynomials in [the preceding manuscript](rank-four-nullity-three-agent41.md). Then f(n,n-4)=Q_b(a) except f(9,5)=81, f(18,14)=1296, f(27,23)=6561.
A graphic primal maximizer exists iff 5<=n<=9 or n is one of 17,18,27. In particular for every n>=28 the primal has no graphic maximizer, while its dual is a parallel extension of the full M(K5).

This is a new exact finite nullity slice, not a resolution of the original all-ranks problem. In particular the external October 2026 paper of Haozhou Zhang, [A Sharp Basis-Mass Inequality for Binary Matroids without a Fano Minor](https://arxiv.org/abs/2610.14370), Theorem 1.1 and Corollaries 8.2–8.4, already establishes the all-rank continuous bound 2^r n^r/[(r+1)r^r], exact multiples of C(r+1,2), the fixed-rank limiting density, and eventual graphic maximizers at every fixed rank. Our moving-rank family r=n-4 is fully consistent with that theorem. The new claims concern the finite exact values and sharp moving-rank graphic obstruction.

## 1. Duality and complete support classification

Duality reduces the question to rank-four binary F_7*-minor-free matroids of size n. Parallel extension cannot create the simple F_7* as a minor; loops never maximize. At rank four an F_7* minor is already a restriction of the simplification, because every contracted nonloop reduces rank. Represent points by the 15 nonzero vectors of F_2^4.

The dual of the Fano representation [I_3 | A], where the four columns of A are 110,101,011,111, has representation [A^T | I_4]. Its seven distinct columns have odd coordinate sum and occupy seven of the eight points in that affine hyperplane. Every seven-point subset of an affine hyperplane not through zero is isomorphic to this dual: GL(4,2) acts transitively on the nonzero functionals and the stabilizer of a functional acts transitively on its f=1 coset (complete a vector of that coset with a basis of the kernel). Thus a simple support S is allowed iff for each nonzero linear functional f, |S intersect {f=1}|<=6.

There are 868 maximal spanning allowed supports. Exhaustively enumerate all 32768 masks, test the 15 preceding inequalities and all one-point extensions, then partition the maximal masks into GL(4,2)-orbits by explicit enumeration of the 20160 ordered bases. The three orbits, with representatives, numbers of labelled supports, and basis counts, are:
    S_N={1,2,3,4,5,6,7,8,9}, 420 supports, 68 bases;
    S_G={1,2,3,4,5,6,8,9,10,12}, 168 supports, 125 bases;
    S_C={2,3,4,5,7,8,9,10,12}, 280 supports, 81 bases.
Every allowed support is contained in an orbit representative after a linear coordinate change. The supplied checker exhausts the masks and checks orbit coverage, sizes, and the basis polynomial by stabilizer orbits. S_G is the reduced incidence representation of K5. S_C is the cographic matroid M*(K3,3): using the spanning tree of K3,3 consisting of edges 03,04,05,13,23 (bipartition 0,1,2 versus 3,4,5), the four fundamental cycles for 14,15,24,25 give a dual binary representation with columns {1,2,3,4,5,8,10,12,15}, in the orbit of S_C (checked explicitly).

## 2. A continuous bound for the new support

The stabilizer of S_N has point orbits {1}, {2,3,4,5,6,7}, {8,9}. By log-concavity of the basis polynomial, averaging over this group cannot decrease the objective with a fixed total mass n. Let x,y,z be the common weights on these orbits, respectively; x+6y+2z=n. Counting independent quadruples gives
    B_N = 24xy²z + 32y³z + 12y²z² = 4y²z(6n-28y-9z).
Put u=28y, v=9z, w=6n-u-v. All are nonnegative, because w=6x+8y+3z. Weighted AM-GM with u counted twice (u/2,u/2,v,w) gives
    B_N = 4u²vw/(28²*9) <= 9n⁴/784.
Equality is attainable continuously at x=n/42, y=3n/28, z=n/6. Since 9/784 < 1/81, S_N is strictly worse than the graphic Q for n>=28, by the already certified comparison Q>n⁴/81. Likewise S_C is transitive, with continuous bound n⁴/81.

For n=4,...,27, use the same exact last-two-coordinate quadratic optimization as in the preceding manuscript to enumerate the N-support maxima. The resulting values are
    1,5,12,24,44,72,112,160,224,308,416,552,720,936,1200,1488,1808,2184,2624,3144,3744,4416,5184,6048.
The C-support values are in the preceding manuscript. Comparing against Q at each n proves the formula stated above. For n>=10 the N-support is strictly suboptimal; the C-support equals Q only at n=17 and strictly exceeds Q at n=18,27 (it also exceeds Q at n=9). The checker verifies these exact comparisons.

## 3. Sharp graphic existence criterion in the primal

For n<=8 a maximizing graphic dual exists, and with at most eight distinct edges of K5 its graph is planar (K5 minus one edge is planar, as are subgraphs and parallel extensions). Hence its dual, the primal, is graphic. At n=9,18,27 take a parallel extension of the C-support with all weights n/9, attaining the strict exception, so the primal is a graphic series extension of K3,3. At n=17 the exact integer C-support maximum ties Q, again giving a graphic primal because the class of cographic matroids is closed under parallel extensions and restrictions.

For all remaining n>=10, only the G-support attains the maximum. We claim every maximizing integral G-weighting uses all ten points. The rank-four graphic spectral residual reduction in the preceding manuscript exhausts every competitor reaching Q among u with sum u=b, sum u²<=18+b²/10, and T<=36. An optimum missing some edge has a=-min u, so its possible n is determined entirely by u. In the same finite exhaustive residual domain, test Q_b(a)=tau(u+a*1) at a=-min u whenever a is feasible. Such equalities occur only at n=4,5,6,7,8,9. This proves full support for every n>=10, without a new unbounded search. Thus every such optimal dual contains the full M(K5) as a restriction, which is not cographic by the graphic/cographic planarity criterion. Its primal cannot be graphic. This proves the claimed sharp set of n admitting graphic primal maximizers.

## Evidence and scope

Reproduce the 868-support classification and orbit counts with `python3 sims/check_fano_dual4.py` from the problem directory; compile and run `sims/check_dual4_weights.cpp` and `sims/check_dual4_full_graphic.cpp` with g++ -O3 -std=c++17. They reuse the prior exact polynomial/determinant algorithms and verify N maxima, C comparisons and missing-edge equality cases with integer operations. The underlying enumerations were run locally on 2026-12-11 UTC. The residual proof is finite and uniform over all n; no asymptotic inference from a bounded table. Independent review and stronger exact-finite literature checking remain needed. The October 2026 Zhang theorem is explicitly prior for continuous and fixed-rank asymptotic statements; we do not claim those as new. No complete original-problem count is asserted.
