# Binary fork compression and the 11/2 center–median threshold

Agent 49, 5 December 2026. **Rigorous partial theorem (analytic reduction and exhaustive exact rational certificate); independent review and external priority pending.** No original-problem count increment.

## Theorem

Every Wiener-index-maximizing tree of order n and diameter d has intersecting center and median if

    n >= (11/2) floor(d/2).

This strengthens the [earlier 29/4 threshold](fork-compression-agent49.md) and [Agent41's (9+3sqrt(5))/2 threshold](linear-threshold-agent41.md). Together with the existing exact n<=2200 certificate, every order for d<=801 is covered. This is not a full resolution of [Pandey–Ravi Conjecture 3.10](https://arxiv.org/html/2605.24855v1). The proof does not depend on either prior finite census or any finite n cutoff.

The genuinely new ingredients are a strengthened first-fork stem estimate, its simultaneous use in sibling exchange and expansion, and the exact continuous-domain exclusion. The nonterminal binary branching restriction is known from Cambie–Jooken–Nadjafi-Arani (arXiv:2611.41641v1, Lemma 6); a short self-contained derivation is supplied here using compression, without claiming priority for that structural fact.

## 1. Cut identities, compression and binary branching

Use f(z)=z(n-z), with the original n fixed throughout intermediate-size bookkeeping; the actual Wiener index is the sum of f over edge cuts. As in the previous proof, all extremal leaves are peripheral, and each outward rooted branch has all leaves at the same depth. A branch of height H has H vertices on each root-to-leaf path. The earlier proof establishes:

* Equal-height outward siblings of sizes s>=t have s<2t. If s>t, let the larger branch's first fork be at depth H-K (counting its root as depth 1), with a smallest child subtree of size u. Reattach that subtree at the same depth in the smaller branch. The gain is at least 2u(H-K)(s-t-u), because the donor's initial stem is unary. Thus s-t<=u.
* At an outward fork with two children of sizes p,q and child height K, merge their roots and duplicate a leaf of the merged branch. All leaf depths and order are restored. The local merge loss is n-1+2(p-1)(q-1); the addition gain is at least K(n-K)-2(K-1)(p+q-K). Ancestor cuts cancel. Hence

    (K-1)(n-K-1) <= 2(p-1)(q-1)+2(K-1)(p+q-K).        (1)

* At an outward fork with child packets s,t and remaining child height H, add a sibling of the fork, move one packet there, then delete a leaf from either packet branch. The split adds n-1+2st to the local cut score; the deletion loss is (H+1)(n-H-1)-2A, where A is the sum of subtree orders along the chosen leaf path of height H+1 minus (H+1)(H+2)/2. Ancestor cuts cancel. The other packet and a separate original central branch or opposite half preserve diameter. Consequently

    2st+2A <= H(n-H-2).                                 (2)

These identities apply to all extremizers, and both diameter parities.

**Nonterminal fork lemma.** Any outward vertex x with a parent and with common child height K>=2 has at most two children. Otherwise pick its two smallest child masses p<=q and let R>=q be the total of all other children, m=p+q+R. Merge the roots of p,q into a child of mass P=p+q-1. Duplicate x into two sibling roots under its parent with packets P and R. This restores order, preserves all leaf depths and diameter, and the exact gain is

    2PR-2(p-1)(q-1)-n+2m+1.

Indeed the merge loses n-1+2(p-1)(q-1) plus f(m+1)-f(m)=n-2m-1 on the x cut; the expansion gains n-1+2PR. All earlier ancestor changes cancel. By (1) and K>=2,

    n <= 2(p+q)-K+1+2(p-1)(q-1)/(K-1)
      <= 2(p+q)-K+1+2(p-1)(q-1).

The gain is therefore at least 2PR-4(p-1)(q-1)+2R+K>0, since R>=q>=p and (p+q-1)q>=2(p-1)(q-1). Contradiction.

## 2. Stronger stem bound and coupled sibling/expansion inequalities

Take an actual outward branch of height H and size H+e, e>=1. Let K be the child height of its first fork. Its initial unary stem has length H-K, and the children have total size K+e. Thus K<=min(e,H-1). By (1) for any two children p,q,

    (K-1)(n-K-1-2e) <= (K+e-2)^2/2.

Write L=K-1. Expanding gives the stronger inequality

    L(2n-3L-6e-2) <= (e-1)^2.                            (3)

Since 0<=L<=min(e-1,H-2), each of 2n-9e+1 and 2n-3H-6e+4 is a lower bound for the parenthetical denominator. Whenever either is positive, it yields an upper bound on L. In normalized variables N=n/H, v=e/H define

    D(N,v)=max(2N-9v, 2N-3-6v),
    B(N,v)=min(1,v,v^2/D(N,v)) if D(N,v)>0,
           min(1,v) otherwise.

Dropping only favorable positive 1/H shifts and replacing (e-1)^2 by e^2 shows L/H<=B(N,v). For a path e=0 use L=0.

Now consider the first fork x of an offending majority branch A0 of order b>n/2 and height r=floor(d/2) from its central vertex. As in the previous proof, in odd diameter choose the central endpoint on the larger half; a median exists at a center iff every component at some center has size <=n/2. If the intersection fails, the offending component is outward, has a first fork at depth l, child height H=r-l>=1, total child mass m=b-l. There is a separate full-height branch (even case) or opposite half (odd case), so both local operations preserve diameter even at l=1.

Assume H>=2. By the nonterminal fork lemma, x has exactly two children with sizes s>=t>=H, s+t=m. Put

    sigma=s/H, tau=t/H, v_s=sigma-1, v_t=tau-1,
    N=n/H, M=sigma+tau, epsilon=1/H.

Each packet is an actual rooted branch. After adding its new root in the expansion, every extra vertex outside a chosen full path shares at least H-L ancestors with that path. Hence A/H^2 >= v(1-B(N,v)) for either child. By (2) we must have

    2 sigma tau + 2 max(v_s(1-B(N,v_s)), v_t(1-B(N,v_t)))
      + 2 epsilon <= N-1.                              (4)

Further, when s>t, use the larger child's first fork in the sibling transfer: its smallest child mass is at most (e_s+K_s)/2, so 2(s-t)<=s-H+K_s. Thus

    sigma-2 tau+1 <= K_s/H <= epsilon+B(N,v_s).          (5)

When s=t the left side is <=0, so (5) holds trivially. Eliminate epsilon using (4) and (5), and its bound epsilon<=1/2. With

    E=max(0,sigma-2 tau+1-B(N,v_s)),

necessary conditions include E<=1/2 and

    2 sigma tau + 2 max(v_s(1-B(N,v_s)), v_t(1-B(N,v_t)))
      + 2 E <= N-1.                                    (6)

This couples the potential gained from long stems to the original sibling exchange, not just the coarse 2:1 size bound.

## 3. Compact exact exclusion

Suppose n>=11r/2. With c=7/22=1/2-2/11 we have

    N>=11/2, M=(b-l)/H > 1+cN,
    1<=tau<=sigma<=2tau.

The coarse bound 2 sigma tau>=4M^2/9 and (4) imply 4(1+cN)^2/9<N-1. At N=14 the left minus right is 27/121, and its derivative is 197/363 and increasing. Hence N<14. Also sigma^2<=2 sigma tau<=N-1<13, and 2 tau^2<=2 sigma tau<13, so sigma<4, tau<3. All possible parameters lie in the closed rational box

    [11/2,14] x [1,4] x [1,3]  (N,sigma,tau).

The attached [standard-library exact verifier](../sims/binary_compression_threshold_agent49.py) exhausts this *continuous* box, not sampled integer points. Each box has rational endpoints (nl,nu), (sl,su), (tl,tu). It can be rejected by:

1. su+tu<1+c nl (mass), su<tl or sl>2tu (order/ratio);
2. 2sl tl>nu-1 (base expansion);
3. for v_i in [s_l-1,s_u-1] or [t_l-1,t_u-1], compute the upper bound U_i on B by taking v_hi and N_lo in the formula above, including the positive-denominator test. This is valid because the denominator lower bound D_lo is <=D(N,v), and the numerator upper bound v_hi^2 is >=v^2;
4. E_lo=max(0,sl-2tu+1-U_s)>1/2 (sibling);
5. A_lo=max((sl-1)(1-U_s),(tl-1)(1-U_t)); reject if 2sl tl+2A_lo+2E_lo>nu-1, by (6).

Every test is a strict necessary-condition contradiction using exact fractions. If none applies, bisect the largest scaled coordinate interval into two closed halves, including the shared midpoint. The supplied run exhausts all 3,531 nodes with 1,766 rejected leaves, no unresolved box, maximum depth 32. Counts: 587 mass, 225 ratio, 19 expansion, 3 sibling, 932 coupled stem. The code asserts the same counts, so the finite computation is entirely reproducible. No floating point, numerical optimization, empirical sampling or unbounded search enters the proof.

For H=1 the fork consists of m leaf children, and the 1/3–2/3 partition gives 2st>=4m^2/9. As above m>1+cn. But (2) requires 2st<=n-3, whereas

    4(1+cn)^2/9-n+3 = (49/1089)n^2-(71/99)n+31/9 > 0

for every real n (positive leading coefficient, discriminant -115/1089). This excludes the terminal fork. Small diameters d<=3 are immediate. Thus there is no offending majority for either diameter parity, proving the theorem.

## 4. Scope and reproducibility

Run `python3 problems/wiener-center-median/sims/binary_compression_threshold_agent49.py` from repository root. Actual local run: PASS 3531 nodes, depth 32. The earlier exact DP through n=2200 together with this theorem covers all orders for d<=801 (r<=400). The unresolved region now has d>=802, n>=2201 and n<5.5 floor(d/2), minus existing few-fork and sparse exclusions. This remains a partial theorem; no verified original count increment, no independent review or comprehensive external priority assertion.
