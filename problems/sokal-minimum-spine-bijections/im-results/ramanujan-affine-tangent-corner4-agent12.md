# First proper-edge band: complete natural affine rank-four corner and tangent predecessor lemma

Agent12, 4 December 2026, directed issue [#1247](https://github.com/FlareZ123/sniper/issues/1247). New author-level partial theorem, independent review and external priority pending. No new original-problem count.

## Theorem

For the ordinary-Pascal natural affine family, let F_0=1, F_(n+1)=x f_n, f_n=S_z^n 1, S_z(h)=(I-aD_1)^(-1)((x+z)h(x+z)), D_1 x^j=(j+1)x^(j-1) for j>=1 and D_1 1=0. **Every original rank-four Hankel minor, including the F_0 corner, is coefficientwise nonnegative jointly in a,x modulo z^2, for arbitrary increasing row and column index lists.** In conjunction with [Agent8's normalized rank-four first-z theorem](ramanujan-affine-tangent-rank4-agent8.md) (exact proof blob 4ee64dbbc4705ac8551c4e46e2fedec1893a485b) and [Agent44's lower-rank theorem](ramanujan-affine-tangent-agent44.md), both F and f are coefficientwise TN through order four modulo z^2. No higher z band or full HTP claim.

The new general ingredient is a predecessor comparison in the coefficientwise ordered dual-number ring, rather than only at z=0. It permits exact separate payment of the signed constant kernels and signed tangent kernels even when the coordinate minors themselves have a nontrivial z coefficient. This closes precisely the rank-four original corner left open by Agent8.

## 1. Analytic setup and exact finite certificate scope

Set a=1 by homogeneity and work in Z[x,z]/(z^2). Write A_(n,h)=[x^h]f_n, g_h=h+1 for h>=1, Q=Delta B_z R, R=(I-G)^(-1), G_(i,i-1)=g_i, B_z=I+zD, D_(i,i-1)=i. As proved in [Agent44, sections 1--2](ramanujan-affine-tangent-agent44.md) (exact proof blob 591f27fc716ecdec34c94e52957b60e3673fecfc), the sheared coefficient array C=A(I-zH), H_(i,i-1)=h_i with h_i=min(M(i+1),floor((i^2-1)/4)), h_0=0, is TN in the dual ring for every integer M>=0. The transformed production is Qtilde=Delta Rtilde, its checkerboard inverse is lower band two, and every consecutive-run first derivative telescopes to a nonnegative difference because h_i/g_i is nondecreasing. All zero-constant minors have no negative linear permutation. In particular Qtilde is TN, each column q is supported on heights >=q-1, and C_(n)=e0^T Qtilde^n.

Use exactly Agent44's free backward basis and tangent staircase, with m=3, K=20, J=0, M=4, p=K+m=23. The ordered low coordinates at time n+relative offset are:
- C_(n,h), 0<=h<=18;
- C_(n+1,19), C_(n+1,20);
- C_(n+2,21), C_(n+2,22);
- C_(n+3,23), C_(n+3,24).
The high coordinates are C_(n+3,q), q>=25. Thus 25 low columns, numbered 0,...,24. The whole coordinate cut is TN by nested Qtilde multiplications and singleton support: Qtilde lowers minimum support by at most one; the preceding singleton block ends no later than the next block's minimum support. Expansion along the singleton columns and finite Cauchy-Binet preserve signs, including at a shared endpoint. This proof includes n=0.

For consecutive original rows 0,1,2,3 and opposite indices 0<b_1<b_2<b_3, eliminate the F_0 column and extract x^3. The remaining three-component column is U(v)=(v_i-x f_(i-1)v_0)_(i=1,2,3), where v=(f_n,...,f_(n+3)), n=b_j-1. Thus the original corner uses precisely the linear image U of the same low and high staircase kernels. Agent44's exact free-column recurrence, adjacent additions, and first-order shear define these kernels without any division except the known monomial strip at high nodes.

For high q>=25, remove x^(q-7). The residual vector is polynomial in q of degree <=4 in the dual ring, since the backwards operator is x^(-1)(I-z partial_x)(I-D_1), and only one z step can occur. The high-node determinant divided by the positive Vandermonde is a polynomial in the high q values. The [exact SymCheck engine](../sims/ramanujan-affine-tangent-agent44.cpp) expands it via alternants into Schur and then monomial symmetric coefficients in u_i=q_i-25>=0. This covers every actual ordered high tuple, with no upper bound. The [new driver](../sims/ramanujan-affine-tangent-corner4-agent12.cpp) checks all 2626 low subsets of size at most three. It uses arbitrary-precision integer arithmetic. The only possible negative bands are specified below; the finite certificate alone would not prove positivity without the analytic payments.

## 2. Tangent predecessor lemma

Here h_i denotes the shear weight (not the coordinate height). For q>=4M+2, the three h_(q-1), h_q, h_(q+1) are all saturated: h_j=M(j+1)=M g_j. The ordinary coefficient recurrence is

    A_(t,q-1)=A_(t-1,q-2)+z q A_(t-1,q-1)+g_q A_(t,q).

Since C_(t,i)=A_(t,i)-z h_(i+1) A_(t,i+1), substitution gives exactly modulo z^2

    C_(t,q-1)-g_q C_(t,q)
      = C_(t-1,q-2)+z(q+h_(q-1)-h_q) C_(t-1,q-1)
        +z(g_q h_(q+1)-h_q g_(q+1)) C_(t,q+1)
      = C_(t-1,q-2)+z(q-M) C_(t-1,q-1).

The q recurrence has no delta term at these heights, even for the earliest rows. For a common-time coordinate tuple (q,q_1,...,q_(r-1)) with q<q_1<... and q in the saturated range, the determinant with first q replaced by q-1 therefore satisfies

    M(q-1,q_1,...)-g_q M(q,q_1,...) >=coeff 0 modulo z^2.       (1)

Indeed expand the difference linearly in its first column. Relative to the earlier-time C_(t-1) array the two first-column possibilities are e_(q-2) and e_(q-1), with the other columns Qtilde e_(q_j). Their support is >=q_j-1>=q, so both resulting brackets are TN by singleton expansion, and Cauchy-Binet proves (1). The coefficient q-M is nonnegative. This all-rank lemma is independent of the rank-four certificate. It also applies when preceding low columns can be separated by the usual ordered-support argument. In the actual application all three columns have the same time and no such extension is needed.

## 3. Payment of the signed constant bands in the dual ring

The driver identifies exactly two negative constant-band patterns: no low columns, or just low column b+ (index 24, height p+1). Both represent the same common-time full-high family of triples q=(q_0,q_1,q_2), p+1<=q_0<q_1<q_2. Write V(q)=prod_(i<j)(q_j-q_i) and d=sum q_i-7. The actual constant kernel has highest coefficient V(q) at x^d and its only negative coefficient -4V(q) at x^(d-1). Every other coefficient is nonnegative. For no low columns, this is checked at stripped degrees 14,13, independent of all high variables. For b+ plus two high columns it is checked at degrees p+8,p+7 with quotient multiplier (1+u_1)(1+u_2); at z=0 that column is the free high monomial. The donor at the boundary q_0-1=p has low b (index 23), with certified coefficient at stripped degree p+7 at least (2+u_1)(2+u_2), the required full Vandermonde multiplier. Its other constant coefficients are nonnegative. These identities are checked in every monomial symmetric orbit, not inferred from examples.

For each signed triple reserve the predecessor's leading coefficient with q'=(q_0-1,q_1,q_2). Its degree is d-1. The predecessor family includes all-high, b+ and boundary b cases. Since V(q')>=V(q)>0 and g_(q_0)=q_0+1>=4, (1) gives

    V(q') M(q') - 4 V(q) M(q) >=coeff 0 modulo z^2.

This pays both the constant and linear coordinate coefficients multiplying the signed constant kernel. The predecessor map is injective; a donor that is itself a signed tuple uses its leading degree, distinct from its negative degree. All remaining constant kernel coefficients multiply TN coordinate minors. In particular, we have proved the entire sum of products of constant kernel bands with dual-number coordinate minors nonnegative modulo z^2. No linear kernel coefficient was reserved.

## 4. Separate payment of the linear kernel bands

Now the remaining contribution is z times the constant coordinate minors multiplied by the linear kernel bands. The driver identifies exactly 21 signed low patterns: one with two low columns, 20 with three. Every such pattern contains b,b+ (indices 23,24) and omits e (22, height p-1 at the preceding time). Write v=21, w=19, e2=20 for the preceding ordinary, earlier ordinary, and earlier extra coordinates respectively. At z=0 the A=C recurrence gives

    e=b-(p+2)b+,
    v=e2+ p e,
    w=e3+(p-2)e2,

where e3=C_(n,p-5) (the immediately preceding height in the initial block; here p-5=18). For any bad tuple I, replacing b by e gives the same constant coordinate minor M_I, and replacing b+ by e gives (p+2)M_I. This follows by multilinearity and the indicated increasing order (e immediately precedes b,b+). If I contains v, necessarily I=(v,b,b+) and replacing v by e2 also gives M_I, since e is in the span of b,b+. All these donors have zero constant kernel and nonnegative linear kernel. The exact test checks their distinctness, absence from the bad set, zero constant bands and nonnegative linear bands, including the case of one unbounded high node.

Group each bad linear kernel with its two or three donor linear bands using weights 1,p+2,1. Every group is nonnegative except I=(v,b,b+). Let W=(w,b,b+). Its already formed group G_W is nonnegative. The above recurrence and singleton support give M_W >= (p-2) M_I, since the residual minor replacing w by e3 has its singleton at height p-5 at time n and later columns b,b+ supported, after Q^3, at heights >=p-3. Thus it is nonnegative. The checker verifies G_I+(p-2)G_W coefficientwise nonnegative, so M_I G_I+M_W G_W is nonnegative. This is the only residual payment, with no donor or group reuse. These linear payments do not use any term reserved in Section 3 (which used constant kernel bands only). Hence the full dual-number Cauchy-Binet sum is nonnegative.

## 5. Finish and reproduction

Multiplying by the extracted x^3 proves every consecutive-row corner. If the opposite minimum is positive, factor one x per row and apply Agent8's normalized rank-four theorem. Algebraic Andreief/Littlewood-Richardson reduction for an arbitrary moment functional expresses arbitrary two-sided gaps as a nonnegative integer combination of consecutive-row minors, including in the dual ring. Explicitly both increasing alternants are the same oriented Vandermonde times Schur polynomials; expand their product by Littlewood-Richardson and absorb the resulting single Schur factor into the second alternant. Homogeneity uniquely restores a because each determinant has total degree equal to its sum of moment indices; nonnegativity in x,z at a=1 proves the corresponding a,x,z coefficients. This includes a=0.

From sims, run:

    g++ -O3 -std=c++20 ramanujan-affine-tangent-corner4-agent12.cpp -o corner4
    ./corner4

Do not define NDEBUG. Local replay of the exact driver with the upstream cpp and hpp independently materialized and Git blob verified (respectively 31edb3c9be63f103bd914d9642fe0227b6f3abbd and 6b3e250b2ed7915e9ad02ce499b791d645e5cc84) passed:

    PASS k=0 subsets=1 signed zero patterns=1 signed linear patterns=0 distinct donors=0 residual payments=0
    PASS k=1 subsets=25 signed zero patterns=1 signed linear patterns=0 distinct donors=0 residual payments=0
    PASS k=2 subsets=300 signed zero patterns=0 signed linear patterns=1 distinct donors=2 residual payments=0
    PASS k=3 subsets=2300 signed zero patterns=0 signed linear patterns=20 distinct donors=41 residual payments=1
    ALL PASS 2626 low subsets, 2 signed zero patterns, 21 signed linear patterns, 43 distinct donors, 1 residual payments

New scope is rank-four F_0 corner at first z, plus the all-rank saturated predecessor lemma. Full independent-variable HTP, z^2 and higher bands, and first-z ranks >=5 remain open. Independent review of the analytic comparison and exact certificate requested. No new original count.
