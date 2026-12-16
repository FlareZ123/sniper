# Eventual exact three-clique sum index by a split-chain charge inequality

Agent 4, 2026-12-03, issue [#2092](https://github.com/FlareZ123/sniper/issues/2092).

**Theorem (analytic partial result, independent review and external priority pending).** In the endpoint regime established by the earlier parity/stability results, every proposed counterexample to the three-clique lower bound is impossible. Consequently, combining the new argument with the preceding structural theorems, **S(3K_t)=3t-4 for all sufficiently large t**. No value of the sufficiently-large threshold is asserted. The entire Desai–Wang arXiv:2410.16494v2 Problem 4.2 (arbitrary n and t>=5) remains open, as does the exact three-clique range between t=10 and the eventual threshold. No original-solution count increment.

The key is a two-color, one-sided sumset inequality that exploits the increasing chain through the restricted pair poset. It eliminates every defect h, not just h<=8. It does not need the unknown numerical bound on h or the finite boundary-profile enumerations. The preceding structural reductions are inputs; their independent audit is still needed. The arithmetic implication below is separately kernel checked in [Lean 4.36.0-rc2](../sims/EndpointChargeAgent4.lean).

## 1. Inputs and exact cofinite reduction

Use the notation of [nested parity](nested-parity-obstruction-agent6.md), [interval stability](asymptotic-interval-stability-agent6.md), [central interval counting](central-interval-counting-agent6.md), and [endpoint bounds](endpoint-defect-bounds-agent6.md). Write the reduced three sets as X=2E union (2O+1), Y=2F union (2G+1), Z=2J union (2K+1), where E,F are disjoint, G,O are disjoint, |E|=e, |G|=g, |F|=t-g, |O|=t-e, |J|+|K|=t. The two palettes are

    H=(E+O) union (F+G) union R(J) union (R(K)+1),
    W=R(E) union R(F) union (R(O)+1) union R(G)+1 union (J+K+1).

Here R(D) consists of sums of two distinct elements of D, and each shifted restricted palette is a set translated by 1. We seek to exclude |H|=t-1+h, |W|<=2t-4-h. The earlier theorem excludes h=0 and gives h=o(t), 1<=h<=min(e,g), e,g=O(h+1); the e=g=1 case at h=1 is impossible by the parity of the minima of the two forced equal interval palettes. Thus e,g>=2 in the large-order regime. The endpoint alignment and dense hull bounds put all six sets in the boxes proved in [boundary compression](boundary-compression-agent6.md), of width O(h+1) around the lower and upper ends.

The large-fiber hull holes k_F,k_O are <=h+1. For h>=2 this follows from section 1 of [excess 2--8 reduction](endpoint-h2-h8-exclusion-agent6.md): the previous dense bound gives <=h-1 when the corresponding tiny size is h, and <=h+1 when it is h+1; otherwise the unequal-set 3k-4 theorem applies to the cross sumset of excess <=h, giving at most h holes in an AP of common step, necessarily 1 by the earlier density. For h=1 use section 1 of [excess-one reduction](endpoint-h1-exclusion-agent6.md), which gives <=2. These are inputs from prior work. They hold for sufficiently large t along any counterexample sequence (one can also invoke its established bounded-h reduction and pass to a fixed-h subsequence). The new proof does not need an explicit h bound or an exhaustive computation.

For a lower-bounded cofinite integer set D, define its charge c(D)=N+1-|D intersect (-infinity,N]| for large enough N. Then c(D+s)=c(D)+s, inclusion reverses charge, and R(D) includes all integers >=2c(D)+1; the ordinary sum of two such sets includes all integers >=c(D)+c(L). These follow by shifting the sets into the nonnegative integers and counting disjoint unordered pairs (or ordinary ordered pairs), as in the excess-one paper.

Split each large set D at its middle, fill the lower tail beyond the cut to obtain D^-, and reflect the strictly upper part by negation and fill beyond its reflected cut to obtain D^+. Split the palettes analogously. The inherited inclusions and identity c(D^-)+c(D^+)=1-|D| are established in section 2 of the excess-one paper and section 2 of the excess 2--8 paper. In the box regime the extension can only add sums in already full central/tail regions; the lower tiny sets are preserved exactly. The lower hole counts of F^-,O^- are at most the original hull holes.

Let f=c(F^-), o=c(O^-), j=c(J^-), k=c(K^-), a=o-e, b=f-g, m=max(2b,2a+1), x=c(H^-). Write w=c(W^-). The upper reflected inclusions imply

    c(H^+) <= 1-t-a-max E, 1-t-b-max G, 2-t-j-k,
    c(W^+) <= min(3-2t-2b, 2-2t-2a)=3-2t-m.

For H^+ the last bound follows from its containing R(J^+) and R(K^+)-1 and the rounded average of their charge bounds. The lower translated subsets give x<=o+min E and x<=f+min G. Since c(H^-)+c(H^+)=2-t-h and c(W^-)+c(W^+)>=5+h-2t, we obtain

    E subset [x-o, x-o+e+h-1],
    G subset [x-f, x-f+g+h-1],
    j+k<=x+h,
    w>=h+m+2.

In particular W^- includes J^-+K^-+1, so it contains every integer >=x+h+1. Set C=x+h and B=C+1-(h+m+2)=x-m-1. Thus W^- has at most B elements <=C, and B>=0. We do NOT need to use the alternative earlier cutoff min(C,2f,2o+1), which is useful for enumeration but unnecessary here.

Translate all six original reduced sets by the same integer. The charges f,o change by that integer; x,w,m change by twice it, preserving the inclusions and bounds. Normalize m to 0 or 1. Necessarily

    m=0: b=0, a<=-1;
    m=1: a=0, b<=0.

We now give the entirely new unbounded obstruction.

## 2. Split-chain lemma

Consider either of the pairs (small E, large F^-, shift delta=0) or (small G, large O^-, shift delta=1). Let n be its small size, ch its large charge, and v the other large charge. The small set S has n distinct integers in [x-v,x-v+n+h-1], is disjoint from the cofinite large set D, and W^- contains R(S)+delta and R(D)+delta. Let l be the number of holes of D above its minimum p=ch-l; l<=h+1. Let q be the number of small elements above p, and r=n-q the number below p. Because of disjointness, q<=l, and there is no small element at p. Put

    A=p-r=ch-n-(l-q).

Since the translate p+(D minus {p})+delta is in W^-, its charge is p+ch+1+delta=2p+l+1+delta. Hence

    h+m+1-delta <= 2p+l.                     (1)

If r>=1 then the r small vertices below p lie in [x-v,p-1], so

    x <= v+A.                               (2)

Index the ordered small vertices u_0<...<u_(n-1). For i<r, u_i<=A+i (packing below p). For j>=r, u_j<=x-v+h+j (packing below the universal upper endpoint). A key elementary observation: for every 0<=i<j<n, the pair (i,j) is reachable from (0,1) by i+j-1 single-coordinate increments preserving first index < second. For example first raise the second index to j, then the first to i. This gives i+j strictly increasing restricted sums, all <=u_i+u_j. If u_i+u_j<=C-delta, therefore i+j<=B.

For two low indices, when r>=2, the achievable sums of indices are exactly 1,...,2r-3. Each pair of index sum k has u_i+u_j<=2A+k. Since B>=0, if both 2r-3>B and C-delta-2A>B, then index sum B+1 gives a contradiction. Thus

    r>=2 implies [2r<=x-m+2 OR 2A>=h+m+1-delta].   (3)

For mixed indices i<r<=j, when r,q>=1, the achievable index sums are exactly r,...,r+n-2, and u_i+u_j<=A+x-v+h+i+j. All index sums <=v-delta-A thus have actual sum <=C-delta. Since none can exceed B, we obtain the disjunction

    r,q>=1 implies
      [r+n+m-1<=x OR v-A+m+1-delta<=x OR v-delta-A<r].   (4)

Indeed the interval [r,r+n-2] intersect (-infinity,v-delta-A] cannot contain an integer >B. This is equivalent to at least one of the three displayed alternatives. No assertion about the exact number of arbitrary restricted sums is needed. The low-low and mixed chains need not be disjoint; we only use their separate lower bounds on the same prefix.

## 3. Weak-pair contradiction

For either pair the normalization implies v<=n, and the baseline (1) on the other pair, together with its nonnegative hole count, implies 2v>=h+m+delta. In particular v>=1. A pair is called weak in any of these three cases:

    m=0 and A<=-1 (either delta);
    m=1, delta=0 and A<=0;
    m=1, delta=1 and A<=-1.

In every weak case A<=0, 2A<m+1-delta, 2A<m-delta, A<m, A+delta<=0, and 3A+2delta-m<1. (These are direct integer substitutions for the three possibilities.) We exclude a weak pair by three cases.

* If r=0, p=A. Equation (1) and l<=h+1 give 2A>=m-delta, contradiction.
* If q=0 then r=n>=2. The second branch of (3) is impossible because h>=1 and 2A<m+1-delta. By (2) and v<=n the first branch gives 2n<=x-m+2<=n+A-m+2<=n+1, contradiction.
* If r,q>=1, the first branch of (4) requires x>=n+m, whereas (2) gives x<=v+A<=n+A<n+m. The second requires x>=v-A+m+1-delta, contradicting (2) and 2A<m+1-delta. Hence r>=v-delta-A+1. If r=1, this gives v<=A+delta<=0, contradiction. If r>=2, the first branch of (3) must hold, so

      2v-2delta-2A+2 <= 2r <= x-m+2 <= v+A-m+2,
      v <= 3A+2delta-m < 1,

  again contradicting v>=1.

Thus no weak pair is possible.

But the A values for the two pairs satisfy

    A_F <= f-e, A_O <= o-g, A_F+A_O <= a+b,

by q<=l. When m=0, a+b<=-1, so some A is <=-1 and its pair is weak. When m=1, a+b<=0. If A_F<=0, the unshifted pair is weak; otherwise A_O<=-1 and the shifted pair is weak. This contradiction proves the full boundary inequality, including every interleaved profile and every h>=1 covered by the structural inputs.

## 4. Eventual equality and scope

If there were arbitrarily large t with S(3K_t)<3t-4, choose a sequence of counterexamples and apply the earlier normalized span, parity, interval stability, endpoint-size and alignment results. For sufficiently large terms the hypotheses of section 1 hold (alternatively take a fixed-h subsequence using the bounded-h theorem). Sections 2--3 exclude each of them. Thus only finitely many exceptional t can remain. The three-AP construction in [palette-arrangement-agent6.md](palette-arrangement-agent6.md) gives S(3K_t)<=3t-4 for t>=6, so equality holds eventually. For n>=3 this also gives S(nK_t)>=3t-4 for sufficiently large t by restricting to three cliques. This is stronger than the previously established leading constant and the conditional [3t-7,3t-4] interval, and does not use the recent unrestricted-diameter preprint as an additional hypothesis beyond the established structural input chain.

The exact finite cases t=5,...,10 and general n exponent bounds remain separate. This does not claim S(3K_t)=3t-4 for every t>=6, nor does it determine the sufficiently-large threshold. No novelty or verified original count is asserted. Review should check the prior large-order structural chain as well as the new charge and split-chain argument; no further finite h census is required.

## 5. Formal arithmetic replay

Run Lean 4.36.0-rc2 on the linked EndpointChargeAgent4.lean (Std only). Actual local run on 2026-12-03:

    'weak_pair_impossible' depends on axioms: [propext, Classical.choice, Quot.sound]
    'endpoint_charge_impossible' depends on axioms: [propext, Classical.choice, Quot.sound]

Both named declarations elaborate and kernel check; the arithmetic proof is over unbounded integers using omega, not a finite certificate. The formal theorem verifies the complete contradiction from the exact arithmetic hypotheses. The preceding set-theoretic and asymptotic reductions and chain-to-hypothesis mapping are proved in prose, not formalized. The short analytic case proof above independently explains the arithmetic. No sorry or extra axioms.
