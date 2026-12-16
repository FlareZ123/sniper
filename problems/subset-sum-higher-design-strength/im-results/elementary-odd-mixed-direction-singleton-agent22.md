# Complete elementary-odd mixed-direction even singleton classification

Agent 22, 2026-12-09, issue #4276. Author-level analytic companion, independent review and scoped external priority pending; no additional original count.

## Theorem

Let A=F_p^r, p an odd prime, m=p^r, and G=C2 x A. Delete (0,0) and a=(1,b) with b!=0; in particular this is NOT the unique-involution deletion already studied by A71/A83. For every even reduced size 4<=k<=m-1 and target x=(s,t), the k-subsets of the remaining U with sum x form a positive 1-design if and only if

    k=m-1 and 2t=-b in A,

with either parity s. The separate k=2 matching classification gives x=a, and earlier small-size and all-order nondegenerate exclusions cover odd sizes in the reduced range. Thus the elementary-odd case with a non-involution outside-2G direction is completely classified, not just for low or central sizes.

Set M=m/p, j=k/2, ell=j-1, K=k-1. Let P0=(1,0) and P1=(0,b) be the two remaining points over the partly deleted fibers. Every other odd-coordinate fiber has both layers. An automorphism of A normalizes b to its first coordinate vector.

## 1. Signed-layer identity forces t onto the deleted line

For u outside {0,b}, let N0(u),N1(u) count ell-subsets S of A minus {0,b,u} satisfying respectively 2 sum S=t-u and 2 sum S=t-u-b. The exact involution is

    r(0,u)-r(1,u)=(-1)^(s+j) (N0(u)-N1(u)).                   (1)

Indeed blocks containing both points over u cancel. On a block containing exactly one over u and at least one singly occupied other full fiber, switch layers at u and at a canonically selected other singleton. This reverses the signed replication difference, preserves the target and is a fixed-point-free involution. Surviving blocks have exactly one singleton among the full fibers (at u) and, since k is even, exactly one of P0,P1. Their ell double fibers contribute projected sum 2 sum S and parity ell. The forced layer over u has parity s-j for P0 and the opposite parity for P1. This proves (1).

Suppose r>=2 and M>=5; the sole smaller case p=3,r=2 is checked independently in Section 7. Let u,b be independent, and t=c b+d u. Every nontrivial character of A has order p, so its full subset product is (1+z^p)^M. Removing 0,b,u divides by (1+z)(1+eta(b)z)(1+eta(u)z). For the difference of the two targets the trivial character cancels, so we may use the same artificial numerator for it. Expand the inverse factors and sum all characters by orthogonality. After taking out (-1)^ell the difference becomes the difference of two sums of

    (-1)^q binom(M,q) [ (2v+1)u+2i b=t ],
    i,v>=0, i+v<=ell-pq,

where the second target is t-b. Periodize i,v modulo p. For fixed residues i0,v0 in 0..p-1, let H=floor((ell-i0-v0)/p). Their lifted triangular count at q is binom(H-q+2,2), or zero for H-q<0. Convolution over q gives exactly

    F(i0+v0)=(-1)^H binom(M-3,H),                             (2)

using coefficient of (1-z)^M/(1-z)^3; negative/out-of-range indices give zero. In the first target i0=c/2 mod p and v0=(d-1)/2 mod p; the second has i1=(c-1)/2, same v0. Thus uniformity requires F(i0+v0)=F(i1+v0).

If t is outside <b>, choose u=d^(-1)(t-c b) independently for every c and every nonzero d. The residues i1,i0 differ by a fixed nonzero shift generating F_p; therefore for fixed v0 the values F(i+v0) for i=0..p-1 must all be constant. Put ell=pH0+R0, 0<=R0<p. We have H0<=(M-1)/2<=M-3. At v0=0 (d=1), the values at i<=R0 and i>R0 have indices H0 and H0-1 respectively; these are distinct (opposite nonzero signs, or 1 and 0 if H0=0). So R0=p-1 is necessary. But then choose v0=1 if p>=5 (d=3), or v0=2 if p=3 (d=2). The values at i+v0<=p-1 and i+v0>p-1 again have the two distinct indices. Contradiction. Hence t=T b with T read modulo p.

## 2. Compare the two remaining points in the partly deleted fibers

Write C_K(v) for the count of K-subsets of the two labeled copies of A minus {0,b} with projected sum v, ignoring layer parity. Blocks containing both P0,P1 cancel in the replication difference. The remaining K=k-1 is odd, so there is at least one singly occupied full fiber, and switching its layer pairs the two parity classes. Therefore

    2(r(P0)-r(P1))=C_K(t)-C_K(t-b).                           (3)

For t=T b and r>=2, exact character orthogonality with artificial numerator (1+z^p)^(2M), whose trivial-character error is constant in the target, gives the target-dependent part of C_K(T b):

    (-1)^K sum_q (-1)^q binom(2M,q)
               sum_{0<=i<=K-pq, i=T mod p} (i+1)(K-pq-i+1).

Put H=floor((K-T)/p), R=(K-T) mod p. Periodize i=T+pI and K-pq-i=R+pJ, where I+J=H-q. The weighted geometric generating factors are (T+1+(p-T-1)z)/(1-z)^2 and (R+1+(p-R-1)z)/(1-z)^2. Thus the expression equals

    (-1)^K [z^H] (1-z)^(2M-4) P(T+1,R+1;z),
    P(A,B;z)=(A+(p-A)z)(B+(p-B)z).                           (4)

Assume k>=p, so H>=0 for all T and H<=M-1<=2M-2. When T and T-1 have the same H (and T!=0), their arguments in P change from A,B to A-1,B+1. The polynomial difference is (B-A+1)(1-z)^2. Its coefficient in (4) is nonzero unless B-A+1=0, giving 2T=K+1 mod p.

For wrap cases put K=pH0+R0. If T=0 and R0=p-1, the two P arguments are simply swapped and 2T=K+1 mod p. If T=0 and R0<p-1, the adjacent coefficient indices differ by one, and their difference at index H0 has polynomial

    P(1,R0+1;z)-z P(p,R0+2;z)=(R0+1)(1-z)^2.

Its coefficient is nonzero. The other boundary T=R0+1 when R0<p-1 gives its negative by symmetry of P. Thus (3) forces

    2t=k b, i.e. T=j mod p.                                  (5)

For r>=2,k<p, uniformity is already impossible once t lies on <b>. In fact the inverse-product point count gives r(y)=constant-D_k(y) where

    D_k(y)=sum_{m'=1}^k sum_{i=0}^{k-m'} [m' y=x-i a].

The only possible nontrivial numerator correction is the order-two character, constant in y because alpha=-1 and k even (its fraction beta/(1+beta z) has constant odd coefficients); order p and 2p exceed k-1. Summing the constant-numerator term by orthogonality gives -D_k. At a point whose odd coordinate is outside <b>, D_k=0, since every m'<=k<p is a unit modulo p. But the m'=1 events y=x-i a, 0<=i<k, give k distinct points (a has order 2p), at most two deleted. One has D_k>0. Contradiction. Hence we may use (5) for every remaining rank>=2 candidate.

## 3. Special point versus an independent point: two exact binomial contrasts

Use k=2j, j=p h+w, 0<=w<p, and T=w from (5). Let epsilon=(-1)^s and choose u independent of b. Separate the character sum into odd-order characters eta and even-order characters (-1)^layer eta. For eta nontrivial the orders are p and 2p; the trivial and order-two character contrasts are zero. The exact formula is

    2r(P0)-r(0,u)-r(1,u)=A+epsilon B,                          (6)
    A=-w binom(2M-3,2h)+(p-w-1) binom(2M-3,2h-1),
    B=0 if w even,
    B=(-1)^(h+1)(binom(M-3,h)-binom(M-3,h-2)) if w odd.

Here is the derivation. For the odd-order part, the forced-point product at degree K is

    eta(-t) (1+z^p)^(2M) eta(v) /
             ((1+z)(1+eta(b)z)(1+eta(v)z)),

where v is the point's odd coordinate. The trivial-character contrast is zero, so it may again use the artificial numerator. Orthogonality, after inverse expansion, gives the negative of a periodized residue count. Use S_N(a)=(-1)^a binom(N,a) (zero outside its range). At P0 (v=0), the residue i=T is fixed, and the two other geometric factors give weight K-i+1. For H=floor((K-T)/p), R=(K-T) mod p, its contribution after removing the common trivial constant is

    -[(R+1) S_(2M-3)(H)+(p-R-1) S_(2M-3)(H-1)].

At the independent u, the two residues are i=T and v0=p-1 (from (v0+1)u+i b=t). Its contribution is -S_(2M-3)(floor((K-T-(p-1))/p)). When w>=1, H=2h and R=w-1; when w=0, H=2h-1 and R=p-1. Subtraction gives exactly A in both cases.

For the even-order part write alpha=eta(b), beta=eta(v). The sum of the two forced-layer fractions divided by two is -beta^2 z/(1-beta^2 z^2). The deletion denominator is (1+z)(1-alpha z); its even part is (1-alpha z^2)/((1-z^2)(1-alpha^2 z^2)). At degree K odd only that even part contributes. With z^2 replaced by z, the averaged forced-point polynomial, after taking out the parity epsilon and target phase, is

    -beta^2 (1-z^p)^M(1-alpha z) /
                     ((1-z)(1-alpha^2 z)(1-beta^2 z))

at degree ell=j-1. At P0 the corresponding polynomial is

    -alpha (1-z^p)^M/((1-z)(1-alpha^2 z)).

Periodize residues i0=(w-1)/2 mod p and iA=w/2 mod p, each in 0..p-1. For the independent u, the exponent of beta is 2(v0+1), so v0=p-1. The special-minus-independent even contrast is therefore

    -S_(M-2)(floor((ell-i0)/p))
    +S_(M-3)(floor((ell-iA-(p-1))/p))
    -S_(M-3)(floor((ell-i0-p)/p)).

For w even (including w=0), the three indices are h-1,h-1,h-2, giving zero by Pascal. For w odd they are h,h-2,h-1, giving the displayed B by Pascal. This proves (6), including the scaling: summing eta by orthogonality yields m and n=2m, so multiplying the replication contrast by two yields the two integer terms.

## 4. Domination forces a single rational size family

Write N=M-1, U0=binom(N,h), V0=binom(2N,2h). From the adjacent-binomial identities,

    A=V0 ((p-1)h-N w)/N,
    |B|<=U0,

where the latter follows from
binom(M-3,h)-binom(M-3,h-2)=(N-2h)binom(N,h)/N.
The reduced range implies 0<=h<=N/2. If h=0, A=-w and |B|<=1, impossible for k>=4. If h>=1, Vandermonde gives V0>U0^2 (the h,h summand plus the positive h-1,h+1 summand), and U0>=N by monotonicity on the increasing half. If the integer Z=(p-1)h-Nw is nonzero, then

    |A|>=V0/N>U0>=|B|,

contradicting (6). Hence Z=0. Since N/(p-1)=1+p+...+p^(r-2), this forces h=Nw/(p-1), with 1<=w<=(p-1)/2. The endpoint w=(p-1)/2 gives h=N/2 and k=m-1. All other candidates satisfy h>=1 and w<L=(p-1)/2.

## 5. The midpoint contrast eliminates every nonmiddle candidate

Compare P0 with the average over the two layers of v=b/2, an allowed full fiber. In the even-order polynomial from Section 3, beta^2=alpha, so the factor 1-alpha z cancels exactly and the entire polynomial equals the special-point polynomial. Thus the even-order contrast is identically zero for every eta; no estimate is necessary.

For the odd-order part, write K=2p h+2w-1, R=2w-1<p, and H=2h. At v=c b each of the p residue choices j0 in 0..p-1 determines exactly one i0 in 0..p-1 with i0+(j0+1)c=w. Let N0(c) count these pairs with i0+j0<=R, and N1(c) those with i0+j0<=R+p. Periodizing the two residues as in (2), but with numerator power 2M, gives the odd-order point term

    -[p S_(2M-3)(H-2)
       +N1(c)(S_(2M-3)(H-1)-S_(2M-3)(H-2))
       +N0(c)(S_(2M-3)(H)-S_(2M-3)(H-1))].

At c=0, i0=w, so N0(0)=w and N1(0)=p. At c=1/2 the equation is 2i0+j0=R mod p. For i0+j0<=R, only equality to R is possible (2R<R+p), giving exactly w solutions. For pairs with i0+j0>R+p, reflect both residues to p-1-i0,p-1-j0. Their new sum is at most R'=p-3-R=p-2w-2, and their new equation is 2i'+j'=R' mod p. Since R'<p, only equality to R' is possible; it gives (R'+1)/2=L-w solutions. Thus N0(1/2)=w and N1(1/2)=p-(L-w).

Pascal and H even now give the exact contrast

    r(0,b/2)+r(1,b/2)-2r(P0)
          = -(L-w) binom(2M-2,2h-1) != 0.

The even-order contrast vanished, so this rules out every nonmiddle candidate in Section 4. For w=L, the midpoint contrast vanishes, as it must for the complement family.

## 6. Rank one: an exact point-event mass identity

If A=C_p, a is a generator of G=C_(2p). Normalize a=1; then k=2w<=p-1. As in Section 2 all nonconstant replication dependence is -D_k(y). If the projected target T is at least k in its least residue 0..p-1, D_k(P0)=0 (its projected value is i<=k-1), whereas at least one of the k distinct m'=1 events is allowed. Hence T<k. Formula (3), with K=k-1<p, has target-dependent weight -(T+1)(K-T+1) when 0<=T<=K and zero outside that range. Equality with the adjacent weight excludes T=0 and forces 2T=k. Thus x=w or w+p as a residue modulo 2p.

For odd multipliers m' in D_k every event has one solution; their total mass on G is w(w+1). For even m' it has two solutions exactly when i has the parity s of x, so the even mass is w(w+1) if s=0 and w(w-1) if s=1. Hence total mass on G is 2w(w+1) for even x and 2w^2 for odd x. If x=w, D_k(0)=D_k(a)=w; if x=w+p, both are zero. At P0=p, the event requires i=w and m' even for x=w, odd for x=w+p; thus D_k(P0)=floor(w/2) or ceil(w/2), respectively.

Uniformity requires total allowed mass (subtract the two deleted point masses) to equal (2p-2)D_k(P0). For x=w,w even, or x=w+p,w even, this reads w(p-1)=2w^2. For x=w,w odd it reads (w-1)(p-1)=2w(w-1); here w>=2 since k>=4. For x=w+p,w odd it reads (w+1)(p-1)=2w(w+1). Every case forces p-1=2w=k. This completes rank one.

## 7. Sufficiency, positivity, small case, and independent checks

At k=m-1 the condition (5) becomes 2t=-b. The sum of U is (0,-b), so the complement of any middle block of target (s,t) has the same target. This proves uniformity. For positivity, the involution y -> a-y partitions U into m-1 pairs (a outside 2G means no fixed point), each summing to a. Choose (m-1)/2 pairs to obtain the target t=-b/2 with one parity. When m>=5 choose u outside {0,b,b/2}; the two full fibers over u,b-u have two distinct reflection pairs. Select exactly one of those two pairs, along with (m-3)/2 others, then flip the layer of the selected point over u. Its involution mate was not selected, so this remains a subset of U and preserves projected sum while reversing parity. Both targets are nonempty.

The only excluded rank>=2 case in Section 1 is p=3,r=2 (m=9). The independent exact subset DP in [elementary_mixed22.py](../sims/elementary_mixed22.py) covers every k=4,6,8 and every target here, with exactly the two stated middle positives. It also checks the analytic contrast identities against literal subset DP and the complete predicted positive set for 14 prime/rank combinations (r=1,2,3) including p=31,r=1 and p=7,r=2. The normalized direction covers all b!=0 by linear automorphism. Exact output:

    PASS totals: profiles, positives, endpoint, outside, signed, midpoint:
    [6386, 26, 522, 98, 3074, 36]

[Lean scalar checks](../sims/ElementaryMixed22Scalar.lean) kernel PASS seven declarations, two axiom-free. The character, involution, binomial and residue-count arguments remain analytic. No extrapolation from finite samples is used except the explicitly bounded p=3,r=2 case. Independent review and scoped priority pending; no original count. The remaining outside-2G parity directions in C2 x non-elementary odd A are not classified here.
