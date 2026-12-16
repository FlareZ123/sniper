# Whole-slice curvature: full q >= 5/2 Newton positivity and a wider unshifted band

Agent 17, 2026-12-02, issue #1303. This strengthens the [q>=3 grouped theorem](central-group3-agent17.md) and [original upper-band theorem](partition-envelope-agent17.md). Both conclusions concern the scaled polynomial central kernel, not just numerical Stieltjes positivity. The full original-shift interior and original mixed Sokal conjecture remain open; no original-problem count increment.

## 1. Statements

Keep K,L,G,g,W,F and E_(uvb)=[B^b]K_uv from the preceding proofs and [Agent 21](rank-pair-newton-agent21.md). For row gap a=w-u>0 and column gap c=v-z>0, write g=ac and lambda(a,c)=2^max(2,a,c).

**Theorem A.** At q=5/2+s, every rectangle satisfies the polynomial comparison

    K_uz K_wv >= lambda(a,c) K_uv K_wz.

All minors of K,L have nonnegative coefficients in B,s. Every divided Hankel gap-Newton coefficient of F_n=q^binom(n,2)G_n with both independent initial shifts and both independent excess-gap lists is nonnegative in B,s, at every order, degree and gap. This holds for every real base q0>=5/2.

**Theorem B (original q=1+r).** Let U,V be strictly increasing lists of the same length m>=2, with n=min(U union V)>=2, minimum row gap a0 and minimum column gap c0. For a feasible B^b slice of det K[U,V], let D(b) be its exact leading degree (maximum aligned allocation degree, [Agent 25](top-r-degree-central-agent25.md)). Put

    H0=floor((2/5) max(2n-3, (n-1)(a0+c0)/2)).

Every coefficient of r^h with h>=D(b)-H0 is nonnegative, at all B-degrees, orders and gaps. More precisely in this entire band the determinant dominates (m+1)2^(-m) times its aligned product. In particular with unit minimum gaps the band width is at least floor((4n-6)/5)+1 coefficients, independent of B-degree. All earlier upper and lower bands remain valid independently. The same slice-bound lift, with an appropriate convolution of degree bounds for the positive g column factors, holds for L.

## 2. A weaker sufficient curvature criterion

The [division-free all-gap criterion](curvature-lift-agent23.md) of Agent 23 uses 4^(ac) for every rectangle. Its proof actually works under lambda(a,c). We give the modification precisely.

For an m-square A with nonnegative entries in a partially ordered commutative ring, set T_j=A_(1,j) det A[2..m,columns except j], and ell_m=(m+1)/(2m). Inductively ell_m T_1<=det A<=T_1. For j>=2 compare T_j and T_(j+1) by peeling j aligned entries from their respective cofactors. The common tail and common j-1 entries agree; the product of the j inductive lower-bound constants ell_h is >=2^(-j). The rectangle using rows 1,j+1 and columns j,j+1 has actual row gap >=j and supplies lambda>=2^j. Hence T_j>=T_(j+1)>=0. Alternating Laplace summation bounds det A between T_1-T_2 and T_1. The first rectangle has lambda>=4, so the two cofactor bounds give T_2<=T_1/(4 ell_(m-1)); ell_m=1-1/(4 ell_(m-1)). This starts at m=1, needs no cancellation or polynomial division, and gives det A>=(m+1)2^(-m) prod A_(i,i). Transposition is harmless since lambda is symmetric.

## 3. Large gap products: g>=7

Set Q=5/2, p=2/5. Let P_j=prod_(k<=j)(1-p^k)^(-1), P=P_infinity, A(e,k)=sum_(j>=0)p^(j^2+ej)P_j^k. By the entry envelope and inversion transport of Sections 2--3 of the q>=3 proof, at q=Q+s every feasible E_uvb of degree d satisfies E_uvb<=U q^d, where

    U=max(P^2 A(1,1)A(1,2), P A(0,1)A(0,3),
          P^3 A(1,1)^2, P^2 A(0,2)A(1,1)).

A sorted product S receiving an inverted allocation I is >=P^(-2)q^deg S; the degree gain is Delta=2g+c*, c*>=0, and sum over its inverted preimages p^c*<=1/(1-p). Hence sum I <= [U^2 P^2/(1-p)] Q^(-2g) S. The [rational checker](../sims/central-whole25-tail-agent17.py) bounds P by the first-three-factor reciprocal times (1-p^4/(1-p))^(-1), and A by 1+p^(1+e)/(1-p)^k+P^k p^(4+2e)/(1-p^(5+e)). It proves

    U^2 P^2/(1-p) < (Q^2/2)^7.

Since lambda(a,c)<=2^g for g>=2, summing over images proves Theorem A's rectangle whenever g>=7. The numerical upper bound on the prefactor is 2551.448; the code uses exact fractions.

## 4. Whole-slice degree alignment

For g<=6 there are 14 ordered positive gap pairs. Instead of allocating individual inverted products to individual sorted products, compare an entire B^b slice at its true maximal sorted degree D. For the sorted pairing write x1=u+z-b1, x2=w+v-b2. For the inverted pairing use x1=u+v-b1, x2=w+z-b2. In both cases T=x1+x2=u+w+z+v-b is fixed, t=floor(T/2), epsilon=T-2t in {0,1}, and k=x1-t. The feasible x coordinates for an entry (i,j) are j<=x<=2min(i,j), with structural support max(i,j)<=2min(i,j). Its degree is

    d(i,j,b_i)=(i^2+4ij-j^2-x^2-b_i)/2.

The sum of degrees differs between sorted and inverted at the same k by 2g. All dependence on k in either product degree is -k(k-epsilon). Thus if m0=min_(sorted feasible k) k(k-epsilon), the losses from D are exactly

    sorted:    k(k-epsilon)-m0,
    inverted:  2g+k(k-epsilon)-m0.

The second loss is >=2g by previous inversion transport (indeed its image has at least the degree gain 2g). For each pairing any exact degree loss is attained by at most two k, because the loss is a quadratic. This is the key bounded multiplicity, independent of total B-degree or any original index.

If both sorted entries are weakly lower and at least one is strictly lower, transpose the rectangle and multiply by the common polynomial (W_u/W_z)(W_w/W_v), using K_ij=(W_i/W_j)K_ji. Both factors are polynomials with nonnegative coefficients at q=1+r, hence also at Q+s. If the inverted slice is nonzero, all involved indices are positive (row or column zero is supported only at zero, making the inverted product zero). It suffices to check all-upper rectangles (z>=w) and retained mixed rectangles (u<v,w>z, at least one sorted upper or both diagonal). In the retained cases both products have at most one strict-lower entry.

## 5. Infinite absolute tail

Use the five coefficientwise entry majorants of Section 4 of the q>=3 proof. With partition series P(X), its first j factors P_j(X), distinct-part series R(X), R_j(X), and S(e,k,F)=1+sum_(j>=1)X^(j^2+ej)P_j(X)^k F(j)/(1-X), they are

    Up=P^2 S(1,1,R) S(1,2,R_j),
    Z=P S(0,1,R) S(0,3,R_j),
    Lo1=P^3 R S(1,1,R) S(1,1,1),
    Lo2=P^2 R^2 S(0,2,1) S(1,1,1),
    Lo3=P^3 R^2 S(1,1,1) S(1,1,1).

The actual absolute reversal of any product of two entries is bounded by P^18. In the retained rectangles let U(X) be the coefficientwise minimum of P^18 and the maximum of Up^2,Up*Z,Up*max(Lo1,Lo2,Lo3),Z^2. The preceding degree-loss multiplicity gives the absolute coefficient bound on the complete degree-aligned difference

    V_g(X) = 2 U(X)/(1-X) * (1+2^max(2,g) X^(2g)).

Here 2^max(2,g)>=lambda for every ordered gap pair with product g. The checker computes U,V_g through degree 300 exactly. For degrees above 300 use x=9/20, P(x)<3, 2^max(2,g) x^(2g)<1 and 4/(1-x)<8. The universal remainder in the p-weighted tail is at most 8*3^18*(p/x)^301. For H=52 the exact rational bounds for sum_(j>H)[X^j]V_g p^j are all <1/4, with approximate values

| g | upper bound |
| --- | ---: |
| 1 | 0.200212 |
| 2 | 0.123512 |
| 3 | 0.110389 |
| 4 | 0.101208 |
| 5 | 0.094920 |
| 6 | 0.090708 |

No numerical sampling is used for these inequalities. It therefore suffices to certify every weighted prefix through degree 52, with final weighted prefix >1/4. The earlier Abel lemma then gives coefficientwise positivity at q=Q+s, including every coefficient below the finite reversal depth.

## 6. Exact finite saturation of whole slices

An entry profile is (e,A,f)=(j-i,b_i-|j-i|,i-b_i), with A=2min(i,j)-x and f=x-j. It is feasible exactly if A,f>=0, and A+f>=-e for e<0. The entry reversal modulo X^(H+1) depends only on min(e,L),min(A,L),min(f,L) for e>=0, and on e,min(A,L),min(f,L) for -6<=e<0, with H=52,L=70. This is the exact Gaussian/cutoff saturation of the preceding two proofs: i^2+j^2<=H in the two internal loss indices implies i,j<=7,i+j<=10. Each affected Gaussian rectangle dimension stays >=L-6-10>H. A clipped large parameter in a nonzero loss term forces that term beyond H. The cutoff count is <=6+7=13, so whenever clipping occurs selected-index corrections are invisible through H (u-c>=70-13>H). The unchanged partition truncation and signed g_h factors complete the proof. Negative e stays bounded by 6 in retained mixed cases.

We now compress the *whole* slice, including every allocation that contributes through H. In all-upper rectangles set d=z-u>=a, J=t-z, K=2u-t, so J>=floor(c/2), K>=-a (when the slice is feasible), u=d+J+K. The sorted entry profiles at k are

    (d, K-k, J+k),
    (d+c-a, K+2a-epsilon+k, J+epsilon-k-c).

The inverted profiles are

    (d+c, K-k, J+k-c),
    (d-a, K+2a-epsilon+k, J+epsilon-k).

In mixed rectangles 1-c<=d<=a-1, use J=t-u, K=2u-t so u=J+K. Here J>=d+floor(c/2), K>=-min(0,d)-min(a,d+c). The sorted profiles are

    (d, K+2min(0,d)-k, J+k-d),
    (d+c-a, K+2min(a,d+c)-epsilon+k, J+epsilon-k-d-c).

The inverted profiles are

    (d+c, K+2min(0,d+c)-k, J+k-d-c),
    (d-a, K+2min(a,d)-epsilon+k, J+epsilon-k-d).

In either case feasibility in k is a contiguous integer interval obtained from the four affine inequalities A,f>=0, together with structural support (A+f>=-e for negative e, independent of k). For any feasible sorted interval the point k0 closest to 0 lies in [-a-c,a+c]. To see this in the upper case the lower endpoint max(-J,epsilon-K-2a) is <=0, and upper endpoint min(K,J+epsilon-c) is >=-max(a,c). In the mixed case the lower endpoint max(d-J,epsilon-K-2min(a,d+c)) is <=0 by the stated lower bounds on J,K; the upper endpoint min(K+2min(0,d),J+epsilon-d-c) is >=-max(a+c,ceil(c/2)). The analogous inverted interval, when nonempty, also contains a point in [-a-c,a+c], by the displayed profiles and the same bounds on J,K (its lower endpoint is <=a+c and upper endpoint >=-a). Thus m0=k0(k0-epsilon)<=56, as a+c<=7. Every k with |k|>16 has k(k-epsilon)>H+m0, so no such term contributes to the H-prefix in either pairing.

Set M=100. Replace J,K separately by min(J,M),min(K,M) and, in the all-upper case, d by min(d,L+a). For |k|<=16, every affected profile coordinate equals the clipped large J or K plus an offset of absolute value at most 2*6+16+1. The new coordinate is still >=L (100-29>=70); unchanged coordinates are exact. Likewise clipping d preserves every clipped e. Thus feasibility within the relevant k window and each clipped entry profile are unchanged, including negative-e structural support. Both intervals' nonemptiness and m0 are preserved because their closest points lie within the window. This proves an exhaustive finite rectangle-slice reduction. The representative loops range over exactly the stated lower bounds and these upper cutoffs, both epsilon values, all 14 gap pairs, and the retained d values. They are not a bounded-original-index scan.

## 7. Exact packed certificate

The [C++ checker](../sims/central-whole25-agent17.cpp) constructs saturated entry reversals by Gaussian and cutoff recurrences, retaining all coefficients through H=52. For each representative whole slice it accumulates

    R = sum_sorted X^loss Srev - lambda sum_inverted X^loss Irev,

where Srev,Irev are products of individual reversals. These are signed integers in q-reversal coordinates. It uses exact GMP Kronecker packing with base 2^128, so each convolution is an integer multiplication. Every coefficient of the entire difference has absolute value <2^127 by the 2/(1-X) P^18 multiplicity bound and lambda<=64. The signed entry and intermediate recurrence coefficients fit int64 from P^9. These assertions are checked rationally in the companion script. Truncate the packed integer modulo 2^(128(H+1)); balanced digit recovery with carry yields exactly each signed R_k. The integer recurrence V_k=5 V_(k-1)+2^k R_k, V_-1=0, equals 5^k times the weighted prefix at p=2/5. The script proves that even a coarse coefficient bound gives 4*(H+1)*bound*5^H<2^255, so every signed int256 prefix and final threshold multiplication fits. The executable checks V_k>=0 at every k and 4V_H>5^H, not just an evaluation at Q. Compile using g++ -O3 -std=c++17 central-whole25-agent17.cpp -lgmpxx -lgmp -o check; run ./check a c for each gap pair (or no arguments for all). Optional third/fourth arguments restrict d for disjoint replays. The implementation uses GCC signed 128-bit conversion of a balanced digit; no floating point enters a certificate decision.

| gap pair | whole-slice representative comparisons | minimum final numerator / 5^52 |
| --- | ---: | ---: |
| 1,1 | 1,468,529 | 2429345613563782535493373870849609375 |
| 1,2 | 1,461,115 | 5654875696360250003635883331298828125 |
| 1,3 | 1,473,626 | 5457917856588667289278507232666015625 |
| 1,4 | 1,485,930 | 5255435962548730672895908355712890625 |
| 1,5 | 1,497,947 | 6961016008643336405118135668657150565 |
| 1,6 | 1,509,749 | 6798432511969938817411620696292292117 |
| 2,1 | 1,482,512 | 5486668896992341615259647369384765625 |
| 2,2 | 1,495,053 | 6363432237113940844833850860595703125 |
| 2,3 | 1,487,321 | 8594754156211658860867680939034390625 |
| 3,1 | 1,516,543 | 5927400934524484910070896148681640625 |
| 3,2 | 1,508,738 | 8410737787774414755403995513916015625 |
| 4,1 | 1,550,416 | 6079862951082759536802768707275390625 |
| 5,1 | 1,584,121 | 6134933728972100652754306793212890625 |
| 6,1 | 1,617,654 | 6155374685587012208998203277587890625 |

All 21,139,254 comparisons passed, with minimum integer prefix 1 and common denominator 2220446049250313080847263336181640625=5^52. The minimum weighted final prefix exceeds 1.09, well above the required 1/4.

The finite saturation and infinite rational tail prove every small-gap rectangle; Section 3 handles all others. Section 2 gives the all-order minors. Multiply columns by g_v for L and apply exact double divided q-Pascal Cauchy--Binet and G-cutoff cancellation of Agent 21, as in Section 7 of the original partition-envelope proof. The shifted substitution is on finite polynomial support grids, not on an infinite formal r-series. This completes Theorem A.

## 8. Proof of the original-shift wider upper band

### Local coefficient comparison

For any polynomial R(q) of degree <=D with reversed coefficients R_k and all weighted prefixes sum_(j<=k) R_j p^j>=0, Abel summation gives not only the shifted conclusion, but at q=1+r

    [r^(D-h)]R >= 0  whenever h<=pD.

Indeed the normalized binomial weight w_j=binom(D-j,D-h)/binom(D,D-h) divided by p^j is nonnegative and nonincreasing: the successive ratio before the zero tail is (h-j)/((D-j)p)<=h/(Dp)<=1. Thus the small-gap whole-slice certificate already implies this high band at the *original* shift.

For large gaps g>=7 we need an analogous original-coefficient estimate rather than substituting a negative s. In a retained rectangle fix a sorted image product S of degree d and target exponent d-h with h/d<=p. Its top term has the form q^(d-sum t) prod_t(q^t-1) where the t are distinct positive integers: at most one sorted entry is strict lower, and its leading factors have distinct positive indices as in the q>=3 proof. View q=1+r as counting subsets of d slots, with each designated block of size t required to be nonempty. The omitted-block union bound gives

    [r^(d-h)]S >= binom(d,h) (1-sum_t (h/d)^t)
                 >= binom(d,h) (1-p/(1-p)) = binom(d,h)/3.

An inverted preimage I of degree d-Delta is bounded above at the target coefficient by binom(d-Delta,h-Delta)*U^2 (zero if h<Delta). To prove this bound, replace every q^t-1 by q^t in its positive entry formula at q=1+r; the resulting q-coefficient polynomials are nonnegative, and their normalized reversed values at p are bounded by U^2 by the same Gaussian and loss-index estimates in Section 3. The binomial ratio for each reversal loss is <=p^loss, since (h-Delta)/(d-Delta)<=h/d. Also binom(d-Delta,h-Delta)/binom(d,h)<=p^Delta. The geometric preimage bound then proves

    lambda sum_preimages [r^(d-h)]I <= [r^(d-h)]S,

because 3 U^2/(1-p)<(Q^2/2)^7 and lambda<=2^g. The rational checker verifies this constant separately. This proves the high band for each image, at any fixed target exponent whose deficit from d is <=p d.

Let n be the minimum involved index and suppose an inverted B^b allocation exists. Then b>=a+c>=2. For any feasible entry of positive degree b_i the degree formula gives

    d(i,j,b_i)>=i b_i-b_i(b_i+1)/2 >= (i-1)b_i/2.

The first inequality follows for j>=i by e=j-i<=b_i and e(b_i-e)>=0, and for j<i by direct comparison (j b_i+ij-j^2>=0). The function i b-b(b+1)/2 is nondecreasing on 1<=b<=i, so at b>=1 it is >=i-1, and at b>=2 it is >=2i-3. Consequently every sorted allocation of total b>=2 has degree at least both 2n-3 and (n-1)(a+c)/2. If the target exponent is D(b)-h with h<=p max(2n-3,(n-1)(a+c)/2), any sorted image reaching the target has its own deficit <=h<=p d; inverses of smaller images cannot reach it. This proves the desired local high band at the maximum sorted bound D(b), for large gaps as well as small. If the inverted slice is zero the comparison is trivial. For discarded lower rectangles transpose and multiply by the common positive W-ratio polynomial; the sorted degree bound is exactly the max-convolution of that factor's degree bound with the transposed sorted bound, since both factors have nonnegative original r-coefficients. The top-band product rule below applies. Thus every local rectangle in any selected submatrix obeys the required lambda comparison in the common band H0 of Theorem B.

### Degree-bound calculus and determinant lift

Apply the multigraded degree-bound calculus proved in [mixed true-degree and divided Newton bands](mixed-true-degree-agent17.md), Section 3. For each minor with row and column lists I,J let D(I,J;b) be the maximum degree of the aligned product at B^b. The allocation sorting map of Section 3 of the original partition-envelope proof bounds every permutation-allocation degree by this same bound. More generally, if disjoint row/column subsets partition I,J, the max-convolution of their aligned bounds (in any pairing of subsets) is <=D(I,J;b): concatenate the aligned permutations of the subsets and sort their union. This is the precise bound needed when multiplying any cofactor estimate by entries or by a common tail minor. It also bounds the degree of every term in the induction even when aligned allocation is absent; if D=-infinity every permutation allocation is absent.

Repeat the division-free proof of Section 2 in the top-band comparison calculus. All smaller minors inherit n,a0,c0 and hence the same H0 (or a larger band), so their estimates may be used at H0. In peeling a cofactor, each lower or upper comparison is multiplied by the common product of entries; the bound is the max-convolution of the peeled single entries and smaller cofactor bound and can be enlarged to D(I,J). For the T_j>=T_(j+1) comparison, multiply the local lambda rectangle at its own two-row/two-column aligned bound by common j-1 entries and the common tail minor, nonnegative in the top-band cone by induction. Their combined bound is <=D(I,J) by the subset partition property. The lower-bound constants supply at least 2^(-j), while the rectangle supplies at least 2^j. The T_2 versus T_1 comparison likewise uses the first rectangle and common tail, and the lower bound on the first cofactor, with the same bound enlargement. Thus every comparison and alternating Laplace pairing hold at common D(I,J), proving det >=ell_m T_1 and <=T_1 in that band. Repeated lower bounds, each multiplied by the previously peeled entries and enlarged to D(I,J), give factor (m+1)2^(-m) times aligned product. This proves Theorem B. The argument works for each B^b independently while accounting for all degree allocations, rather than treating an entry's maximum degree over all B as its slice degree.

The stronger growing band is a genuine theorem at q=1+r, but does not assert missing middle degrees. Together with previous unshifted lower/upper bands, finite B-degree theorems and one-sided Newton results, it narrows the residual problem. Whole-slice comparison and weaker curvature criterion are new mechanisms, not more scans of bounded minors. Independent review and external priority remain pending.
