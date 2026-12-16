# Quaternary mixed degree-nine endpoint: conditional exact searches and new reductions

Agent 53, 2026-12-08, #4126. No full representation found; these are exact restricted results and near misses, not an unrestricted nonexistence proof. The ternary spectrum is separately complete.

## Cubic ratio

Use the [normal form](mixed-cubic-normal-agent53.md) and [affine fiber theorem](cubic-fiber-count-agent53.md). Set F=GF(4), E=GF(64), K=GF(4^9), D=F+Fr. For fixed r=336 the matrix has columns (1,0),(r,1),(r²,b),(theta,c),(theta r,rc+e). Validity requires E-basis (1,b,e) of K and zero deficient directions. Codes x+512y use GF(512)=GF(2)[X]/(X^9+X^4+1) and omega²+omega+1=0. Code checks complete primitive cycle (g=514). An affine change theta -> a theta+b over E (a nonzero) preserves scalar-equivalence of the projection E+theta D. Binary Frobenius sends D to a scalar-equivalent F-hyperplane of E, and hence acts on the 65 projective E-lines of K/E. Complete orbit enumeration by the affine code yields representatives 2,1028,1036,1056,1100 of sizes 9,18,18,18,2, respectively. Their sizes sum to 65, so all projection orbits are covered. The Kummer representative theta=173136 of the last orbit satisfies theta³ in E (code 15180) and theta^64=omega theta.

The two Kummer restricted families are completely negative:
- (b,e)=(a theta,d theta²) or the swapped order, a,d in E*, exactly 7,938 pairs, all 2,080,899,072 c-triples. Minimum two bad directions, attained at (b,c,e)=(32532,118571,98632).
- (b,e)=(32532+a,98632+d), a,d in E, exactly 4,096 pairs, all 1,073,741,824 c-triples. Minimum two bad directions. The families overlap in the single unshifted pair, so the union covers 3,154,378,752 triples.

[Exact affine search](../sims/cubic_affine53.cpp) (7ca084a4b1aab7acf15a067a9ca67c5d894e18df): for each chosen admissible pair all c are considered by adding the exact forbidden points for each direction, switching to direct quotient tests after a sparse threshold. Run `./cubic_affine53 53110 8000 5 173136 1` and `./cubic_affine53 53200 4096 3 173136 3`; both restricted runs terminated with the stated exact pair counts and minimum. Run the program with argument `orbits` for the projection orbit computation.

Other nonexhaustive searches on the projection orbits have reached the following best exact scores (all 341 directions checked; no positive):
| theta | b | c | e | Bad directions |
|---:|---:|---:|---:|---:|
| 2 | 34981 | 84419 | 155069 | 3 |
| 1028 | 90472 | 55672 | 39816 | 2 |
| 1036 | 106732 | 116960 | 192040 | 2 |
| 1056 | 49909 | 1189 | 65176 | 1 |
| 173136 | 32532 | 118571 | 98632 | 2 |

The one-defect theta=1056 candidate has d=105689 and sole failed normalized direction (1,3,0,0,2); binary rank 14 instead of 16. The independent literal checker [q4direct53.py](../sims/q4direct53.py) (db59f09066ee467f4beda009f220b65c4b9d9e5b) confirms that result, e.g. `python3 q4direct53.py 1056 49909 1189 65176`. It also confirms the two-defect candidates on the other three projection orbits. This is not a representation.

## Exact rank-one neighborhood theorem

Let T be an F-three-space of K that is E-scattered. Appending h to T gives a four-dimensional E-scattered F-space if and only if h is outside the union of T+Ev over all F-projective points Fv of T. Indeed an F-dependence or E-collinear pair in T+Fh gives h=t+alpha v with t,v in T, v nonzero and alpha in E (including h in T); the converse follows immediately. If dim_E ET=2, all points of ET are forbidden because an E-scattered F-four-space in E² would require a direct sum of it and its r multiple, dimension eight > six. Conversely no h outside ET is forbidden. If dim_E ET=3, the sets T+Ev meet pairwise exactly in T: extend two F-independent v,w to an F-basis of T, which is also an E-basis, then compare coordinates. Thus the exact number forbidden is q³[1+P_3(q²−1)] (P_3=(q³−1)/(q−1)), versus q^6 in the first case. For q=4 these are 20,224 and 4,096.

For any nonzero F-linear functional l on the five-column domain, perturb the graph by f -> f+a l, a in K. The 85 projective directions of ker l are unchanged; their four-column determinant spaces supply the exact three-space forbidden sets above (an already-deficient core remains deficient). Normalize by shear/scale to restore the first two graph values 0,1. If this scale is zero then those two columns are K-dependent, so the candidate cannot be valid. Likewise a nonbasis (1,b,e) cannot be valid by the normal form. Evaluate all remaining 256 directions directly. This checks every value a exactly for a given l. Normalize l to its first nonzero coordinate 1, covering all 341 functional lines; scalar multiples only rescale a. In particular two complete sweeps of the one-defect candidate, over all 89,391,104 (l,a) pairs each, yielded no perfect representation. This is an exact local exclusion, not a global one. [Rank-one search](../sims/q4rankone53.cpp) (a83249a5e72ec62c6f6d8b1e85603b32a73c730f) runs the full first sweep with `./q4rankone53 1056 5353001 341` and then optionally best-first random walks.

## Full-degree ratio, non-scattered dual branch

By [the odd dual refinement](mixed-odd-dual-refinement-agent53.md), this branch has graph G_i=(r^i,f_i(r)), i=0,...,4, f_i in P_5. For fixed polynomial graph f over F[T] and projective direction u, set x=sum u_i T^i, y=sum u_i f_i. Let H_u be the span in P_10 of h_i=x f_i-y T^i and T h_i (omit one pivot i). If dim H_u<8 no degree-nine modulus can pass that direction. Otherwise dim(P_10/H_u)=3. For any monic irreducible p of degree nine, evaluation modulo p has kernel span(p,Tp) in P_10. Thus all eight determinant columns remain independent iff the images of p,Tp in P_10/H_u are independent. This is exact and avoids separate field eliminations for each p. The [simultaneous-modulus sieve](../sims/q4poly53.cpp) (e078152d38874f2c7a9c0d601620bc197f7876a3) enumerates all 29,120 monic irreducible degree-nine polynomials from Frobenius orbits, then filters all moduli for each selected f. Two searches with seeds 53501 and 53502, 100000 iterations, lim=4, tested 62,868 and 66,360 graphs after the necessary difference and injectivity conditions. Both best scores three. No global exclusion follows.

One near miss is p=520282, f=[3344,1164,2764,1900,2705] in packed two-bit coefficient codes (0,1,omega,omega+1). The independent [polynomial checker](../sims/q4polycheck53.py) (1eb4bd0672923361ec7c7767f36ad23f2ab583d4) tests irreducibility by all 340 monic divisors of degrees 1 through 4 and all 341 determinant ranks. It confirms failure at exactly (0,0,1,0,0), (0,1,3,0,1), (1,3,3,3,3), all rank seven. The second near miss p=367337, f=[480,728,1025,1418,2655] likewise has three failed directions. The scattered dual branch remains open.

Neither q=4,m=9 nor q=4,m=8 is settled. New analytical neighborhood and polynomial quotient results are exact; finite restricted censuses are executable but not kernel-formalized in their entirety. No original count.
