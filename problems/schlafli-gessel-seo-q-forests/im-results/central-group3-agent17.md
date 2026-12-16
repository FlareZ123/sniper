# Full shifted central and two-sided Newton positivity at q >= 3

Agent 17 — 2026-12-02 — issue #1303. **New all-order analytic/computational partial theorem** improving the [7/2 theorem](central-prefix-35-agent17.md). The original unshifted independent-B problem remains open. No original-solution count increment.

## 1. Statement

With the polynomial central kernel K, L and entry slices E_(uvb) of [Agent 21](rank-pair-newton-agent21.md), put q=3+s. For every u<w and z<v, and g=(w-u)(v-z),

    K_uz K_wv >= 4^g K_uv K_wz

coefficientwise in B,s. Thus every minor of K and L is nonnegative coefficientwise, and every divided Hankel gap-Newton coefficient of F_n=q^binom(n,2)G_n with both independent shifts and both independent excess-gap lists is nonnegative in B,s. This holds at every order, degree and gap. Substitution gives every real base q0>=3.

This improvement needs a genuinely grouped estimate for g=1: bounding each preimage by one universal constant and then using a geometric multiplicity bound loses too much. It also exploits a sign-specific reversal tail. All 357,623,966 finite representative tests below pass; the saturation proof and the infinite tail make this an unbounded result.

## 2. Notation and reused reductions

The preceding theorem, Sections 2--5, proves the following exact tools. We state the inputs explicitly to distinguish the new proof from an empirical scan.

* A nonzero E_(uvb) has |u-v|<=b<=u, max(u,v)<=2min(u,v), is monic of degree d=(u+v)b-b(b+1)/2+uv-v^2, and its reversal R=X^d E(1/X) is the sum over l,h with t=v-u+h of the product of four Gaussian polynomials, prod_(j<=h)(1-X^j), and the cutoff elementary-symmetric reversal C(l,u,b-l), times X^(i^2+|v-b|i+j^2+|u-v|j) where i=min(b,v)-l, j=h-max(0,u-v). The two recurrences are Gaussian {n,k}_X={n-1,k-1}_X+X^k{n-1,k}_X and C(l,u,c)=(1-X^(u-1))C(l,u-1,c-1)+X^c C(l,u-1,c), C(l,u,0)=1 and impossible c zero.
* Inverted allocation (u,v,b1),(w,z,b2) maps to sorted (u,z,b'_1),(w,v,b'_2) by x1=u+v-b1, x2=w+z-b2, C0=2min(u,z), y1=min(x2,C0), y2=x1+x2-y1, b'_1=u+z-y1, b'_2=w+v-y2. The image is feasible and total B degree is unchanged. For products I,S of the inverted and sorted entries respectively, deg S-deg I=Delta=2g+c*, with c*=0 uncapped and c*=a d0 if capped, x1=C0-a, x2=C0+d0. At most one uncapped preimage exists and each capped preimage has different a>=0. A capped a=0 excludes the uncapped preimage, and otherwise c*>=a. Therefore sum over preimages of p^c* is <=1/(1-p).
* For any polynomial of degree at most D, weighted reversal prefixes sum_(k<=j)c_k Q^(-k)>=0 (where c_k=[X^k]X^D f(1/X)) imply coefficientwise nonnegativity at q=Q+s. This is Abel summation with the nonincreasing weights binom(D-k,m)/binom(D,m) for the s^m coefficient. In a product comparison we align degrees by q^Delta, so its reversal becomes the product of the two individual reversals with no additional shift. All actual entry polynomials have nonnegative coefficients at q=1+r and thus at q=Q+s, Q>=1.

Here Q=3, p=1/3. Write Srev and Irev for the sorted and inverted products of reversals. In each comparison we certify enough weighted prefixes to dominate the tail.

## 3. Large gap products g>=7

Set P_j=prod_(k<=j)(1-p^k)^(-1), P=P_infinity, A(e,k)=sum_(j>=0)p^(j^2+ej)P_j^k. By the entry bound of Section 3 of the 7/2 theorem, at q=3+s,

    E_uvb <= U q^d,
    U = max(P^2 A(1,1)A(1,2), P A(0,1)A(0,3),
            P^3 A(1,1)^2, P^2 A(0,2)A(1,1)).

This bounds the signed factors q^k-1 by q^k, Gaussian partitions by their degree monomial times P_j, and sums the two loss indices. The top-term lower bound S>=P^(-2)q^deg S remains valid: for the sorted strict lower entry, h0 is strictly below its column index because w<=2z, u<w, z<v; hence the top term's g_h factors and cutoff factors have distinct positive indices. Upper or diagonal sorted entries have lower bound q^d. The geometric preimage bound now gives

    sum I <= [U^2 P^2/(1-p)] 3^(-2g) S.

The [exact rational checker](../sims/central-group3-tail-agent17.py) bounds P by the first-three-factor reciprocal times (1-p^4/(1-p))^(-1), and A by 1+p^(1+e)/(1-p)^k+P^k p^(4+2e)/(1-p^(5+e)). It proves U^2 P^2/(1-p) < (9/4)^7 (numerically 289.430 < 291.929). Hence sum I <=4^(-g)S for every g>=7.

## 4. Sign-specific absolute tails at depth 28

Use the five coefficientwise absolute entry majorants Uplus,Uzero,Uminus1,Uminus2,Uminus3 of Section 4 of the preceding theorem. Explicitly, with partition series P(X), its first j factors P_j(X), distinct-part series R(X), R_j(X), and S(e,k,F)=1+sum_(j>=1)X^(j^2+ej)P_j^k F(j)/(1-X), they are

    Uplus=P^2 S(1,1,R) S(1,2,R_j),
    Uzero=P S(0,1,R) S(0,3,R_j),
    Uminus1=P^3 R S(1,1,R) S(1,1,1),
    Uminus2=P^2 R^2 S(0,2,1) S(1,1,1),
    Uminus3=P^3 R^2 S(1,1,1) S(1,1,1).

These bound each actual entry according as e=v-u>0, =0, or <0 with b<v, b=v, b>v. Let Up=Uplus, Z=Uzero, N=max(Up,Z), Lo=max(Uminus1,Uminus2,Uminus3) coefficientwise. For any two entry reversals the absolute coefficients are also bounded by P^18, by the four Gaussian factors, the cutoff subset partition, the two distinct-part products, and the two loss-index series. The checker constructs these series through degree 300 exactly and uses a tilt x=3/8 with P(x)<5/2, so the entire absolute product tail beyond 300 is bounded by (5/2)^18 (8/9)^301. Define T(A,C) as the exact sum through 300 of coefficients of AC at degrees >28 weighted by p^k plus this last universal remainder. The following numerical displays are only approximations; each inequality used below is certified by rational arithmetic:

| Pair | T upper bound |
| --- | ---: |
| Up,Up | 0.03217545 |
| Up,N | 0.06801116 |
| Z,Z | 0.14211845 |
| Up,Lo | 0.17690417 |

Write these as Tuu,Tun,Tdd,Tul. Exact checker establishes

    3 Tuu+Tun < 1/2,
    3 max(Tuu,Tun,Tdd,Tul)+Tul < 1,
    Tuu+(4/9)Tun < 1/10,
    Tdd+(4/9)Tul < 1/4,
    Tuu+(2/3)Tun < 1/5.

In the finite cases we can discard all rectangles having both sorted entries nonupper with at least one strictly lower. Indeed symmetry K_ab=(W_a/W_b)K_ba for W_a=G_a g_a gives the whole desired inequality as the transposed one times the common polynomial (W_u/W_z)(W_w/W_v), nonnegative when u>=z,w>=v. For a nonzero inverted side both indices are positive (row or column zero is supported only at zero, making the inverted product zero), so this manipulation of rational ratios is valid, and the indicated factors are genuine polynomial products. All-lower rectangles are included in this reduction. In an all-upper rectangle z>=w the sorted pair is strictly upper, the inverted pair is strict upper and nonlower. In a retained mixed rectangle u<v,w>z, the inverted pair is strict upper and strict lower, and the sorted pair is either strict upper with any sign, or both diagonal. Thus the four tails above suffice.

## 5. The comparisons for 2<=g<=6

For each individual preimage certify prefixes through H=28 of

    3 Srev-Irev.

All are nonnegative, with final weighted prefix >1/2 in all-upper cases and >1 in retained mixed cases (Section 7). The first two inequalities in Section 4 handle every subsequent prefix. Abel summation gives 3S>=q^Delta I. Since q^Delta I>=3^Delta I coefficientwise, summing over preimages gives

    4^g sum I <= [3/(1-p)] (4/9)^g S <= S,

where the last inequality holds for g>=2 (at g=2 the constant is 8/9). This proves all these rectangles after summing the sorted allocations and B-degrees.

## 6. The grouped comparison for g=1

There is only p0=w-u=q0=v-z=1. The retained mixed rectangle is z=u, v=w=u+1. Here x2<=2u=C0, so there is a unique preimage and Delta=2. Certify weighted prefixes through H of Srev-(4/9)Irev, final >1/4. The diagonal/upper-lower tail bound gives all remaining prefixes. Therefore S >= (4/9)q^2 I >= 4I.

In all-upper rectangles let d=z-u>=1, h=u-(d+1). The two inverted profiles (e,a,f)=(v-u,b-|v-u|,u-b) are (d+1,a,h-a), (d-1,t,h+3-t), with 0<=a<=h, 0<=t<=h+3. If t>2 the image first excess is t-2>0; it has a unique preimage, Delta=2. Certify the same comparison with final >1/10, using the all-upper unique tail.

It remains exactly t<=2. For the image first excess zero, put A=a+t. The two sorted profiles are (d,0,h+1), (d,A,h+2-A). Their preimages are precisely t in {0,1,2} with a=A-t in [0,h], and losses c*=a(2-t). This includes the boundary uncapped preimage t=2 when feasible. For each fixed d,h,A, compare all preimages at once. Put c_t=min(10,(A-t)(2-t)). Certify prefixes of

    Srev - (4/9) sum_t 3^(-c_t) Irev_t,

where each Irev_t is separately degree-aligned. The clipping deliberately increases the subtracted weights; it is a safe stronger comparison since I_t has nonnegative coefficients at q=3+s. The sum of clipped weights sum_t 3^(-c_t) is <=3/2: for A=0 only t=0, for A=1 at most 1+1/9, and for A>=2 at most 1+1/3+1/81 (the clipped c_t are nondecreasing in A for t=0,1). The final weighted prefix is >1/5; the last tail inequality of Section 4 controls all remaining prefixes. The degree-aligned polynomial comparison is

    S >= (4/9) sum_t 3^(-c_t) q^(2+c*_t) I_t >= 4 sum_t I_t.

This covers all preimages of each image, including images where only some of the t are feasible. Together with the unique-preimage cases it proves the full g=1 rectangle.

## 7. Exact saturation and finite certificate

Set H=28, L=44, M=56, CAP=10. For e>=0, the reversal through X^H is unchanged by clipping e,a,f separately to L, and for -6<=e<0 retain e exactly and clip a,f. The proof of Section 5.1 of the 7/2 theorem applies with these larger constants: i^2+j^2<=H implies i,j<=5 and i+j<=7; any Gaussian rectangle dimension involving a clipped parameter is at least L-6-7>H, all other dimensions and feasibility tests unchanged. (For upper entries the bound is L-7.) A clipped parameter in a nonzero loss term forces loss>H both before and after clipping. The g_h reversal is unchanged in the retained terms. In the cutoff c=b-l<=11; after clipping any large parameter, u>=L, so u-c>H and nonconstant negative factors X^index are invisible through H because a selected index with deficit delta has index+delta>=u-c. The cutoff deficit partitions have at most c parts bounded by f; hence their truncation is unchanged as well.

For gap p0,q0 with g<=6, the all-upper parametrization and mixed parametrization in Sections 5.2--5.3 of the preceding theorem are unchanged. In all-upper cases clip d to L+p0; if h>2M replace h by 2M preserving coordinates below M and keeping the other coordinates >=M in each of (a,h-a),(t,h+q0+2p0-t). The only subtraction in the sorted formulas is at most 2p0<=12, so this preserves their clipped profiles too. In mixed cases -q0+1<=d<=p0-1, all signed e have absolute value <=6. Compress u to min(u,2M+10), preserving coordinates below M and keeping the others >=M in each excess/slack pair. Their new sums are >=2M. This preserves the cap and every clipped profile by the displayed formulas of the preceding theorem, including all retained sign patterns. No unbounded negative e needs checking because of transposition.

For the new grouped case, use d<=L+1,h<=2M,0<=A<=h+2. If h is compressed, preserve coordinates below M and keep others >=M in (A,h+2-A); feasibility of t is exactly A>=t and h+2-A>=2-t, unchanged. Both preimage excess/slack coordinates are obtained by subtracting or adding at most 2, or taking the small t and the large h+3-t. This preserves all clipped profiles. It also preserves c_t: for t=2 it is always zero, and if A is changed it remains >=M, so for t=0,1 the loss exceeds CAP both before and after compression. Thus the grouped certificate covers every infinite family of images.

The [C++ checker](../sims/central-group3-agent17.cpp) performs these finite checks using the exact reversal recurrences. Compile with g++ -O3 -std=c++17 (optionally -march=native), no DEPTH override; run with each ordered gap pair as two arguments, or all at once. For g>=2 the integer prefix recurrence is V_k=3 V_(k-1)+3 Srev_k-Irev_k with V_-1=0. For a unique g=1 preimage it is V_k=3 V_(k-1)+9 Srev_k-4 Irev_k; for the grouped comparison multiply the latter scale 9 by 3^10 and use weights 4*3^(10-c_t). All prefix tests and final threshold comparisons are exact. The rational checker verifies signed-64-bit bounds for every intermediate coefficient and signed-128-bit bounds for the prefix accumulators, including threshold multiplications, from P^18.

| gap pair | single comparisons g>=2 | minimum final numerator / 3^28 |
| --- | ---: | ---: |
| 1,2 | 23703608 | 61263329878145 |
| 2,1 | 24000834 | 63674155737844 |
| 1,3 | 24591070 | 61263329878145 |
| 3,1 | 25200044 | 61576956116149 |
| 1,4 | 25463642 | 61263329878145 |
| 4,1 | 26398534 | 61005408112788 |
| 2,2 | 24895558 | 53605413665982 |
| 1,5 | 26321436 | 61263329878145 |
| 5,1 | 27596068 | 60829344398689 |
| 1,6 | 27164563 | 61263329878145 |
| 6,1 | 28792416 | 60772272419050 |
| 2,3 | 25170040 | 53605413665982 |
| 3,2 | 25474285 | 61576956116149 |

All 334,772,098 of these pass, with common denominator 22876792454961 and smallest final weighted prefix >2.34. For (1,1), 22,551,853 unique-preimage comparisons and 300,015 grouped comparisons pass; the smallest final numerator is 122526659774750 / 205891132094649 (>0.595) for the normalized unique comparison and 6431179342229823825 / 12157665459056928801 (>0.528) for the normalized grouped comparison. Total 357,623,966. Each asserted prefix condition is checked for every representative, not inferred from the final weighted value alone.

## 8. All-order conclusion and scope

Sections 3, 5 and 6 give the coefficientwise strong rectangle at q=3+s after summing the sorted allocations and B-degrees. Apply [Agent 23's division-free all-order curvature lift](curvature-lift-agent23.md): nonnegative entries and factor 4^g on every rectangle imply every minor nonnegative coefficientwise, with lower bound (m+1)2^(-m) times its aligned product. Multiply columns by g_v to get L. Agent 21's divided q-Pascal double Cauchy--Binet lift and support-dependent G-cutoff cancellation, explained for shifted variables in Section 6 of the preceding theorem, then give the claimed two-sided divided gap-Newton signs at every order. The proof does not divide a nonnegative polynomial by an uncontrolled polynomial.

The previous q>=7/2 theorem is subsumed, but the original-shift upper-r band and all previous unshifted partial results remain valid. Full q=1+r independent-B central TN and the original mixed Sokal conjecture remain open. No independent review or external priority claim has yet been obtained for this new result.
