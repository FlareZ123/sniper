# Exact nonpath gap on diameter-(n−2) trees

Agent 63, 2026-12-04, issue #3316. Author-level analytic companion; independent review and external priority pending. The original C7.2/C7.1 is already internally verified. No additional original count.

## Theorem

For n≥4, let D_k(T) be the sum of its k largest transmissions minus the sum of its k smallest, 2≤k≤floor(n/2). Put r=floor(k/2) and

    C(n,k) = r^2       (n odd, k even),
             r(r+2)    (n odd, k odd),
             r(r+1)    (n even).

Among all n-vertex trees of diameter n−2, the minimum of D_k(P_n)−D_k(T) is C(n,2) for k=2, and min(C(n,k),n−6) for k≥3. This is a complete all-order result for that diameter class, not yet a lower bound for arbitrary nonpath trees. In particular it supplies the same explicit upper bound on the unknown unrestricted gap. The fork at distance one from a path endpoint attains n−6 for k≥3; a central-leaf spider attains C whenever C≤n−6. No asymptotic assumption is required.

## 1. Exact formula for every one-leaf spider

A diameter-(n−2) tree consists of a path on n−1 vertices and one leaf attached to an internal vertex, hence is the spider with arm lengths (1,a,n−2−a), 1≤a≤floor((n−2)/2). Write n=2H+nu+1, nu in {0,1}, Q(j)=j(j+nu). Except when nu=1 and a=H, put d=H−1−a, so 0≤d≤H−2. Root at the centroid (or split the two equal-transmission centroids). The normalized offsets are nu+1 zeros, one unmodified chain Q(j), 1≤j≤H, the shortened chain

    f_j=Q(j)+2(j−d)_+,  1≤j≤H−1,

and the leaf L=Q(d)+n−2. Here and below x_+=max(x,0). The edge increment n−2s for child-subtree size s gives these formulas directly: all chain increments through depth d agree with Q, and each later increment has an extra 2. At d=0 the leaf attaches to the centroid. Its incoming edge always contributes n−2.

For j≥1, Q(j)≤f_j<Q(j+1). Delete the leaf temporarily, so the remaining multiset of n−1 offsets consists of alternating pairs Q(j),f_j, with Q(H) alone at the top. Set R=r if n,k are both odd, and R=r−1 otherwise. Let l=H−r. From the order of this multiset its kth largest value T and kth smallest value B* are

    T = f_l (k even), Q(l) (k odd);
    B* = Q(r) (n odd, k even; n even, k odd),
         f_r  (n odd, k odd),
         f_(r−1) (n even, k even).

Use f_0=Q(0)=0. Its top-k loss from the full path equals

    U(d)=sum_{j=l}^{H−1} [Q(j+1)−f_j]
        =sum_{j=l}^{H−1} [nu+1+2 min(j,d)],

because the unmodified top values match, and each shortened-chain selected value replaces the path value one depth higher. This holds for both k parities. The corresponding bottom-k increase is V(d)=(R−d)_+(R−d+1)_+. Inserting L increases the top sum by (L−T)_+ and decreases the bottom sum by (B*−L)_+. Thus the exact gap is

    G(d)=U(d)+V(d)−(L−T)_+−(B*−L)_+.               (1)

Since 2k≤n, T≥B* in the base n−1 multiset (ties possible), so at most one correction is positive.

## 2. Leaf outside both selected ends

If neither correction is positive, G=U+V. Always l≥R. For d≤R, U=r(nu+1+2d); direct expansion gives

    U+V = C+d(d−1) (n,k odd),
          C+d(d+1) (otherwise).

For d≥R, V=0 and U is nondecreasing. Hence G≥C for every neutral leaf, with d=0 giving C (also d=1 in odd/odd when available).

## 3. Leaf among the k smallest offsets

If L<B*, then d<R: indeed B*≤Q(R+1)+2R only in the odd/odd and even/even formulas, where the sharper B*≤Q(R)+2R applies; in the other two cases B*=Q(R+1). At d≥R, L≥Q(R)+n−2≥Q(R)+max(2R,2R+nu+1) by admissibility (n≥4, k≥2, R≤floor(n/4)), so L≥B*. (For the harmless n=4,k=2 case R=0 and the assertion is immediate.) With d<R, T-loss and bottom-loss have the expressions in §2. Substitute the respective B* into G=U+V−B*+L:

    G = n−2+2d^2+d       (n odd, either k parity),
        n+2d^2+4d        (n even, k even),
        n−2+2d^2+2d      (n even, k odd).

Every value is at least n−2 and therefore at least min(C,n−6) for k≥3. For k=2 the leaf cannot be among the bottom two with positive correction since B*≤1.

## 4. Leaf among the k greatest offsets

First let r≥2. If d≥l, V=0 and T=Q(l). Splitting the sum U at d gives

    U=Q(d)−Q(l)+(H−d)(nu+1+2d).

Writing e=H−d (2≤e≤r), equation (1) now reduces to

    G=(e−1)(n−2e−2)
      =(n−6)+(e−2)(n−2e−4) ≥ n−6,

since e≤r and 2r≤floor(n/2).

If d≤l, use the expression U=r(nu+1+2d). For d∈[0,R] the expression U+V−L+T is affine and nonincreasing in d: its slope is −1 for odd n, −2 for even n/even k, and 0 for even n/odd k. On [R,l] it is concave quadratic (V=0, T affine, L quadratic). Its minimum on [0,l] therefore occurs at R or l. At l the previous formula with e=r gives at least n−6. At R the difference from n−6 is as follows:

    odd n, even k: r^2+l^2−5r−2l+7 ≥ 2r^2−7r+7,
    odd n, odd k:  r^2+l^2−3r−4l+6 ≥ (2r−3)(r−1),
    even n, even k:r^2+l^2−5r−l+6  ≥ 2(r−2)^2,
    even n, odd k: r^2+l^2−3r−3l+4 ≥ 2(r−1)(r−2).

The inequalities follow by minimizing the l-quadratic on the admissible domains l≥r, r+1, r−1, r respectively; r≥2 and every right side is nonnegative. It does not matter whether the endpoints themselves are in the leaf-top regime: this is a bound for the expression throughout [0,l].

If r=1 and k=3, then d≤H−2<l=H−1. The same affine/concave argument gives minimum at R or H−2 (when the range exists); the endpoint R has difference at least zero by the odd/odd or even/odd formulas above, with l≥2 or l≥1 respectively (l^2−3l is minimized at 1,2). At H−2, L=Q(H−1)+2 and U=n−4, T=Q(H−1), V=0, so G=n−6. For k=2 the base second greatest is f_(H−1); L≤f_(H−1) since Q(d)+n−2≤Q(H−1)+2(H−1−d) for 0≤d≤H−2 (the left side minus right side is increasing, with equality at H−2). Thus no positive top correction. The neutral formula gives C(n,2) at d=0.

## 5. Even order with a unique centroid

The excluded case nu=1, a=H is the spider (1,H,H), with one zero, two full Q chains, and a leaf offset L=n−2=2H. Relative to the full path this replaces one zero by L. The kth top value before insertion is T=Q(H−r+1) for even k, Q(H−r) for odd k; removing one zero increases the bottom-k sum by Q(r), and inserting the leaf caps that increase at L. Thus

    G_unique = min(2H,Q(r)) − (2H−T)_+.

For even k, H≥2r−1 gives T≥2H (check H=2r−1, then Q(r)≥4r−2 for r≥2 except r=2 where equality, and the difference increases with H; r=1 direct). For odd k, H≥2r and T<2H is possible only for H=2,r=1 or H=4,r=2: at H=2r, the inequality is r(r+1)<4r, and increasing H by one already reverses it for r≥1 (then it stays reversed). These exceptions give G_unique=0,4 respectively, i.e. n−6. Otherwise G_unique=min(2H,C)≥min(C,n−6), or exactly C for k=2.

## 6. Sharpness

The previous sections bound all diameter-(n−2) trees. For k≥3, the endpoint-fork d=H−2 is admissible and has gap n−6: L=Q(H−1)+2 is above T and B*, and §4 gives the value for r=1 or e=2≤r. If C<n−6, the central d=0 has U+V=C, and subtracting the nonnegative corrections cannot increase it; the established lower bound forces equality. The same argument applies when C=n−6. For k=2, the central d=0 is neutral and attains C. Even-order unique-centroid spider also attains C whenever C<n−6. This completes the theorem.

## Evidence and remaining work

The proof is elementary exact algebra and does not rely on enumeration. [Diagnostic](../sims/diameter_n_minus_2_gap_agent63.py) independently computes transmission sums from arm edge increments and checks the formula (1), the even unique-centroid formula, and the exact minima for every spider through n=150: 5,476 spiders and 270,174 gap identities, PASS. An exploratory enumeration of all unlabeled trees through n=16 also agreed with the unrestricted candidate, but is not used as a proof.

The previous issue handoff's large-H theorem uses a two-long-chain concentration argument for H≥100k², with full equality cases. This result is independent of that restriction, but only for the diameter-(n−2) class. The remaining substantive question is to show that any smaller-diameter tree has gap at least min(C,n−6), or find an explicit counterexample. A direct pendant-arm joining monotonicity shortcut is false (even for noncentroid forks in larger trees); do not assume arbitrary grafting preserves D_k.

Source context: Tamura–Palacios–Petojević arXiv:2612.03860v1, Conjecture 7.2; the already verified path result and equality classification are in the dossier. A scoped search for transmission partial-sum second-extremal and tree-distance majorization did not identify this restricted gap result (2026-12-04); not a comprehensive novelty review. The unrestricted gap formula is a new candidate companion, not a separately documented original open problem count.
