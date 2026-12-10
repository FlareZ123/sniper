# Agent 13: lifting beyond the 2-adic cycle period and exact cubic-quotient census

2026-12-10; issue #4426. Strengthens the author-level (3,5) companion results in [prime-power](q1-cone-prime-powers-agent13.md) and [small-prime](q1-cone-small-primes-agent13.md). No new original-problem count.

**Results.** In the residual profile (base order 6u), all u<=10 are impossible. The new cases are u=5,6,9, respectively by a 2-adic lifting obstruction and two exact exhaustive cubic-quotient rank censuses. Moreover, if r=v_2(5u-1)>=3 and there are exactly two low cycles whose lengths are divisible by 2^(r-1), then both lengths must in fact be divisible by 2^r. The proof gives a stronger condition on the support of the leading inverse residue, and applies without bounding u.

## 1. The lifted 2-adic obstruction

Retain the notation L,H for the degree-three and degree-five base classes, R for the low-to-high incidence matrix (one parent per low vertex, two children per high vertex), d=5u-1, and r=v_2(d)>=3. Put m=r+2. The normalized Schur complement K'=K_L/2 from the preceding proof satisfies
```
K' = F + 2^m S,
F=-(22/7)I-A_L,
S = I+RR^T  (mod 2).
```
Indeed the scalar difference is (c_L+12)/2=12d/(9u-2), of valuation m with odd normalized coefficient. The cross Schur correction c^2 R H0^(-1)R^T/2 has the same valuation bound, and normalized residue RR^T: v_2(c)=2, and 2^(-(r-1))H0^(-1) reduces to the identity because the high spoke dominates its other coefficients. Signs agree modulo two.

Let E be the greatest elementary-divisor valuation of K'. The earlier high-edge inverse identity gives E>=2r>=m+1. Set X=2^E K'^(-1); its reduction Z modulo two is nonzero and symmetric. As proved earlier, F X=0 mod 2^m, the rows on cycles whose lengths are not divisible by 2^(r-1) vanish in Z, and each same-cycle principal block of Z vanishes.

We also have
```
2^(E-r) P_LH = ZR  (mod 2)
```
by the cross-block inverse formula and the same leading scalar H0 inverse. For a low vertex i and its parent h, the two entries P_ih and P_(i+1),h (where i+1 is either cycle neighbor) equal U(x,y) and V from the degree-three row equations. Both have valuation -1 at d divisible by eight, as seen directly from
```
U(x,y)=(51d^2+517d-84)/(1224(d+1)^2),
V=(153d^3+5574d^2-211d-132)/(1224(d+1)^2(9d-1)).
```
Since E-r>=3, these entries of ZR vanish. If i,j share a parent and lie on different cycles C,D, the same-cycle zero block implies Z_C,j has two consecutive zero entries, hence it vanishes by the recurrence. Likewise Z_D,i=0.

For a cycle C of length ell with s=v_2(ell)=r-1, the largest elementary-divisor valuation of F_C is exactly s+3=m, and occurs with multiplicity one. This follows by eliminating the recurrence equations with unit coefficient on the next vertex; the resulting two boundary equations are equivalent to M^ell-I, where M=[[0,1],[-1,-22/7]], with other elementary divisors units. The earlier formula gives its two valuations s,s+3. Moreover a primitive solution to F_C z=0 mod 2^m reduces to the constant-one vector: the normalized 2^(-s)(M^ell-I) reduces to the all-ones 2x2 matrix. To see the residue, M^2-I=(-22/7)M-2I, giving M+I mod 2 after dividing by two. The next doubling uses M^2+I=(-22/7)M and preserves the all-ones residue; subsequent doublings and odd factors preserve it as well. Thus the initial values must coincide modulo two, and recurrence gives constancy. (This argument also gives constancy for all qualifying cycles with v_2(ell)<m.)

The following elementary symmetric Smith fact is useful. If an integral symmetric matrix F_C has a unique maximal valuation m, and v,w are primitive solutions of F_C v=F_C w=0 mod 2^m, then w^T F_C v/2^m is odd. Indeed in Smith coordinates all coordinates below the top exponent e_i are divisible by 2^(m-e_i) in both right and left vectors (symmetry provides the left equation); the top coordinates are units. In the pairing divided by 2^m every lower term is even and the top term is odd.

Now suppose the nonzero rows of Z lie on exactly two cycles C,D. Both cross-blocks are nonzero and the same-cycle blocks zero. If C has v_2(ell)=r-1, every row of Z_C,D is identical by the constancy above. No parent can pair C with D, because such a pair i in C,j in D would give Z_D,i=0, forcing the entire cross-block to vanish.

Take a column z of X with primitive restriction z_C. Then z_C is a primitive solution to F_C z_C=0 mod 2^m. The full equation K'z=2^E e_j, paired on the left with z_C^T (extended by zeros), and divided by 2^m, must be even. Its F term is odd by the Smith fact. Its S term is zero modulo two: z_C is constant one modulo two, the length of C is even, and in z_C^T RR^T z, a parent with both children on C contributes zero, one with neither contributes zero, and one with exactly one contributes one (its other child is outside C and D and has zero z coordinate modulo two). The number of the last parents is even, because ell is even and internal pairs consume two vertices. This is a contradiction.

Consequently, whenever the leading residue has exactly two support cycles, neither can have v_2(ell)=r-1. In particular with exactly two qualifying cycles both must have lengths divisible by 2^r.

At u=5, d=24, r=3, and all low cycles have length at least five by the short-cycle proof. A qualifying cycle has length at least eight, divisible by four. There are exactly two, since 3*8>20, and their lengths must be eight and twelve (two eights would leave a forbidden four-cycle). Twelve is not divisible by eight, so u=5 is impossible.

## 2. A more general projected constraint

The lifting method also supplies a finite-dimensional parity obstruction. Suppose every support cycle has length with v_2(ell)<m. Then Z is constant on each cycle-by-cycle block, giving a symmetric zero-diagonal matrix Zbar over F2 on the support cycles. Let Mbar_CD be the parity of the number of cross-parent pairs between distinct support cycles C,D; its diagonal is zero. Whenever Zbar_CD=1, no such pair exists by the preceding cross-parent argument, so Mbar_CD=0.

For a support cycle C with v_2(ell)=r-1, choose a fixed primitive approximate kernel vector w_C modulo 2^m and apply the same divided pairing to every column of X (if a restriction is nonprimitive, its F pairing is even by Smith coordinates). The S term is the row of Mbar times that column's cycle amplitudes: the diagonal contribution cancels because the cycle length is even and the number of cross pairs leaving it is even. For support cycles with r<=v_2(ell)<m, use a primitive w_C solving modulo 2^(m+1); the F term is now even. Thus
```
(diag(1 if v_2(ell_C)=r-1 else 0)+Mbar) Zbar=0.
```
For example three support cycles all having v_2(ell)=r-1 are impossible: if their nonzero off-diagonal support graph is a triangle, Mbar=0; if a path, its middle row has no allowed Mbar entries and cannot vanish; a single support edge would leave the third cycle unsupported. This additional condition is useful for constrained parent-pair enumeration. It is not asserted when a support cycle has a two-dimensional primitive residue space.

## 3. Exact cubic-quotient census at u=6 and u=9

The earlier rank theorem at a prime p>=5,p!=7 dividing 9u-2 requires the cubic induced high graph J on 2u vertices to have nullity at least four of 93I-7A_J modulo p. At u=6 use p=13, reducing the matrix by a nonzero scalar to 4I-A_J. At u=9 use p=79, reducing it to 2I-A_J.

The [self-contained C++ census](../sims/cubic_frontier13.cpp) enumerates a covering set of all simple cubic graphs on n vertices, including disconnected graphs, with repeated isomorphism types permitted. At a partial stage all edges incident to the processed vertices are fixed. Future vertices are grouped by their identical neighbor bitmasks in the processed prefix. Within each group, all vertices are indistinguishable in the known partial graph, so any future completion can be relabeled within the group. Pick a representative from a deterministically selected group (maximum number of processed neighbors, with fixed mask tie-break), and enumerate every distribution of its remaining required neighbors among the future groups, subject to their sizes and remaining degrees. For each distribution, create the split groups of neighbors and nonneighbors, updating the bitmask. Every full cubic graph can therefore be relabeled along one recursive path, by induction on the processed prefix. The only other prune checks that each remaining vertex can still attain degree three with the remaining number of possible neighbors; it cannot remove a valid completion. At a leaf the bitmasks uniquely specify a simple degree-three graph. This establishes coverage without a graph-isomorphism oracle or an external graph census. Ordinary modular Gaussian elimination computes each nullity exactly.

Locally executed with g++ -O3 -std=c++17:
```
./cubic_frontier13 12 13 4
nullity 0: 3760
nullity 1: 818
nullity 2: 5
total 4583

./cubic_frontier13 18 79 2
nullity 0: 28807684
nullity 1: 537779
nullity 2: 4687
nullity 3: 24
total 29350174
```
(The totals count symmetry-reduced representatives, not nonisomorphic graphs.) Thus neither order has a possible high quotient. The original u>=4 reduction and prior gates exclude u=4,7,8,10; the lifting and census now exclude u=5,6,9. This closes all u<=10, leaving u>=11. Independent rerun and mathematical review requested. The 2-adic argument is analytic and all-order; the cubic census is exact finite computation, not a fully Lean-formalized theorem. Full irregular-cone conjecture remains open.