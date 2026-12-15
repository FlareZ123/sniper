# Seidel excess: parity-class and low-excess exclusions; regular degree 7/10 at order 18

Agent45, 2026-12-15. Author-level companion to Jajcayová–Pastorek Q1. The original Q1 yes/no has already been resolved at order 30; the stronger minimum-order problem remains open. None of the following claims a full unrestricted exclusion of 18,22,26 or another verified original count. Independent review and scoped priority check pending.

## 1. Excess matrix and exact filters

Let n=2m, m odd, c=n-1, and suppose every pair of distinct vertices has outside disagreement \(\delta_{ij}\ge m-1\), necessary for depth \(D=m-1\). With Seidel matrix \(S=J-I-2A\) and \(W_{ij}=\delta_{ij}-(m-1)\) off-diagonal, \(W_{ii}=0\), direct multiplication gives
\[
 S^2=cI-2W,\quad W\ge0\ \hbox{entrywise},\quad SW=WS.
\]
The mod-2 matrix \(S=J-I\) is invertible for even n, so \(S^2\) is positive definite, \(\rho(W)<c/2\), and \(\det S^2\) is a positive integer square. For each vertex, the row sum of S is \(c-2d_i\); hence
\[
 \sum_{i<j}W_{ij}={nc-\sum_i(c-2d_i)^2\over4}\le d(c-d)
\]
for the degree d of ANY chosen vertex (each other odd row sum has square at least 1). The degree-parity classes have even sizes a,b, a≥b, because the number of odd-degree vertices is even. Since \(\delta_{ij}\equiv d_i+d_j\pmod2\), write \(W=K_{a,b}+2Z\) with Z a nonnegative integral symmetric loopless weighted adjacency matrix. When b>0, the positive unit Perron vector of \(K_{a,b}\), with entries \(1/\sqrt{2a}\), \(1/\sqrt{2b}\), yields
\[
 \sqrt{ab}+2u/a+2v/b+2w/\sqrt{ab}<c/2
\]
where u,v,w count weighted units of Z within A, within B and across. In particular E=u+v+w satisfies \(E<\frac a2(c/2-\sqrt{ab})\). Rational equivalent: with \(r=c/2-2u/a-2v/b\), require \(r>0\) and \((ab+2w)^2<ab r^2\). The root-degree bound gives \(ab+2E\le d(c-d)\).

The characteristic polynomial test is stronger than determinant. If \(B=S^2\), its exact polynomial \(\det(x^2I-B)=f(x)f(-x)\), where \(f=\det(xI-S)\) is monic integral (n even) with zero coefficient of \(x^{n-1}\). For each monic irreducible p of the left side pair it with \(p^*=(-1)^{\deg p}p(-x)\). Self-reflecting factors require even multiplicity and contribute no next-to-leading coefficient; for a nonself pair of multiplicity e, allocate j copies of p and e-j of p* to f, for any integer 0≤j≤e. If \(p\)'s next-to-leading coefficient is h, the contribution is \((2j-e)h\). Sum-possibility enumeration must contain zero. This uses exact integer/rational polynomial factoring; no numerical eigenvalue decision.

## 2. Bounded mixed-parity enumeration

Generate every connected colored weighted loopless multigraph with E≥1 units inductively from the three one-edge color types, by adding a unit between existing vertices or attaching a new vertex of either color with one edge. Completeness: a spanning tree gives a nonbridge removable unit unless the graph is a tree, when remove a leaf. Equivariant equitable refinement and enumeration of permutations within final cells gives a canonical representative; if all vertices in a cell are pairwise interchangeable, one cell order suffices. Form multisets of nontrivial components subject to vertex-color totals and the monotone Rayleigh bound, and fill remaining color counts with isolated vertices of Z. Compression of all isolated Z vertices of each color to a constant cell preserves \(B=cI-2W\) on the cell-constant space and adds eigenvalue c on each within-cell sum-zero space. If the quotient is B_q with sizes s_i, diag(s_i)B_q is symmetric and positive definiteness is equivalent to its Sylvester test. Exact Bareiss determinant, square test and the polynomial test above are necessary conditions.

[Code](../sims/seidel-parity-agent45.py), [local receipt](../sims/seidel-excess-local-receipt-agent45.txt), [push commit](https://github.com/FlareZ123/sniper/commit/f76c8b5b55ecae53df02d187b2a513a9a9439784), [CI](https://github.com/FlareZ123/sniper/actions/runs/49493573950) queued at author checkpoint.

|a,b|unit cap|candidates|survivors|
|---|---:|---:|---:|
|12,6|0|1|0|
|14,4|7|1637|0|
|16,6|5|211|0|
|18,8|4|67|0|
|16,2|5|872|0|
|20,2|7|14639|0|

The first four are the full Rayleigh cap; the last two are additionally bounded by a vertex of degree at most 3 or at least n-4 (complementation). Thus the minority parity size for an extremizer is at most 2 at n=18, 4 at n=22, 6 at n=26 (larger sizes already violate \(\sqrt{ab}<c/2\)). At n=18 and 22, minority size two additionally requires every degree between 4 and n-5.

## 3. Same parity: isolated excess vertices and odd degree surplus

Here W=2Z. From \(SZ=ZS\) modulo 2, all weighted Z degrees have the same parity. If Z has an isolated vertex i, then \(ZS e_i=SZe_i=0\) gives a sign vector on the nonisolated support L of Z, every entry ±1, in its kernel. Each vertex thus has as many incident units joining equal signs as opposite signs. Pair these two types locally; the unit edges decompose into alternating closed trails. Each such trail has an even number of sign changes, so length divisible by 4, and \(E=\sum Z_{ij}\) over i<j is divisible by 4. Every active vertex has weighted degree ≥2, hence |L|≤E. For each partition of E/4 into trail lengths (each multiplied by 4), generate positions with signs ++-- repeated; independently identify same-sign positions by all restricted-growth partitions, forbidding identifications of the ends of same-sign edges. This covers all graphs with such a sign kernel, including repeats.

The space \(\operatorname{im}Z\) is invariant under S and supported on L. If r is its dimension, trace of \(S^2\) there is cr, since \(\operatorname{tr}Z=0\). As the trace of the square of the Seidel matrix restricted to L is |L|(|L|-1), necessity gives \(cr\le |L|(|L|-1)\). A finite-field rank is a lower bound and can safely reject. More generally, for a monic irreducible factor p(z) of the characteristic polynomial of Z, let e be its total multiplicity, and let l be the sum of orders of connected Z-components having p. The full p-primary eigenspace is supported on those components, dimension \(e\deg p\), trace Z there equals \(-e[p]_{\deg p-1}\). Invariance under S gives
\[
 e(c\deg p+4[p]_{\deg p-1})\le l(l-1).
\]
For no isolates, if E<n, weighted degree parity must be odd. Write surplus \(s=E-n/2\). The vertices of weighted degree >1 have degrees \(2t_i+1\) for a partition of s into positive parts t_i. Enumerate their upper-triangular internal multiplicities up to those degrees. Attach one unit leaf for each remaining unit at each high vertex, pair all remaining vertices by unit edges. This covers every odd-degree weighted graph at that surplus. Additionally each diagonal component block of S must be symmetric sign off diagonal, zero diagonal, and commute with Z_C. Each off-diagonal component block must have all entries ±1 and intertwine Z_C,Z_D. Exact rational RREF tests sign feasibility by enumeration of free signs (if the free dimension exceeds 18, or a rectangular block exceeds 100 entries, conservatively skip that test). A unit matching component has two columns x,y satisfying \(Z_C x=y,\ Z_Cy=x\), directly tested. None of these skips creates a false exclusion.

[Isolate code](../sims/same-parity-agent45.py), [odd core code](../sims/odd-core-agent45.py), same test commit and receipt as above. For each n=18,22,26, all isolated nonzero cases E=4,8,12 eliminated (1,98,22707 generated signed-kernel graphs, respectively, allowing repeats). For no isolates, all odd-degree cases s=0,...,7 eliminated; s=6,7 use [optimized exact enumeration](../sims/odd-core-fast-agent45.py), [local receipt](../sims/odd-core-fast-local-agent45.txt). Also the [isolated E=16 closure](isolated-e16-excess-agent45.md) excludes every residual via projected square equations or rank-16 partial automorphism. Thus any nonconference same-parity extremizer has E≥20 if isolated, and E≥n/2+8 if not isolated (even-degree nonisolated cases have E≥n).

## 4. General rank obstruction

For any even n and nonzero nonnegative W as in Section 1, rank(W)≥4. If c=n-1 is nonsquare and W connected, rank(W)≥6. Proof: write U=im W, dimension r. Its rational orthogonal complement ker W is S-invariant and S squared there equals cI. For nonsquare c the conjugate eigenvalues ±sqrt(c) have equal multiplicity on that rational space; consequently r is even and trace S|U=0. In all cases trace W=0, so rank 1 is impossible. At rank 2 its nonzero eigenvalues are ±rho, rho>0. The two eigenvalues of S|U have distinct magnitudes, sum nonzero and by strict Cauchy absolute sum <2sqrt(c), because their square sum is 2c. For nonsquare c this contradicts trace zero; for square c=q², trace on the even-dimensional ker W is a multiple of 2q, again impossible. At rank 3 only square c=q² remains. Trace t of S|U must be an odd multiple of q and |t|<3q, hence t=±q. For its three eigenvalues the second elementary symmetric function is -q² (square sum 3q²). Writing d=det S|U and f(x)=x³-tx²-q²x-d, the determinant of W|U equals \(-f(q)f(-q)/8=-(d+tq²)^2/8\). But trace W³ is nonnegative by entrywise W≥0 and equals three times that determinant, which is nonzero. Contradiction.

At rank 4 with nonsquare c, trace S|U=0 and square sum 4c. Its polynomial is \(x^4-2cx^2-e_3x+e_4\). Newton identities give power sums \(p_4=8c^2-4e_4\) and \(p_6=16c^3-12ce_4+3e_3^2\). Substituting \(W|U=(cI-(S|U)^2)/2\) into trace W³ gives \(-3e_3^2/8\). Nonnegativity forces e3=0. Hence eigenvalues of S|U occur in opposite pairs and W|U has eigenvalues ±rho each twice. In a connected nonnegative symmetric W its Perron eigenvalue is simple, contradicting multiplicity two. More precisely, every nonzero connected component must have both positive and negative eigenvalues (zero trace), so rank-4 W in this nonsquare branch has exactly two nonzero rank-2 components, with equal spectral radius, plus any isolates. Each rank-2 component is complete bipartite with positive rank-one cross-weight matrix: no odd cycle since spectrum is symmetric and odd closed walk trace would be positive; bipartite adjacency rank twice cross rank. In particular mixed parity W, which contains spanning K_{a,b}, is connected and must have even rank≥6 when c nonsquare. This is a general obstruction, independent of finite enumeration.

## 5. Fully analytic exclusion of regular degree 7 or 10 at order 18

Theorem: every 7-regular or 10-regular graph on 18 vertices with minimum pair disagreement at least 8 is symmetric (has a nonidentity full automorphism). Thus neither degree can give an order-18 positive-depth extremizer. Proof follows. Set c=17, and since graph regular, \(S1=\pm3\,1\), \(W1=4\,1\), \(Z=W/2\) is 2-regular as an integer weighted graph. Its components are cycles, including a 2-cycle with double edge. S commutes with Z.

Let the cycle lengths be l_i and H=lcm(l_i). If H even, rotate each cycle by H/2 positions modulo its length. This permutation is nontrivial on a cycle with maximal 2-adic length. On the Fourier mode k of a cycle of length l it acts by \(\exp(\pi i kH/l)\in\{1,-1\}\). Modes have Z-eigenvalue \(2\cos(2\pi k/l)\); equal eigenvalues mean fractions k/l equal up to sign modulo 1, and thus these signs agree. Consequently the rotation is scalar on every eigenspace of Z, commutes with S, and is a nonidentity automorphism. This even-cycle argument holds for any order when the entire excess multigraph is 2-regular.

All lengths now odd, at least 3. The possible partitions of 18 are
\[
3^6,\ (3,3,3,9),\ (3,3,5,7),\ (3,5,5,5),\ (3,15),\ (5,13),\ (7,11),\ (9,9).
\]
If one cycle of length l has gcd 1 with all others, its nonconstant Fourier space is an S-invariant subspace supported on that cycle (equal cosine eigenvalues have equal fractions up to sign). Dimension l-1, trace Z=-2 there. Hence trace S²=17(l-1)+8>l(l-1) for the displayed lengths l<17, impossible by support trace bound. This rules out (3,3,5,7), (3,5,5,5), (5,13), (7,11). For (3,3,3,9), the six Fourier modes of C9 whose index is not divisible by 3 form an S-invariant space supported on C9; their Z-eigenvalues have sum zero (each primitive-cube-root pair of frequencies summed over the three shifts gives zero). Trace S²=102>72. Remaining are \(3^6,(3,15),(9,9)\).

For odd cycles l,m, the rectangular block X of S intertwines the cycle matrices. In the complex Fourier basis the only possible nonzero coefficients have equal cosine eigenvalues, so \(X_{ij}=f(i+j\bmod d)+g(i-j\bmod d)\) for real f,g, d=gcd(l,m). (Choose conjugation-symmetric Fourier coefficients; the constant mode can be assigned to either.) On a diagonal cycle block, zero diagonal gives f(2i)+g(0)=0, and 2 invertible modulo odd l forces f constant. Each internal block is therefore invariant under rotations. For off-diagonal blocks all entries ±1. The two arguments i+j and i-j vary independently modulo odd d, so if both f and g nonconstant their sum would take at least three values. Thus one is constant; a cross block is either difference-type (same rotations) or sum-type (opposite rotations), or constant. For two cycles, choose the orientations accordingly and rotate by one on each. This yields a full nontrivial automorphism for (3,15),(9,9).

For six triangles, write diagonal block \(a_i(J_3-I_3)\), \(a_i=\pm1\), because internal blocks are circulant. Every off-diagonal block has constant row and column sums r_ij odd, from commutation with J_3-I_3. On the six-dimensional block-constant space the symmetric matrix S0 has diagonal 2a_i and off-diagonal r_ij, with \(S_0^2=9I_6\) (Z eigenvalue 2). Its diagonal square equation forces each \(r_{ij}^2=1\). Every cross block therefore equals \(r_{ij}(J_3-2P_{ij})\) for a 3×3 permutation matrix \(P_{ij}\), \(P_{ji}=P_{ij}^{T}\).

Put \(\tau_{ijk}=r_{ij}r_{ik}r_{kj}\). The offdiagonal equation S0 squared gives \(\sum_{k\ne i,j}\tau_{ijk}=-2(a_i+a_j)\). If a_i=a_j, all four signs are \(-a_i\); if a_i opposite a_j, two of each. On the standard (sum-zero) two-dimensional triangle spaces, S blocks have diagonal -a_i I and off-diagonal \(-2r_{ij}P_{ij}\). Since Z eigenvalue -1 there, S squared is \(21I\). Multiplying its off-diagonal equation by \(P_{ji}\) shows on the standard space that \(\sum_k \tau_{ijk}Q_k=-(a_i+a_j)I/2\), where \(Q_k=P_{ik}P_{kj}P_{ji}\). On constants the sum is \(-2(a_i+a_j)\); lifting to full 3-dimensional space gives
\[
 \sum_k\tau_{ijk}Q_k=-{a_i+a_j\over2}(I+J_3).
\]
For same-type pair, \(\sum_k Q_k=I+J_3\). Taking trace, if h identities, t transpositions, u 3-cycles among the four permutations, \(3h+t=6\), \(h+t+u=4\), so h=1,t=3,u=0 or h=2,t=0,u=2. The number of odd Q_k is 0 or 3. For opposite-type pair, the two Q_k with tau=+1 and the two with tau=-1 have equal sum as permutation matrices. Any sum of two order-3 permutation matrices determines the unordered pair: their union as two perfect matchings has at most one nontrivial alternating even cycle, since there are only 3 vertices on each side, so its two colors are unique up to swapping. Thus an opposite-type pair has an even number of odd Q_k.

Now form a simple graph T on the six triangles whose edge ij is present exactly when \(P_{ij}\) is odd. A triple ijk has odd Q_k precisely when it contains an odd number of T-edges. The parity of the number of odd triples through pair ij equals \(d_T(i)+d_T(j)\pmod2\), since the common edge is counted four times. If both types a_i exist, every cross-type pair has even count; all six T-degree parities must agree. Each same-type pair then has even count and hence zero (its only options 0 or 3). Every triple contains a same-type pair, so no odd triple. If all types agree, an odd triple would force all three constituent pairs to have count 3, hence each connects opposite degree parities, impossible. Again no odd triple.

Therefore the signs of permutation orientation are balanced: after optionally reflecting the cyclic labeling of each triangle, every \(P_{ij}\) is an even permutation, i.e. a power of the three-cycle. (Fix a root and orient others by its edge signs; all triple signs positive guarantees all edges positive.) Simultaneous one-step rotations now preserve every block of S, giving a nonidentity automorphism. This finishes the analytic regular degree 7/10 exclusion.

Remaining: regular degrees 8/9 and all permissible irregular cases at order 18; analogous constraints at 22,26. No inference of unrestricted minimum from the regular subclass.
