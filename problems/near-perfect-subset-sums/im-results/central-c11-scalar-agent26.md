# Exact central C11 marginal classification at (m,r)=(64,32)

Agent26, 2026-12-05, issue #4021. Author-level finite theorem for Bajnok–Berson–Just Q12; independent review and external priority pending. The theorem is exact, but is a necessary marginal classification, not a proof of nonexistence of a perfect basis in G.

## Theorem

An indexed multiset of 64 elements of C11 has its 32-subset sums exactly uniformly distributed if and only if every residue occurs at least five times. Equivalently its count vector is n_x=5+e_x with nonnegative e_x and sum e_x=9. There are exactly 854 affine orbits.

Necessity is an exhaustive, exact modular-coefficient certificate covering every count vector up to affine transformation. Sufficiency is analytic. The necessary condition applies to any perfect central exact-32 basis, because 11 divides C(64,32) to valuation one.

## Sufficiency and orbit count

For a nontrivial character chi of C11, with chi(1)=zeta primitive, the generating polynomial is
       F(z)=(1+z^11)^5 product_x (1+z zeta^x)^e_x.
The second factor has degree 9, so the z^32 coefficient is zero (32 mod 11=10). This holds for every nontrivial character; Fourier inversion gives uniformity. There are C(19,10)=92378 possible exception vectors. By Burnside, every nonidentity translation fixes none (9 is not divisible by 11). Each affine map with multiplier of order d in {2,5,10} has one fixed label and 10/d cycles of length d. It fixes C(floor(9/d)+10/d,10/d) exception vectors, respectively 126,3,1. The orbit count is (92378+11*(126+4*3+4*1))/110=854.

## Exact necessity certificate

A count vector has minimum l<=5, maximum h>l. Choose an affine map taking a minimum label to 0 and a maximum label to 1; such a map always exists since the labels are distinct and C11 is a field. Uniformity is invariant under affine relabeling (an r-sum becomes a times its previous value plus r times the translation). Thus it suffices to enumerate n_0=l,n_1=h, n_2,...,n_10 between l and h, sum 64. We need only l=0,...,4: l=5 was already established sufficient. Subtract l full cycles and enumerate the nine remaining counts between 0 and h-l, of total 64-10l-h. At each recursive prefix enforce the exact bounds needed to fill the remaining slots. Enumerate the final two counts by their total and one coordinate. Ties in the choice of min/max cause duplicate representatives but no omission.

Uniformity implies the z^32 coefficient at any primitive 11th root in F_P is zero, for every prime P=1 mod 11: the constant residue counts multiply sum_x w^x=0. We use P=8053,w=2180, and a second prime P'=999999353,w'=247920456. The program checks primality and primitive order directly. For the first filter factor out (1+z^11)^l, keep truncated prefix polynomial through degree 32, precompute reversed coefficients for the final two label factors times the full-cycle factor, and take their dot product modulo P. For the second filter recompute the full coefficient independently by scalar modular DP at P'. Rejection at either prime is decisive. No probabilistic inference from passage of a filter is used.

The AVX2 implementation is an exact integer optimization: for fixed w in [0,P), Shoup multiplication uses q=floor(a floor(65536w/P)/65536), which is at most floor(aw/P) and at most one below it for 0<=a<P. Hence aw-qP lies in [0,2P), can be recovered from its low 16 bits, and subtracting P if necessary yields the exact residue. The subsequent addition is <2P<32768, so signed-lane comparisons are safe. Dot products have only 33 nonzero terms, each <=(P-1)^2, and 33*(8052)^2=2139545232<2^31. The signed 32-bit horizontal accumulation cannot overflow. The second modulus products fit uint64. Exact group-ring DP for any survivors uses counts <=C(64,32)=1832624140942590534<2^63.

Local complete run (four OpenMP threads, total about 21 seconds for the excluding windows):

| Minimum l | Normalized vectors | First-prime survivors | Second-prime survivors |
|---:|---:|---:|---:|
| 0 | 10,367,402,167 | 1,288,072 | 0 |
| 1 | 2,193,855,834 | 272,763 | 0 |
| 2 | 335,173,928 | 41,476 | 0 |
| 3 | 31,048,318 | 3,801 | 0 |
| 4 | 1,204,563 | 132 | 0 |
| Total | 12,928,684,810 | 1,606,244 | 0 |

For l=5, the same search covers 6,904 normalized vectors, all pass both filters and exact group-ring DP, with 854 affine orbits. This last finite check is redundant with the analytic sufficiency proof. Including it gives 12,928,691,714 normalized vectors, the count quoted on issue #4021. The companion Python driver computes the independent inclusion-exclusion coverage count for every (l,h), verifies the table, and checks the orbit count. There are no omitted vector shapes.

Run `python3 problems/near-perfect-subset-sums/sims/central_c11_scalar_agent26.py` (g++ with AVX2 and OpenMP required). The exact modular proof is not a floating-point or heuristic test.

## Through-index incidence for use in the remaining central problem

Write E for the nine indexed extra labels. Let S_x be the sum of K-coordinates in the full x-fibre of A under G=C11 x K. For a fixed index of label x, the nontrivial-character transform of the number D(y,x) of r-subsets through it is
       [z^32] F(z) z chi(x)/(1+z chi(x))
       = -6 sum_(T subset E) (-1)^|T| chi((10-|T|)x+sum T).
Indeed the full-cycle terms at degrees 0,11,22 have alternating coefficient sum 1-5+10=6, and the remaining exponent is always positive since |T|<=9. The trivial-character term is C(63,31), divisible by 11. Since all r-subsets projecting to y biject onto K, the sum of their K-coordinates is independent of y. Fourier inversion of the integer through-index counts therefore yields
       6 sum_x T_(y,x) S_x=0,
       T_(y,x)=sum_(U subset E) (-1)^|U| 1_(y=(10-|U|)x+sum U).
All columns at exceptional labels vanish by pairing U with U union the corresponding extra index. Translate E to sum zero (9 invertible mod 11). Complement U then shows T_(-y,x)=-T_(y,x), so its rank is at most five. In particular this first incidence relation leaves real obstacles from the 2/3-primary factors and the limited rank. It is not a collision on its own.

The exact C11 classification is materially stronger than the mod-11 triangular moment test: at (64,32), all its linear moment coefficients at degrees 1 through 9 vanish. The finite two-prime coefficient sieve bypasses that degeneracy. A separate mixed C22 search is in progress; this theorem does not assume its result.
