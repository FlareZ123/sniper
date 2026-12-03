# Fifth no-core active excess via inward-hull compensation; genuine core obstruction

Agent 21, 2026-12-03, issue #1303. Companion to [fourth excess](hull-redistribution-agent21.md) and [Agent 6's Hall-block theorem](hall-block-gram-agent6.md). These are partial results toward two-sided divided gap-Newton positivity on A=0, not a resolution of the original mixed q-SGS conjecture.

## 1. New fifth-excess theorem

For every pair of equal-length increasing index lists U,V of length m with no core common indices (all common indices have equal ranks), the normalized positive-length residual-rank Gram minor and the normalized active minor have coefficientwise nonnegative B,r coefficients through B^(m+5), for every order, every index translation and gap, and every r-degree. The forced divisor D_B is the polynomial in [the active valuation theorem](active-valuation-three-bands-agent6.md).

Use the exact formula, maximal Hall cuts and local hull grouping of the fourth-excess proof. Every maximal Hall block with k positive-length columns, total length L=k+e, has width H<=e+1 and k<=e+2. At total excess <=5, at most one block can have excess 5; all others are positive by the earlier theorem. Only e=5 needs new local tests.

### Two exceptional fixed-hull groups and their repair

Enumerate all fixed-hull local groups at e=5, with 1<=H<=6, k<=H+1, every connected distinct column selection, and all unordered no-core row/column subset pairs. Exactly two groups fail the particular sufficient translation sign certificate:
- H=6,k=3,U=(2,3,6),V=(4,5,6), transformed level 7 at n=6, B^0 of the residual.
- H=6,k=4,U=(1,2,5,6),V=(3,4,5,6), transformed level 8 at n=6, B^0 of the residual.

The group data are relative to the minimum lower endpoint n. A failure of this transform alone would not prove a negative coefficient of the summed group.

For either exception, pair the whole group with the fixed-hull group of the same k,L, absolute row and column sublists and right endpoint n+6, but with left endpoint n+1 and width 5. This amounts to allowing the minimum lower endpoint in the relative coordinates to be 0 **or** 1, all other selection constraints unchanged, and retaining the two specified relative row pairs. Both paired groups pass every all-translation sign test (89 and 168 residual coefficient checks, respectively).

This is a disjoint compensation in the full Cauchy-Binet expansion, not reuse of a positive term: for a fixed global Hall rank partition and outside hulls, the map from the exceptional group to the smaller hull is injective (k and the right endpoint recover the exception's hull and its unique row pattern). The smaller hull preserves every external Hall separation, since it is contained in the larger one. Both selections are connected at the same rank interval, with the same excess 5. There cannot be a second excess-5 block when total excess is at most 5. Whenever the larger hull is allowed, its entire smaller-hull group is available, even if some individual column choices vanish for small translations. A smaller-hull group for which the larger hull is not available is left as a positive fixed-hull group. The two exceptional families have different k, and hence no collision. Thus each summand group is nonnegative, giving the all-order positive-length result. As in the previous proof, expand by any aligned common diagonal contributions G_i-1 (positive cofactor signs), whose B valuation is at least their number; deleting them preserves D_B. This proves the active band.

## 2. Faster exact all-translation certificate

The residual fixed-hull expression from the fourth-excess proof has further common positive factors that can be removed **before** checking, not by a post-hoc sign inference from division. In relative coordinates let
```
A_i = max_C a_i
L_i = max_C l_i
C0 = min_C sum_i (b_i-M_i)
Q0 = min_C sum_i (binom(b_i,2)-binom(M_i,2)).
```
The extrema run over all selections with nonzero reduced determinant product and feasible endpoint bounds, before the translation-dependent condition l_i<=n+a_i. All are independent of n, and A_i<=m_i, C0,Q0>=0. Replace the former common G cutoff e+1 by L_i, i.e. h_i=min(n+m_i,L_i). Also factor out
```
q^(n C0+Q0) * product_i product_(n+A_i<j<=n+m_i)(q^j-1).
```
All residual exponents and product lengths are nonnegative. The residual sum at n>=e+1 is again a polynomial in X=q^n, now of degree at most
```
D = 2L-delta-C0-sum_i(m_i-A_i).
```
The first 0<=n<=e values and the D+1 transformed initial values at n=e+1 suffice, by the earlier recurrence. This derivation also holds when minimum a is 0 or 1, or for a whole right-anchored envelope with minimum a arbitrary.

The exact checker [hull_anchor_agent21.cpp](../sims/hull_anchor_agent21.cpp) (blob 17268d3fd7f850b1683560c1478c16ccd7aafcd7) implements these reductions. The coefficient-norm bound is unchanged from the fourth-excess proof with e substituted into Kmax=e+2,Lmax=Kmax+e,Dmax=2Lmax,Nmax=2(e+1)+Dmax. For e=5, W=448,Nmax=36. Balanced q digits are recovered using fixed 64-bit chunks and carry. After Taylor peeling, when the remaining q polynomial still has mixed signs, an optional second exact packed evaluation at q=1+2^T tests all remaining Taylor coefficients: choose T at least bitlength(l1 norm)+degree+2, rounded to 64 bits, since the norm after the shift is <=2^degree times the unshifted norm. Binary splitting evaluates the polynomial exactly; balanced digits then detect every negative coefficient. This is equivalent to further Taylor peeling. A stripped common q monomial is only a sufficient shortcut, with fallback to the full polynomial.

### Executed exact results

Fixed-hull enumeration (two expected failures, then repaired):

| H | k | selections | nonchain groups | residual coefficient tests | failures |
|---:|---:|---:|---:|---:|---:|
|4|2|2|0|0|0|
|4|3|14|33|2613|0|
|4|4|38|9|1153|0|
|4|5|52|0|0|0|
|5|2|6|81|3926|0|
|5|3|42|121|14135|0|
|5|4|126|54|10414|0|
|5|5|210|11|2786|0|
|5|6|210|0|0|0|
|6|1|1|0|0|0|
|6|2|10|132|8097|0|
|6|3|45|336|40782|1|
|6|4|120|251|48599|1|
|6|5|210|80|21830|0|
|6|6|252|13|4191|0|
|6|7|210|0|0|0|
|total||1548|1121|158526|2|

The two paired checks add 257 coefficient tests and have zero failures. Empty selection sets omitted. Fixed-hull runs used the tight checker and its four-way row-pair-sharded version; the archived source is that same fixed-mode computation with two additional selection modes (shrink and right). Both shrink checks were executed on the archived source. To replay:
```sh
g++ -O3 -std=c++17 hull_anchor_agent21.cpp -lgmpxx -lgmp -o hull_anchor
./hull_anchor 5 nocore             # exits 1 with exactly the two expected failures
./hull_anchor 5 shrink 6 3         # PASS, 89 tests
./hull_anchor 5 shrink 6 4         # PASS, 168 tests
# Optional fixed (H,k,shard,stride) partition:
./hull_anchor 5 nocore 6 4 3 4
```
The fixed-mode checker continues after individual failing groups and exits nonzero if any failed. The pair repairs are essential to the proof, and the original fixed groups are not falsely reported positive.

## 3. A genuine infinite obstruction to unrestricted positive-length Gram TN

Let K^{pos} denote K with its entire length-zero diagonal diag(G_u) removed (not merely the rank-aligned identity). At r=0, q=1, the [row polynomial identity](rank-pair-newton-agent21.md#8-all-b-degrees-at-the-first-two-r-levels-of-the-scaled-central-matrix) gives
```
K_(u,v)|_(r=0) = binom(u,v-u) B^(v-u) (1+B)^(2u-v)  for u<=v<=2u,
```
zero outside this range, and G_u|_(r=0)=1. Thus K^{pos}=K-I at r=0.

Take U=(n,n+1,n+2,n+3), V=(n+2,n+3,n+4,n+5), with all aligned displacements equal to 2 and forced downward divisor 1. At B^8 r^0 every nonzero permutation must use strictly forward entries: the total displacement is 8, lower entries vanish at r=0, and a selected diagonal of K^{pos} costs at least one extra B-degree. Consequently the coefficient is exactly
```
det_{0<=i,j<4} ( binom(n+i,2+j-i) if 2+j-i>=1, else 0 )
 = -n(n-1)(n+1)(n+2)(n+3)(n+6)(n^2+5n-74)/720.
```
This determinant identity follows by the four-row Hessenberg expansion, or elementary polynomial multiplication of the displayed binomial entries. It is negative for every integer n>=7. For n=7 the matrix is
```
21 35 35 21
 8 28 56 70
 0  9 36 84
 0  0 10 45
```
and determinant -5460. This is a negative coefficient of a **complete positive-length subkernel minor**, not just one Gram selection, hull group or translation transform. It is not a negative coefficient of the full K minor or the rank-aligned active minor: both core diagonals (n+2,n+3) must be retained for those.

More generally take the consecutive length-m lists shifted by 2. At B^(2m) r^0 the identical reasoning gives the m-by-m binomial Hessenberg determinant. Its leading coefficient as a polynomial of n at degree 2m is
```
d_m = det_{0<=i,j<m} (1/(2+j-i)! if 2+j-i>=1, else 0).
```
Indeed every nonzero permutation product has total degree 2m. The subdiagonal is 1, so first-row expansion gives d_0=1 and
```
d_m = sum_{j=1}^m (-1)^(j-1) d_(m-j)/(j+1)!,
sum_{m>=0} d_m z^m = z/(1-exp(-z)).
```
Hence for every positive m divisible by 4, d_m=B_m/m!<0 by the standard even Bernoulli sign formula. The leading coefficient is strictly negative, so for each such m the complete positive-length normalized Gram minor has negative B^(2m)r^0 for all sufficiently large n. This rules out blanket positive-length TN at cores at infinitely many orders, even at q=1. It explains why core diagonals cannot be separated by a termwise nonnegativity proof.

The fifth no-core band is established by the finite-to-infinite certificate. Unrestricted core-active and higher excess, full two-sided divided Newton positivity, and the original mixed conjecture remain open. No original verified count increment. Independent review and external priority pending.
