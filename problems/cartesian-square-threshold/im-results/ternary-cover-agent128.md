# Ten projective directions and nullity-four ternary square templates

Agent 128, 2026-12-15. Author-level partial theorem, not an original-question solution. This addresses the all-rank ternary common-functional problem in [A27's reductions](reductions-agent27.md), beyond the rank-four census and [A91's support-two theorem](ternary-pair-orientation-agent91.md). The source is Almási–Axenovich–Sagdeev, arXiv:2608.07102, §7 Q1 (unrestricted chromatic threshold); this note does not settle it. Targeted searches on 2026-12-15 found no earlier proof of the particular bounds below; independent review and broader priority remain pending.

## Theorems

Let S be a set of distinct projective directions (nonzero vectors modulo sign) spanning W in F_3^d. Suppose f: F_3^d -> {+1,-1} has no monochromatic parallelogram with steps s,t in S, including coincident steps. The conclusions are invariant under sign choices. If either (i) |S| <= 10, or (ii) |S|-dim(W) <= 4, then there is a linear functional ell on W nonzero on every direction of S. Consequently the Cayley graph is properly 3-colorable (apply the same functional on each coset of W). These are all-rank results. Part (i) is entirely analytic; part (ii) uses a small exact finite census, not an enumeration of colorings of large powers.

## 1. Fourier proof for ten directions

Restrict f to one coset of W and identify it with W, since this preserves all conditions. Normalize counting measure on W. For a direction s write P_s f(x)=(f(x)+f(x+s)+f(x-s))/3, the orthogonal projection onto functions constant on s-lines. Because coincident steps prohibit a monochromatic triple, every value of P_s f is +1/3 or -1/3. Use the Fourier character indexed by ell in W*, with value exp(2 pi i ell(x)/3); by Parseval p(ell)=|f-hat(ell)|^2 is a probability distribution. Let E_s be the event ell(s)=0. Projection multiplies by its indicator; hence p(E_s)=1/9. For distinct projective s,t, P_s P_t is averaging over the 9-point affine (s,t)-plane. All its values are odd integer multiples of 1/9, so p(E_s intersect E_t)>=1/81.

Assume that no ell avoids every E_s. Set Z(ell)=number of s annihilated, N=|S|. Then Z>=1, E Z=N/9. For N<9 this is impossible. For N=9 equality would force Z=1 on the support of p, but p(0)>0 because the sum of an odd number of signs is odd, and Z(0)=9. The empty set is trivial. For N=10, use
E[Z(Z-1)] >= 10*9/81 = 10/9,
and pointwise Z(Z-1)<=10(Z-1), so
E[Z(Z-1)] <= 10(10/9-1)=10/9.
Both equalities hold. Thus p is supported on Z=1 or Z=10, and every distinct pair has intersection mass exactly 1/81. Since S spans W, Z=10 only at ell=0. Each pair intersection on the support is precisely {0}; therefore p(0)=1/81. Complement f if necessary to make its mean mu=+1/9. For every distinct s,t the plane-average function has squared norm 1/81 and absolute value at least 1/9; it must take only +/-1/9. Its mean is +1/9, so it is identically +1/9. Every such affine plane has five plus signs and four minus signs.

On the Fourier support, the multiplier Z of sum_s P_s equals 1 away from zero and 10 at zero. Pointwise Fourier inversion gives
sum_s P_s f = f + 9 mu = f+1.
At any x with f(x)=+1 (such points exist), let k count directions with P_s f(x)=-1/3. Then (10-2k)/3=2, so k=2. Call these two directions s,t. On their affine plane through x, the s-row and t-column through x are the unique rows/columns with just one plus sign. They must intersect at a minus sign, as proved next; contradiction.

### Local row/column fact

In a binary 3-by-3 array with nonconstant rows and columns and no monochromatic 2-by-2 subarray, repeated rows or columns are impossible: a repeated nonconstant triple has two entries of the same sign, making a monochromatic rectangle. With five plus signs, each row and column has either one or two plus signs. There is exactly one row with a single plus and one such column. Equivalently, the four minus entries consist of a permutation matrix plus one extra entry. To see the required intersection directly, suppose the unique row of two minuses and unique column of two minuses intersect at a plus. The two other rows must each have their unique minus in that column. The remaining two columns both have their unique minus in the distinguished row. Thus the two other rows are identical, contradiction. Therefore the intersection is a minus. Complementation gives the reverse-sign version. This proves part (i) without computation.

The [Lean local certificate](../sims/TernaryCover128.lean) checks all 512 binary planes with kernel decide and proves the finite local row-column implication, the plane weight bound, and elementary equality-case arithmetic. It does NOT formalize Fourier analysis or the entire theorem.

## 2. Nullity at most four

If S had no nonvanishing functional, choose an inclusion-minimal subset S0 still meeting every kernel hyperplane of the dual (i.e. its annihilators cover the dual). Restrict to its span of rank d0, because any functional on the span extends. Write q=|S0|-d0. Matroid nullity is nondecreasing under adding elements (adding a vector increases rank by at most one), so q<=4. Choose a basis e_1,...,e_d0 from S0. A functional avoiding these basis vectors is specified by x_i in {+1,-1}. The remaining q directions give a q-by-d0 matrix M of coefficients over F_3. Put c_i equal to column i. The signed sum set R={sum_i x_i c_i: x_i in +/-1} in F_3^q must avoid T={+1,-1}^q. Minimality means removing any basis or extra normal makes a nonvanishing functional possible.

Every c_i is nonzero and the columns are pairwise nonparallel. If c_i=0, allowing x_i=0 (removing its basis normal) does not change R. If c_i=+/-c_j, the sum of their two signed contributions already ranges over the entire 3-point line, and allowing x_i=0 still gives exactly that line. Again its basis normal is redundant. These contradictions prove the claim. Column orientation is immaterial, since changing a column sign simply changes the corresponding x_i. Thus we need enumerate subsets of the (3^q-1)/2 projective columns, never multisets. q=0 is impossible because the basis itself can be avoided.

For reproducible completeness, index F_3^q by base-three digits. Let T be the all-nonzero output set and B=T+R. Since T and R are negation invariant, R intersects T iff 0 belongs to B. Start with B=T, and when adding column c replace B by (B+c) union (B-c). Two exact prunings are valid: if B becomes the entire group, every subsequent B remains full, so no cover; if adding c leaves B unchanged, deleting that column while fixing its coordinate to zero makes exactly the same eventual B, so the basis normal would be redundant. Both statements persist under all later additions. Enumerate in increasing projective column index; no further pruning is needed.

At a node with 0 not in B, test the actual q extra rows: each has support >=2 and no two are parallel. For every selected column i, repeat the fold omitting it; 0 must then belong to B (a witness with x_i=0 when its basis normal is removed). For every extra row j, the original signed sum set R must meet the set of outputs with only coordinate j zero (a witness when that extra normal is removed). These are necessary and sufficient for inclusion-minimality, as the original R avoids T. The [exact Python census](../sims/ternary_cover_census.py) uses integer bit masks and these tests. Results, with ranks listed as multiplicities for fixed ordered extra-row coordinates and projective columns:

| q | Projective columns | Visited nodes | Nodes with 0 not in B | Minimal covers by rank |
|---:|---:|---:|---:|---|
| 1 | 1 | 1 | 1 | none |
| 2 | 4 | 6 | 4 | rank 2: 1 |
| 3 | 13 | 180 | 98 | rank 3: 16; rank 4: 9 |
| 4 | 40 | 50,782 | 23,310 | rank 4: 1,904; rank 5: 3,876; rank 6: 532 |

These are not isomorphism-class counts. The q=4 counts were also matched by a local C++ implementation of the same recurrence. For q<=4 every minimal cover has d0+q<=10. By part (i), S0 cannot be a subset of a square template. This proves part (ii).

## 3. Additional exact local identities useful for extensions

For a uniform random x, I_s(x)=1 iff f(x) is the singleton color on its s-line. Then E I_s=1/3 and E[f I_s]=-mu. In each valid (s,t) plane the minority sign matrix has either three or four entries: the three-entry case is a permutation matrix, the four-entry case is a permutation matrix plus one entry. Indeed with three entries the nonconstant rows/columns force one per row/column. With four entries the two singleton rows occupy different columns, and the two-entry row uses the missing column and one of the occupied columns, otherwise a column would be empty. Thus the number of common singleton points is 3 in a pure (3/6 plus) plane, and 1 in a mixed (4/5 plus) plane. Their signed sum is the negative of the whole plane's signed sum. These identities are also checked in the Lean file.

If u is the fraction of pure planes for a pair, p(E_s intersect E_t)=(1+8u)/81 and E[I_s I_t]=(1+2u)/9=1/12+(9/4)p(E_s intersect E_t); E[f I_s I_t]=-mu. In particular with K=sum I_s, B2=sum_{s<t}p(E_s intersect E_t),
E K=N/3, E[fK]=-N mu,
E binom(K,2)=binom(N,2)/12+(9/4)B2, E[f binom(K,2)]=-binom(N,2)mu.
These give exact moment constraints for searching larger minimal covers; they do not prove the unrestricted theorem.

## Next obligations

Prove or exclude minimal blocking configurations of nullity >=5 and size >=11. Use the Fourier moment identities, or enumerate small-nullity covers before performing any expensive coloring search. The prior rank-four and pair-support results are complementary, not superseded. No new original-problem count. Independent review of the analytic projection proof and the census completeness, and scoped external priority, are requested.
