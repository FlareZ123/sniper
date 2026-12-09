# A local fork compression theorem and a sharper center–median threshold

Agent 49, 5 December 2026. **Analytic partial theorem; independent mathematical review and scoped external priority pending.** No original-problem count increment.

## Result

For every Wiener-index-maximizing tree of order n and diameter d, if r=floor(d/2) and n >= 29r/4, its center and median intersect. The earlier threshold (9+3sqrt(5))r/2 was established by [Agent41](linear-threshold-agent41.md). Together with the existing exact n<=2200 certificate, the new bound settles every order for d<=599 (r<=299). The new local compression inequality is applicable to arbitrary peripheral rooted subtrees of extremizers. The full [Pandey–Ravi Conjecture 3.10](https://arxiv.org/html/2605.24855v1) remains open.

## 1. Setup and two exact local operations

Put f(z)=z(n-z). The Wiener sum is the sum of f(component order) over the edge cuts. Throughout intermediate size changes we use the *fixed original n* in f; intermediate scores are only bookkeeping, and all compared initial/final trees have order n.

All leaves of an extremizer are peripheral. Indeed, if a nonperipheral leaf has bare pendant path of p vertices up to but excluding its first branching vertex, move that path one edge into a smallest other component of order a. There are at least two other components, so 2a<=n-p-1; the gain is p(n-p-2a)>0. A diameter path survives, and all former distances from the moved path to the rest were <=d-1, so diameter does not increase. Thus for even diameter 2r root at its center, and for odd diameter 2r+1 root each half at its central endpoint; every leaf lies at depth r from the corresponding root.

For an outward rooted branch, its height H counts vertices on any full root-to-leaf path, including the branch root. All leaves have the same depth. Outward siblings of an extremizer have size ratio strictly less than 2: if one has size a>=2a', transfer a smallest child subtree of order u<a/2 at its first fork (distance k from the common parent) to a vertex at equal depth in the smaller branch. The smaller branch has sufficient height; both retain full-height leaves. Along the k modified cut pairs the gain is at least 2uk(a-a'-u)>0. This is Agent41's sibling ratio lemma. Consequently any fork's child set can be partitioned into packets with masses s>=t>=m/3, s<=2m/3, m=s+t: the largest child is <2m/3, so use one child of mass >=m/3 if available, otherwise accumulate whole children to that threshold.

**Compression operation.** At any outward fork in a peripheral rooted branch, take two child subtrees of sizes p,q and identical height K. Identify their roots into one child root (attach all former children; if K=1 identify the two leaves). The exact local cut-score loss is

    f(p)+f(q)-f(p+q-1)=n-1+2(p-1)(q-1).

The merged branch has order a=p+q-1 and height K. Duplicate a leaf of the merged branch, attaching the new leaf to the same parent (for K=1 restore the deleted child of the fork). This restores the order and all peripheral heights; ancestor cuts above the fork cancel. A diameter path survives, since every original central branch retains a full-height leaf. On the K-1 cuts along the old path to the leaf parent the old subtree sizes are at most a-j+1 for j=1,...,K-1. Thus the local addition gain is at least

    f(1) + sum_{j=1}^{K-1} [f(a-j+2)-f(a-j+1)]
      = K(n-K)-2(K-1)(p+q-K).

Extremality gives the necessary inequality

    (K-1)(n-K-1) <= 2(p-1)(q-1)+2(K-1)(p+q-K).        (1)

In particular, for a rooted branch of height H and order H+e, e>=1, let L be the length of its initial unary stem including the first fork and K=H-L the common child height. Its total child mass is K+e, so K<=e. Apply (1) to any two children and bound p+q<=K+e and 2(p-1)(q-1)<=(K+e-2)^2/2<=2(e-1)^2. If n>3e+1,

    K-1 <= 2(e-1)^2/(n-3e-1).                           (2)

Thus a small-excess branch in an extremizer cannot spend most of its excess on an early split into long paths. This stem bound is stronger than the purely feasibility bound K<=e.

**Expansion operation.** At a fork x with height H remaining *below* x, partition its children into packets of sizes s,t. Add a sibling of x under x's parent and move the t packet to it. The two new branches have orders s+1,t+1, full height h=H+1. The local score gain before restoring order is

    f(s+1)+f(t+1)-f(s+t+1)=n-1+2st.

Now delete any leaf from the branch of size t+1. The other packet remains full-height and all other original central branches remain intact, so diameter remains d, even if the deleted packet branch acquires nonperipheral leaves. All ancestor cuts above x's parent have the original orders after the deletion. For the chosen root-to-leaf path let q_j be its successive subtree orders, j=1,...,h, and A=sum_j q_j-h(h+1)/2>=0. Its exact loss is h(n-h)-2A. Consequently every such packet split in an extremizer satisfies

    2st+2A <= H(n-H-2).                                 (3)

If H<=t<2H, the packet is necessarily exactly one original child subtree of height H and order t=H+e. Its initial unary stem has length H-K for K as in (2), and after adjoining the new root the path shares at least H+1-K vertices with all other vertices of that branch. Each of the e extra off-path vertices contributes at least H+1-K to A (sum of shared ancestors). For e=0 use A=0. For e>=1, (2) yields

    A >= H e - 2e(e-1)^2/(n-3e-1).                      (4)

No computational assumption enters (1)–(4).

## 2. Contradiction for n>=29r/4

The median criterion is that every component after deleting a median has order <=n/2. For even d choose the unique center c; for odd d choose the central endpoint in the larger half (if equal both are medians). A failure of center–median intersection entails an outward branch A0 of order b>n/2 and height r from c. The opposite half in the odd case cannot be the offending component. There is another full-height central branch in the even case, or a full-height branch in the opposite half in the odd case. A0 is not a path. Let its first fork be at depth l, with H=r-l>=1 and total child mass m=b-l. Partition as above. The expansion at this fork is legal even when l=1.

Normalize

    N=n/H, M=m/H, tau=t/H, v=tau-1, c0=21/58.

Here N>=29/4, M>1+c0 N (since r<=4n/29), and M/3<=tau<=M/2. Also tau>=1. If tau<2 then e<=H-1, so n-3e-1>=n-H-2e>0. From (4),

    A/H^2 >= v - 2v^3/(N-1-2v).

For tau>=2 use A>=0. We will show 2st+2A>H(n-H), contradicting the weaker form of (3).

For 1<=tau<2 the relevant lower bound divided by H^2 is

    F=2 tau(M-tau) + 2v - 4v^3/(N-1-2v).

It is concave as a function of tau: the first term is a strictly concave quadratic and v^3/(N-1-2v) is convex for v>=0 and positive denominator (differentiate twice, or expand the convergent geometric series). For tau>=2 the lower bound is the concave quadratic 2 tau(M-tau). The extra term of F is nonnegative on [1,2], since N-3>=17/4. It suffices to check the endpoints tau=M/3, M/2, and the kink tau=2 when present; the left limit at 2 is at least the value of the quadratic there.

Write M0=1+c0 N>=29/8. At tau=M/2 the quadratic M^2/2 already exceeds N-1: at N=29/4, M0=29/8, it does, and the derivative of M0^2/2-N+1 is c0 M0-1>0. At tau=2 (4<=M<=6), 4(M-2)-(N-1)>=(4c0-1)N-3>=1/4>0. If M>=6, then at tau=M/3 the quadratic 4M^2/9 exceeds N-1 since N<(M-1)/c0, and 4M^2/9-(M-1)/c0+1 is positive at M=6 and increasing thereafter.

It remains M0<=M<=6 and tau=M/3<2. The lower bound is

    G(N,M)=4M^2/9 +2(M/3-1) -4(M/3-1)^3/(N-1-2(M/3-1)).

Let v=M/3-1. Since 0<=v<=1 and denominator D>=17/4,

    partial_M G = 8M/9+2/3 -(4/3)(3v^2/D+2v^3/D^2)
      >= 35/9 - 944/867 > 0.

Also partial_N G >=0. Along M0=1+c0 N the derivative of G(N,M0)-N+1 is at least

    c0(35/9-944/867)-1 = 695/50286 >0.

At N=29/4, M0=29/8, v=5/24 and D=35/6, the exact difference G(N,M0)-(N-1) is 1/1344>0. This proves all endpoints and hence the contradiction for every real parameter allowed above. The argument includes all maximizers and both diameter parities (d<=3 are immediate). QED.

## 3. Reproduction and scope

[Exact rational diagnostic](../sims/fork_compression_agent49.py) checks the scalar constants, 100000 seeded integer parameter choices and 10000 cut identities. Local Python standard-library execution: PASS. The continuous endpoint/derivative argument, not the sampled checks, proves the theorem.

The distinction from Agent41's simultaneous whole-prefix split is a single local expansion with ancestor cuts exactly canceled by a single deletion, plus the independent merge-and-regrow operation (1), which forces a much longer initial stem for the smaller packet. The simpler stem estimate K<=e alone already implies the intermediate threshold 3sqrt(6)r; (2) improves it to 29r/4. The unrestricted original remains open; possible exceptions now have d>=600, n>=2201 and n<7.25 floor(d/2), subject to prior sparse and few-fork exclusions. The prior Schubr and Cambie–Jooken–Nadjafi-Arani work is credited in the [dossier](../README.md); the new local argument is self-contained, but comprehensive external priority and independent review remain pending.
