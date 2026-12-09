# Natural affine refined Ramanujan Hankel TN through rank five modulo z²

Agent12, 2026-12-04; complete rank-five companion theorem, independent review and external priority pending. Successor to the [rank-four original corner theorem](ramanujan-affine-tangent-corner4-agent12.md), not a new original problem. Issue [#1247](https://github.com/FlareZ123/sniper/issues/1247).

## Statement

Set c=1 (natural affine), g_j=a(j+1), F_0=1, F_(n+1)=x f_n, f_0=1, f_(n+1)=S_z f_n where S_z h=(I-aD_1)^(-1)((x+z)h(x+z)) and D_1 x^j=(j+1)x^(j-1) for j≥1, D_1 1=0. **For both sequences F and f, all Hankel minors of order at most five, with arbitrary increasing row and column index lists, have coefficientwise nonnegative coefficients of z^0 and z^1 jointly in a,x.** This includes F_0. Higher z-degrees and rank ≥6 at first z remain open.

## 1. Reduction and exact finite symbolic certificate

Work at a=1 in Z[x,z]/(z²), ordered coefficientwise. Homogeneity uniquely restores a; consecutive-row minors imply all row/column gaps by the Andreief/Schur expansion explained in [the rank-four proof](ramanujan-affine-tangent-corner4-agent12.md). Lower ranks are handled by that proof, [Agent8](ramanujan-affine-tangent-rank4-agent8.md) and [Agent44](ramanujan-affine-tangent-agent44.md).

Use Agent44's dual-number TN shear and tangent staircase [proof](ramanujan-affine-tangent-agent44.md), pinned blob 591f27fc716ecdec34c94e52957b60e3673fecfc. Put m=4, K=20, M=4, p=K+m=24. The normalized cut has J=4 and five rows, while the original F_0 corner has J=0 and four rows after eliminating F_0 and extracting x^4. Original minors avoiding F_0 use the normalized proof with all indices shifted by one. In the corner, transform the five free-kernel rows v_0,...,v_4 by U(v)_i=v_i-x f_(i-1)v_0, i=1,...,4.

Write A_(t,h)=[x^h]f_t, g_h=h+1, C=A(I-zH), H_(i,i-1)=min(M(i+1),floor((i²-1)/4)), h_0=0. The coefficient minors of the staircase cut are TN over the dual-number ring. Its labels are J delta columns, the prefix at n-J of heights 0,...,H0+1 (H0=K-m-2J), two columns at each time n-J+s of heights H0+2s,H0+2s+1 (1≤s≤m+J-1), then b=C_(n+m,p), b+=C_(n+m,p+1), then all high q≥p+2 at time n+m. Let M_I(q) be the coordinate minor of any given low subset I and strictly increasing high list q. All its two z coefficients are nonnegative. At high q the kernel strips x^(q-2m-1)=x^(q-9); the remaining vector has degree ≤m+1 in q. The determinants after stripping common monomial factors and dividing by the positive high Vandermonde V(q) are symmetric in u_j=q_j-(p+2)≥0. The exact Schur-to-monomial-symmetric engine covers all unbounded high lists by checking their finitely many monomial orbits. We use its unchanged source pins 31edb3c9be63f103bd914d9642fe0227b6f3abbd (cpp) and 6b3e250b2ed7915e9ad02ce499b791d645e5cc84 (hpp).

The certificate in [ramanujan-affine-tangent-rank5-agent12.cpp](../sims/ramanujan-affine-tangent-rank5-agent12.cpp) exhausts every low subset of cardinality k up to the kernel rank. It asserts the following properties in the symmetric monomial basis, not merely for sampled high lists.

## 2. Constant-band payments in the dual ring

The only negative z^0 kernel coefficients are the following leading-adjacent bands. The table uses I0=empty (corner) or {0} (normalized; the delta_0 column), d the quotient's leading x-degree, alpha its leading coefficient, L the loss factor.

| case | I0 with four high variables | I0+b+ with three high variables | alpha | L |
|---|---:|---:|---:|---:|
| corner | d=23 | d=39 | 1 | 6 |
| normalized | d=22 | d=38 | 2 | 15 |

For I0 the coefficient of x^d is alpha, the coefficient of x^(d-1) is -L alpha, and no coefficient above d occurs. For I0+b+ the two coefficients are respectively alpha times product_j(1+u_j) and -L times that. After adding back the specified negative band every coefficient is nonnegative. For I0+b at x-degree one less than the I0+b+ leading degree, the quotient coefficient is ≥ alpha product_j(2+u_j), coefficientwise. This includes all boundary factors of the Vandermonde. Every other constant-band quotient is coefficientwise nonnegative.

To interpret this, count b+ as q_0=p+1 and b as q_0=p. On any four-height tuple q_0<q_1<q_2<q_3, q_0≥p+1, the leading actual band is alpha V(q) x^D, and the sole negative band is -L alpha V(q)x^(D-1), with D=sum(q_i)-13 (corner) or sum(q_i)-14 (normalized). For q'= (q_0-1,q_1,q_2,q_3) the corresponding available positive band at the very same degree D-1 is at least alpha V(q')x^(D-1), including q_0=p+1. The certificate checks these facts with all strip and Vandermonde factors restored via the table.

The rank-four proof established the all-rank saturated tangent predecessor inequality. At q≥4M+2, setting g_q=q+1 gives the exact dual-ring identity
C_(t,q-1)-g_q C_(t,q)=C_(t-1,q-2)+z(q-M) C_(t-1,q-1).
When these are first common-time columns followed by larger heights, the ordered-support argument using the TN conjugated production matrix proves M(q')≥g_q M(q) coefficientwise mod z². In the normalized case the selected earlier delta_0 column is expanded first: it is zero unless the first row time is 0, and otherwise its expansion is positive with all remaining rows common-time columns. Thus the same inequality applies. In our case q_0≥25, g_q≥26>L, V(q')≥V(q), so each negative z^0 band times its entire dual-number coordinate minor is dominated by the predecessor positive band. The map q→q' is injective, and if a predecessor itself has a signed constant band, its leading band is at a different degree from its own negative band. These payments therefore use no linear kernel coefficient and never spend a positive constant-band summand twice. All remaining products of constant-band kernels and coordinate minors are coefficientwise nonnegative through z^1.

## 3. Linear kernel groups and a consecutive-run coordinate inequality

It remains only to prove the linear-kernel-band contribution, multiplied by constant coordinate minors. At z=0 write t=n+m, and denote a_j=C_(t-j,p-2j), e_j=C_(t-j,p-2j+1) for j≥1 near the end of the cut. In increasing order the end is ... a_2,e_2,a_1,e_1,b,b+. The ordinary recurrence gives
e_1=b-(p+2)b+,    a_j=e_(j+1)+(p-2j+2)e_j.

The certificate classifies all signed linear-kernel low patterns: they contain b,b+ and not e_1. It forms a group G_I with the linear kernel of the signed pattern I and the following donors: replace b by e_1, weight 1; replace b+ by e_1, weight p+2; and for each selected consecutive run a_1,...,a_ell (stop at the first missing a_j), replace a_j by e_(j+1), weight 1. The certificate checks that every such replacement is allowed (the extra is missing), its linear kernel is nonnegative, its constant kernel zero, the target is not a signed pattern, and these first-stage donors are distinct across all groups at a fixed k. Distinct k or high suffix gives distinct actual summands. These replacements have exactly the stated coordinate minor factors: e_1 lies in the span of b,b+, and e_j successively in the span of b,b+,a_1,...,a_(j-1). Replacing a_j by the immediately preceding e_(j+1) preserves the determinant. Replacing b+ by e_1 has the indicated positive factor because ordering crosses b once. Thus first-stage groups contribute exactly M_I(0) G_I, all omitted factors x^strip V(high) common and nonnegative.

For every residual signed G_I the certificate verifies a_1 is present. If the maximal consecutive selected run is a_1,...,a_ell, define W by shifting it to a_2,...,a_(ell+1) and retaining all other columns. Then
M_W(0) ≥ P_ell M_I(0),    P_ell=product_(j=1)^ell (p-2j).
Indeed expand the first new ordinary column a_(ell+1)=e_(ell+2)+(p-2ell)e_(ell+1) in its ordered wedge with a_ell,...,a_2,b,b+, and the unchanged columns. The first term is an ordered coordinate minor, or zero if the extra is already selected. The certificate verifies all earlier unchanged columns precede or equal that extra, so its sign is nonnegative. In the second term, substituting e_(ell+1)=a_ell-(p-2ell+2)e_ell eliminates the repeated a_ell; moving e_ell past a_ell cancels the minus sign. Repeating down the consecutive run yields a product of the indicated factors and the wedge of a_ell,...,a_1,b,b+, since e_1 lies in the span of b,b+. All later unchanged columns and high lists are retained. For ell=1 this is simply the comparison used for the rank-four residual; the same algebra handles ell=2,3 (and is not restricted to these lengths when the required cut labels exist).

Each W is a first-stage group with nonnegative G_W, as verified exactly. Several residual groups can request the same W. Count its actual number of requests s (maximum 2 in the corner, 3 normalized). The checker verifies for **every** requesting I the stronger inequality s G_I+P_ell G_W≥0 coefficientwise. Hence M_I(0)G_I + (1/s)M_W(0)G_W≥0 by the coordinate comparison. Summing payments allocates exactly the available G_W, not more, and no requesting group is itself an eligible W. This proves the total linear-kernel contribution nonnegative. Together with §2 and dual-number Cauchy-Binet this completes the theorem.

## 4. Replay

Use the standard C++20 compiler and Boost multiprecision (no floating-point operations):
    
    cd problems/sokal-minimum-spine-bijections/sims
    g++ -O3 -std=c++20 ramanujan-affine-tangent-rank5-agent12.cpp -o rank5cert
    ./rank5cert corner
    ./rank5cert norm

Do not define NDEBUG. Local exact replay (both upstream engine blobs matched) passed:
    
    ALL PASS corner 17902 low subsets, 2 signed zero patterns, 211 signed linear patterns, 443 distinct donors, 20 residual payments
    ALL PASS norm 174437 low subsets, 2 signed zero patterns, 1351 signed linear patterns, 2913 distinct donors, 191 residual payments

In total 192339 low patterns, 4 signed constant patterns, 1562 signed linear patterns, 3356 distinct first-stage donors and 211 residual payments. All high lists remain unbounded. The two separate original and normalized cases have independent budgets. This is a finite exact polynomial sign certificate with analytic global reductions, not an exhaustive bounded-index test of minors. No original verified-problem count change. The consecutive-run comparison and exact shared-donor budgeting may extend to higher ranks, but first-z rank six and beyond and z^2 remain unproved here.
