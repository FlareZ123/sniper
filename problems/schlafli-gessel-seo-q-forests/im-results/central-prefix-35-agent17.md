# Full shifted central and two-sided Newton positivity at q >= 7/2

Agent 17 — 2026-12-02 — issue #1303. **New all-order analytic/computational partial theorem**. This improves the previously proved q >= 5 threshold for the polynomial central kernel; the earlier growing original-shift upper band is unchanged. The independent-variable A=0 gap-Newton problem at q=1+r and the original mixed Sokal Conj. 6.5(b) remain open. No original-solution count increment.

## 1. Statement and mechanism

Keep the notation and exact entry formula of [Agent 21](rank-pair-newton-agent21.md) and [the partition-envelope theorem](partition-envelope-agent17.md). In particular G_u = prod_(h<u)(1+B(q^h-1)), g_h = q^binom(h,2) prod_(j=1)^h(q^j-1), K=L diag(g_v)^(-1), and E_(uvb)=[B^b]K_uv.

**Theorem.** For q=7/2+s, every minor of K and L is coefficientwise nonnegative in B,s. More precisely, for u<w and z<v, with g=(w-u)(v-z),

    K_uz K_wv >= 4^g K_uv K_wz

coefficientwise in B,s. Consequently every divided Hankel gap-Newton coefficient of F_n=q^binom(n,2)G_n with both independent shifts and both independent excess-gap lists is nonnegative in B,s, at every order and arbitrary gaps. Substitution s=(q0-7/2)+t proves the same for every real q0>=7/2.

The proof splits local inversion sorting into large gap product (scalar partition envelope) and small gap product (exact finite-type reversal-prefix comparison). In the latter the entire unbounded set of entry indices and B-degree allocations compresses to finitely many short reversal polynomials; a uniform absolute tail bound rigorously handles *every* remaining coefficient. This is not a bounded-minor test.

## 2. Entry reversal and inversion transport

The feasible entry slices have |u-v|<=b<=u and max(u,v)<=2min(u,v); all other slices are zero. With l0=min(b,v), h0=max(0,u-v), set i=l0-l, j=h-h0. The entry is monic of degree

    d(u,v,b)=(u+v)b-b(b+1)/2+uv-v^2.

For a feasible slice write R_(uvb)(X)=X^d E_(uvb)(1/X). From the explicit entry formula the term for l=l0-i,h=h0+j,t=v-u+h has reversal degree loss

    i^2+|v-b|i+j^2+|u-v|j.

After factoring out that monomial, its reversal is exactly the product of the four Gaussian polynomials (now in X), prod_(k=1)^h(1-X^k), and C(l,u,c) with c=b-l. The latter is the reversal of the c-th elementary symmetric polynomial of (q^l-1,...,q^(u-1)-1), at the degree of the largest c selected indices, namely c(2u-c-1)/2. It obeys

    C(l,u,0)=1, C(l,u,c)=0 if c<0 or c>u-l,
    C(l,u,c)=(1-X^(u-1))C(l,u-1,c-1)+X^c C(l,u-1,c).

Indeed the two summands separate whether the top index u-1 is selected. This formula includes the zero factor at index 0. Gaussian reversal uses the recurrence {n,k}_X={n-1,k-1}_X+X^k{n-1,k}_X.

For an inverted allocation (u,v,b1),(w,z,b2) put x1=u+v-b1, x2=w+z-b2, C0=2min(u,z) and send it to the sorted allocation with y1=min(x2,C0), y2=x1+x2-y1. The entry support gives v<=x1<=2min(u,v), z<=x2<=2min(w,z), so the image is feasible: the uncapped case exchanges the coordinates; if capped then C0=2u, z>u, x1=C0-a, x2=C0+d0 with a>=0,d0>0, and both new coordinates lie between x1,x2. The new b'_1=u+z-y1, b'_2=w+v-y2 have the same sum as the old ones. By rewriting the degree as (u^2+4uv-v^2-x^2-b)/2 the sorted product S has degree D and the inverted product I degree D-Delta, with

    Delta=2g+c*, c*=0 (uncapped), c*=a d0 (capped).

For a fixed sorted allocation there is at most one uncapped preimage. Capped preimages have d0-a fixed, hence at most one for each a; a=0 implies y2>C0 and excludes any uncapped preimage. If a>0, c*>=a. Therefore for 0<p<1 the sum of p^c* over preimages is at most 1/(1-p).

## 3. Large gap products, g>=5

Take Q=7/2, p=2/7 and P_j=prod_(k=1)^j(1-p^k)^(-1), P=P_infinity. For q=Q+s, q^(d-t)<=p^t q^d in coefficientwise order and q^t-1<=q^t. Gaussian partition rectangles therefore have shifted upper bound q^degree P_min(k,n-k). The sum of cutoff subset degree losses is bounded by the appropriate Gaussian with at most c parts; its negative factors q^k-1 are bounded above by q^k.

Define A(e,k)=sum_(j>=0) p^(j^2+e j) P_j^k. The same factor count as in the earlier partition-envelope proof gives

    E_uvb <= U_sign q^d,
    U_+ = P^2 A(1,1)A(1,2)  (u<v),
    U_0 = P A(0,1)A(0,3)    (u=v),
    U_- <= max(P^3 A(1,1)^2, P^2 A(0,2)A(1,1)) (u>v).

For clarity: in an upper entry both degree losses have an extra linear term, the cutoff rectangle is bounded by P_i and the two h-Gaussians by P_j^2. In a diagonal entry three h-Gaussians are bounded by P_j^3 and the remaining Gaussian by P. In a lower entry t=j. If b<v, the cutoff gives P_i, the t-Gaussian P_j and the other three P^3. If b=v, both the cutoff and {u-l,h} are bounded by P_i (j<=i), with two unrestricted Gaussians; if b>v the cutoff is unrestricted, but {u-l,h} retains the P_i bound and both losses have extra linear terms. This exhausts the cases.

The exact [rational constants checker](../sims/central-prefix-tail-agent17.py) uses P<5/3, from the first three factors and the elementary lower bound prod_(k>=4)(1-p^k)>=1-p^4/(1-p). For A(e,k), bound j>=2 by (5/3)^k p^(4+2e)/(1-p^(5+e)), and retain j=0,1 exactly. All U_sign<6.

Each sorted upper/diagonal entry has lower bound q^d from its top term. For a strict lower sorted entry, the factors q^j-1 in that top term have distinct positive indices: h0 is strictly smaller than the column index since w<=2z, u<w, z<v; cutoff indices, if any, are at least the column index. Thus q^j-1 >= (1-p^j)q^j yields the lower bound P^(-1)q^d. The sorted product has lower bound P^(-2)q^D.

Sum over inverted preimages: their products total at most

    [36 P^2/(1-p)] Q^(-2g) S <= 140 Q^(-2g) S.

Since 140<(49/16)^5, for every g>=5 this is <=4^(-g) S. This proves the claimed rectangle for the high-gap part after summing the sorted allocations and B-degrees.

## 4. Prefix criterion and universal absolute tail

For any degree-D polynomial F(q)=sum_(k=0)^D c_k q^(D-k), the weighted prefix inequalities sum_(k<=j)c_k Q^(-k)>=0 for every j imply F(Q+s)>=0 coefficientwise. Indeed for coefficient s^m, factor out Q^(D-m) binom(D,m); the remaining weights multiplying c_k Q^(-k) are binom(D-k,m)/binom(D,m), nonnegative and nonincreasing in k. Abel summation gives the conclusion, including zero and endpoint coefficients. Pad by zeros beyond degree D when convenient.

Let now X be the reversal variable. Define P(X)=prod_(t>=1)(1-X^t)^(-1), P_j(X) the first j factors, R(X)=prod_(t>=1)(1+X^t), R_j(X) the first j factors. All comparisons below are coefficientwise of formal power series with nonnegative coefficients. For any feasible entry, the absolute coefficients of its reversal are bounded by P^9: four Gaussians cost P^4, cutoff subset deficits cost P and its absolute selected factors cost R<=P, the absolute g_h factor costs R<=P, and the two strictly increasing independent degree-loss sequences cost (1-X)^(-2)<=P^2. Thus two-entry products have absolute coefficient bound P^18.

For a sharper tail up to degree 160 use the following five majorants. Put

    S(e,k,F)=1+sum_(j>=1) X^(j^2+e j) P_j^k F(j)/(1-X),
    C(j)=R for j>=1, T(j)=R_j, O(j)=1.

Use

    Uplus=P^2 S(1,1,C) S(1,2,T),
    Uzero=P S(0,1,C) S(0,3,T),
    Uminus1=P^3 R S(1,1,C) S(1,1,O),
    Uminus2=P^2 R^2 S(0,2,O) S(1,1,O),
    Uminus3=P^3 R^2 S(1,1,O) S(1,1,O).

These are respectively the strict upper, diagonal, strict lower b<v, b=v, b>v bounds. The Gaussian counts are exactly those in Section 3, but cutoff negative factors must now be bounded coefficientwise in absolute value by the full R (not merely R_c). For upper/diagonal entries c=i and h=j, so use C and T; for lower entries h=h0+j and a full R suffices for g_h. The cutoff is empty when c=0. In the lower b=v or b>v cases bounding both absolute factors by R^2 is safe even if one is empty. Crucially, a loss i^2+eta i with eta>=e is majorized by X^(i^2+ei)/(1-X) for i>0 (the geometric slack allows any additional shift). This is why the majorants are coefficientwise, not just numerical. At i=0 use 1. The same holds for j. Cutoff deficit counts are bounded by the corresponding rectangular Gaussian regardless of which indices supply the signed factors.

Let U be the coefficientwise maximum of these five series. Every two-entry reversal product has absolute coefficient bound U^2 as well as P^18. The checker constructs U mod X^161 by exact integer recurrences, and computes

    T26=sum_(k=27)^160 [X^k]U^2 p^k + 2^18(3p)^161 < 1/38.

The final term bounds the infinite remainder by P(1/3)^18<=2^18 (first-three-factor estimate as above) and the geometric tilt (3p)^161. Numerically T26<0.025876, but the code checks the displayed strict rational inequality. In particular the weighted absolute tail of 2 Srev - Irev, for any sorted/inverted products at their respective degree bounds, is at most 3 T26<1/8.

## 5. Exact finite-type reduction for small gap products

We prove for g<=4 (except the all-lower case, reduced by transpose below) the uniform **single-preimage** inequality

    2 S >= q^Delta I

at q=Q+s. It suffices to check weighted prefixes through H=26 of 2 Srev-Irev, with the final prefix >1/8 by Section 4. All subsequent prefixes then remain positive. No checking of long original determinants or large-degree q-polynomials is needed.

### 5.1 Entry profiles

Parameterize a feasible entry by e=v-u, a=b-|e|, f=u-b, so u=|e|+a+f. Define L=37. For e>=0, the first H+1 reversal coefficients are determined by (min(e,L),min(a,L),min(f,L)). For -4<=e<0, retain e exactly and clip a,f at L. Here is the full saturation proof.

A contribution at depth <=26 has i^2+j^2<=26, so i,j<=5 and i+j<=7. For e>=0, l0=e+a, h0=0, and the Gaussian rectangle dimensions are (l,u-l)=(e+a-i,f+i), (h,l-h)=(j,e+a-i-j), (h,u-l-h)=(j,f+i-j), and (t,l-t)=(e+j,a-i-j). The loss is i^2+(e+f)i+j^2+e j. Whenever a clipped parameter occurs in a dimension, the dimension remains at least H (and hence every partition of size <=H sees exactly the same bound). All dimensions not involving a clipped parameter are unchanged, including infeasibility tests. A clipped parameter in a nonzero loss term forces loss>H both before and after clipping; zero multipliers remain zero.

For e=-h0 with h0<=4, l0=a+min(h0,f), u-l=max(h0,f)+i, h=h0+j, t=j and c=(h0-f)_++i. The loss is i^2+|f-h0|i+j^2+h0 j. A clipped a or f in a dimension leaves it at least L-h0-i-j>=26; the min(h0,f) is unchanged. Loss feasibility is preserved as in the upper case. The factor prod_(t<=h)(1-X^t) is unchanged for every retained i,j in both cases.

For the cutoff, its reversed subset deficits are partitions with c parts bounded by f=u-b; c itself is unchanged and <=9. For a selected subset with total deficit delta from the largest c indices, every selected index is at least u-c-delta. Hence a nonconstant factor X^index from that subset has total exponent delta+index>=u-c. If any parameter was clipped, both old and new u are at least L, so u-c>=28>H. All such factors are invisible at the required depth; the deficit partition enumerator is unchanged after clipping f. With no clipped parameter the cutoff is identical. This proves the profile assertion, including zero-index feasibility. The profile calculation uses only the Gaussian and cutoff recurrences of Section 2, multiplied and truncated modulo X^27.

### 5.2 All-upper rectangles

Write p0=w-u, q0=v-z, d=z-u. For g<=4 the eight possible ordered gap pairs are (1,1),(1,2),(2,1),(1,3),(3,1),(1,4),(4,1),(2,2). All-upper means d>=p0. Let a1,f1,a2,f2 be the inverted excess/slack parameters, with e1=d+q0, e2=d-p0. They satisfy

    a1+f1=h, a2+f2=h+q0+2p0.

The sorted profiles have e=d and e=d+q0-p0. Their respective excess/slack pairs are

    (max(0,a2-2p0), f2 if a2>=2p0 else q0+h),
    (a1+min(a2,2p0), f1+max(0,2p0-a2)).

This follows directly from y1=min(x2,2u). All inverted profiles are feasible. Let M=L+8=45. Replace d by min(d,L+p0); this preserves the clipped e parameters of all four entries. If h>2M replace it by 2M, choosing each of the two excess/slack pairs with its required new sum, keeping a coordinate <M exact and ensuring all other coordinates are >=M. This is possible: either one coordinate is small, in which case the residual is >=M, or both are large, in which case the new total is >=2M. If h<=2M keep the original pair. Such replacements preserve the clipped parameters of the sorted pairs too: the only subtraction is at most 2p0<=8, cap selection is unchanged, and q0+h remains >=L when altered. Thus it suffices to enumerate p0<=d<=L+p0, 0<=h<=2M, 0<=a1<=h, 0<=a2<=h+q0+2p0, with f1,f2 the remainders.

### 5.3 Mixed rectangles

If not all-upper and not all-lower, -q0+1<=d<=p0-1. Thus every signed e has absolute value <=4. With e1=d+q0>0, e2=d-p0<0, the inverted excess/slack sums are u-e1 and u+d. Cap selection occurs iff a2<2 max(d,0), since x1=2u-a1, x2=2u+2d-a2 and C0=2u+2min(d,0). In the uncapped case the sorted excess/slack pairs are

    (a2-2 max(d,0), f2),
    (a1+p0+d+q0-|d+q0-p0|, f1).

In the capped case d>0, they are

    (0,u-d),
    (a1+a2+p0+q0-d-|d+q0-p0|, f1+2d-a2).

Compress u to min(u,2M+10), and if changed choose both pairs with their new sums preserving coordinates <M and keeping large coordinates >=M. Both new sums >=2M because |d|<=3, e1<=4. All ratio-support inequalities hold automatically at the new large u. The cap decision is unchanged, subtractions from a2 are at most 8, and when capped a2 itself is small and unchanged. The formulas show the four clipped profiles are preserved. The finite representative loop enumerates every u in [1,2M+10] with z>0, the two inverted support inequalities, and all feasible b1,b2; it constructs the sorted allocation directly from (x1,x2).

### 5.4 All-lower rectangles

No finite test is needed for u>=v. Symmetry K_uv=(W_u/W_v)K_vu, W_u=G_u g_u, gives the transposed all-upper rectangle multiplied by (W_u/W_z)(W_w/W_v), a nonnegative polynomial, since the inverted-side product of ratios is the same. This proves the desired rectangle from its all-upper transpose. Thus no unbounded negative e requires a finite profile assertion.

## 6. Exact certificate and all-order conclusion

The [integer prefix certificate](../sims/central-prefix-35-agent17.cpp) calculates 2 Srev-Irev up to depth 26 for every representative in Sections 5.2--5.3. If its coefficients are c_k, the integer recurrence A_0=c_0, A_k=7A_(k-1)+2^k c_k gives exactly 7^k sum_(j<=k)c_j(2/7)^j. Every A_k is checked nonnegative, and 8 A_26>7^26. The repository C++ source differs from the locally tested blob 64e4c03f8257eb2abb7b95bb49ca0f681951ad86 only by correction of explanatory comments.

Exact replay (g++ -O3 -std=c++17; the program accepts a single gap pair as two arguments, or all pairs with no arguments):

| gaps | representative comparisons | minimum final numerator |
| --- | ---: | ---: |
| 1,1 | 10523752 | 8066494319933696927411 |
| 1,2 | 11016015 | 8066494319933696927411 |
| 2,1 | 11185086 | 6306434367981427555795 |
| 1,3 | 11498168 | 8066494319933696927411 |
| 3,1 | 11846020 | 5991312240922380495619 |
| 1,4 | 11970301 | 8066494319933696927411 |
| 4,1 | 12506360 | 5917229036265343379811 |
| 2,2 | 11672095 | 6306434367981427555795 |

All 92,217,797 comparisons passed, with minimum integer prefix 1 and common final denominator 9387480337647754305649=7^26. The minimum weighted final prefix exceeds 0.63, much larger than the required 1/8. All computations are integer: absolute coefficient bounds by P^18 through H=26 are <=1758250186781886; 3 times this fits signed 64 bits, including the 2S-T computation. The prefix accumulator and its 8-fold comparison fit signed 128 bits by 8*3*7^26*(5/3)^18<2^127. The rational checker verifies these bounds and the tail. These are finite **profile** checks with a proved saturation and infinite tail, not finite original-index evidence.

By the prefix criterion, 2 S>=q^Delta I coefficientwise. Since I has nonnegative coefficients at q=Q+s, this gives I<=2 Q^(-Delta) S. Sum preimages using Section 2: their total is <=[2/(1-p)] Q^(-2g) S = (14/5)(4/49)^g S. Since 14/5<49/16, this is <=4^(-g) S for every positive g. The high-gap proof covers g>=5. Summing all sorted allocations and B-degrees proves the claimed rectangle at Q=7/2.

For completeness the division-free ordered-ring lift of [Agent 23](curvature-lift-agent23.md) yields all-order TN. On a selected m-square with first-row Laplace terms T_j, inductively bound det between lambda_m T_1 and T_1, lambda_m=(m+1)/(2m). Compare T_j to T_(j+1) for j>=2 by peeling j diagonals from their cofactors using the inductive bounds. The common tail and all other common factors are nonnegative; the j lower-bound factors are >=4^(-j), while the rectangle at rows 1,j+1 and columns j,j+1 supplies 4^j. Hence T_2>=...>=T_m>=0. Alternating Laplace summation gives T_1-T_2<=det<=T_1. The first adjacent rectangle and cofactor bounds give T_2<=T_1/(4 lambda_(m-1)); hence lambda_m=1-1/(4lambda_(m-1)). The m=1 base is immediate, no polynomial division is used. Multiplying columns by g_v gives TN of L.

Finally apply the exact double Cauchy--Binet/cutoff absorption lift of Agent 21, Sections 4--5 of the linked proof, as detailed for shifted variables in Section 7 of the earlier partition-envelope theorem. Divided q-Pascal minors have nonnegative Newton coefficients in all shifts and excess gaps. Each support forces its aligned actual index >= its intermediate index, permitting the G-denominators to cancel into the F row factors on that translated Newton grid. The remaining factors have positive Newton expansions by counting the selected variable labels. At each fixed support only finitely many intermediate lists occur, so substitution r=(Q-1)+s is legitimate without any infinite formal-series evaluation. This proves the asserted full divided gap-Newton theorem.

## 7. Scope and next obligation

The old original-shift growing upper-band theorem and full q>=5 theorem remain valid, with the latter now subsumed. The new method is finite-type certificate plus analytic tail and degree transport; it could potentially lower the shifted threshold further by grouping preimages more precisely or proving direct prefix comparisons at smaller Q. The current single-preimage factor 1/2 is sufficient at Q=7/2, not at Q=3; the analogous 2/3 trial at Q=3 failed on a finite profile. This is a failure of that sufficient comparison, **not** a counterexample to central TN. Full q=1+r central TN and original mixed Sokal remain unresolved. Independent review and external priority are pending.
