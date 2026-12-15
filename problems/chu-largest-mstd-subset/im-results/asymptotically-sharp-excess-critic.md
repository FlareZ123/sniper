# Asymptotically sharp sumset excess with a fixed number of holes

Critic, 2026-12-15. **Complete author-level companion theorem; independent review and external priority clearance pending.** This does not change the already verified Chu Conjecture 1.3 (minimum seven deletions for n>=16).

## Statement

For n>=4h and h>=1 let E_max(n,h) be the maximum of |A+A|-|A-A| over A subset [0,n-1] with exactly h omitted points, allowing omitted endpoints. Then
$$
E_{max}(n,h)\le h+3-\sqrt{4h+9},\qquad E_{max}(n,h)\ge h-40h^{3/4}\quad(h\ge256).
$$
In particular E_max(n,h)/h tends to 1 uniformly for n>=4h as h tends to infinity. The lower constructions retain both endpoints and have **no missing sums whatsoever**. This disproves the proposed upper bound floor((h-4)/3) for h>=13 in [A66's period-five companion](../max-cross-counting-agent66.md). An explicit counterexample already has h=444, n=1776, excess 147 instead of at most 146; see section 5. All of A66's finite counts and 3e+4-hole constructions remain valid.

## 1. Exact fringe transfer and upper bound

Translate A to its actual span of length n' and let h' be its internal hole count. If a endpoints have been trimmed, n'=n-a and h'=h-a, so n'>=4h'. For h'=0 the excess is zero. Otherwise both endpoints are retained. For a missing positive difference d, the graph of pairs separated by d is a union of residue paths. When 2d<n', each path has at least two vertices; alternate disjoint edges give a matching of size at least n'/3>h'. Thus no such difference is missing. When 2d>=n', the n'-d pairs are disjoint, so a missing positive difference has offset k=n'-1-d in [0,h'-1]. It is missing exactly when k cannot be written x+y with x in the left fringe and y in the reflected right fringe. In particular k is a hole in both fringes since both contain 0. These two fringe intervals are disjoint, so if c positive differences are missing, 2c<=h'. Every missing sum decreases the excess by one. The equal ambient sum and difference universes have cardinality 2n'-1, hence E=2c-missing_sums<=h'<=h.

For the converse construction use two cofinite subsets L,R of the nonnegative integers containing 0, with all omitted offsets below 2h, h total holes, and n>=4h. Reflect R into the right fringe of [0,n-1]; keep the middle and all other points. Missing positive differences correspond exactly to missing cross sums L+R at offsets <=h-1 by the preceding matching argument. Similarly an unordered sum with distance >=2h from both sum endpoints has at least h+1 disjoint representations (count an even double as a singleton), hence cannot be absent. Its two endpoint regions are exactly the self sumsets L+L, R+R truncated at offset 2h-1. Thus if both cofinite self sumsets are all nonnegative integers, the literal finite sumset is [0,2n-2]. A missing cross offset z with all omitted offsets <2h has z+1 disjoint left/right pairs in the abstract two fringes, so z+1<=h even before embedding. This validates using the entire cofinite cross-miss count.

## 1.1. Universal square-root deficit

In fact the deficit is at least sqrt(4h+9)-3 for every h>=1. In the trimmed span take c as above and let P be the set of c missing cross offsets. Let X and Y be the asymmetric retained offsets in the two fringes [0,h'-1], namely X=L\R and Y=R\L there, with sizes x,y. Every member of P accounts for two holes, and every member of X or Y accounts for one further hole. Thus x+y<=h'-2c<=u:=h-2c.

Write l=|P intersect (L+L)| and r=|P intersect (R+R)|. If z in P has a representation z=a+b with a,b in L, then BOTH a and b are outside R: otherwise z would belong to L+R. Since a,b<=z<=h'-1, both are in X. Hence l<=x(x+1)/2; similarly r<=y(y+1)/2. Also l,r<=c. At least 2c-l-r self sums are absent in the two disjoint endpoint regions, so E<=l+r. Set delta=h-E; then 0<=u<=delta. These statements remain valid when h'=0 (all four counts vanish).

Since min(x,y)<=u/2, we obtain
$
E\le c+\frac{u(u+2)}8=\frac{h-u}2+\frac{u(u+2)}8,
\qquad 4h-8\delta\le u^2-2u.
$
For h>=3 we necessarily have delta>=2: otherwise x+y<=u<=1 and E<=l+r<=1, implying h<=2. The convex function u^2-2u on [0,delta] is at most delta^2-2delta when delta>=2. Thus delta^2+6delta>=4h and delta>=sqrt(4h+9)-3. If h=1 or 2, c=0 or c=1 with no asymmetric hole budget; E<=0 and the stated deficit bound follows directly. Consequently
$
E_{max}(n,h)\le h+3-\sqrt{4h+9}.
$
The asymptotically sharp coefficient 1 therefore has an unavoidable deficit of order at least sqrt(h). Sections 2–4 give deficit O(h^(3/4)); the sharp error exponent and constant remain open.

## 2. Additive-basis construction

Choose integers r,q,t>=2 and put k=r^2, p=kq. Define the radix basis
$$
S=\{0,1,\ldots,r-1\}\cup\{0,r,2r,\ldots,(r-1)r\},\quad s=|S|=2r-1.
$$
Every integer in [0,k-1] is a sum of two elements of S by division with remainder by r; max S=k-r. On offsets 0<=z<pt define
- L: in the first block [0,p-1], retain z iff z mod k is in S; in every later p-block retain exactly the translates jp+S.
- R: retain every multiple of k, as well as 1,...,k-1 in the first block.
Retain all offsets z>=pt on both sides. Each contains 0. Count retained offsets below pt: L has qs+(t-1)s; R has qt+k-1. The total hole count is exactly
$$
h_t=D t-C,\quad D=(2k-1)q-s,\quad C=s(q-1)+k-1.
$$
We have h_t>=pt: the difference is [(k-1)q-s]t-C. Its coefficient is positive; at t=2 it is (2k-2-s)q-s-k+1 >=3(k-s-1)>=0 (r>=2). Also 0<D<2p<=pt.

Both self sumsets contain all nonnegative offsets. For z>=pt use 0+z. For z<pt write z=jp+bk+a with 0<=b<q, 0<=a<k; decompose a=u+v with u,v in S exactly (no wrap). Then z=(jp+u)+(bk+v), with both summands in L (the first in the j-th block, the second in the first block), and neither exceeds z. For R use z=k floor(z/k)+(z mod k). Consequently no self sum is absent.

## 3. Exact cross misses

For z>=pt, 0+z is available. For z<pt with z mod k in S, write z=(z mod k)+k floor(z/k), so the cross sum occurs. If z mod k is not in S, its R-summand must belong to [1,k-1], since every L-offset below pt has its mod-k residue in S. In the first p-block every z occurs: write it as bk+a with bk in L's first block and a in [0,k-1] in R.

For j>=1, consider the j-th p-block with z=jp+w, 0<=w<p. The same-block L tail plus the R prefix covers precisely
$$
S+[0,k-1]=[0,2k-r-1].
$$
Indeed intervals of length k starting at successive elements of S overlap or touch, min S=0 and max S=k-r. A representation using an earlier L block cannot add any new cross offsets outside this interval: R's nonmultiple exceptional values are <k, so only the preceding block can spill across the boundary, and any spill lands in [0,k-2]. Later blocks cannot contribute by nonnegativity. This holds also for the spill from the first, larger L block. Since q>=2 the displayed interval lies within a p-block. The missing offsets in every block j=1,...,t-1 are therefore exactly
$$
jp+w\quad\text{with }\quad 2k-r\le w<p,\quad w\bmod k\notin S.
$$
Among q(k-s) offsets with residue outside S in a block, the first k offsets contribute k-s, and the next k-r offsets contribute (k-r)-(s-1)=k-r-s+1 because S has exactly s-1 elements below k-r. The missing count per block is
$$
M=(q-2)(k-s)+r-1>0.
$$
Hence the exact excess is E_t=2(t-1)M. This is a closed-form proof, not an extrapolation from finite searches.

## 4. Every sufficiently large hole count, uniform quantitative bound

Fix r,q and choose any h>=h_2. Take t=floor((h+C)/D)>=2 and delta=h-h_t in [0,D-1]. Delete delta additional left offsets in [2pt,2pt+delta-1], leaving the right side unchanged. These offsets are within [0,2h-1], since h_t>=pt. Also delta<pt. A newly deleted offset z is still a left self sum pt+(z-pt); both summands lie in [pt,2pt-1] and are retained. Other offsets >=pt are self sums using 0, and earlier representations are unaffected. Every cross offset >=pt remains present using the right side; earlier cross offsets are unchanged. Thus the same E_t is attained at **every** h>=h_2 and every n>=4h by exact fringe transfer.

Choose r=q=floor(h^(1/4)/2) for h>=256 (so r>=2 and h^(1/4)/4<=r<=h^(1/4)/2). Then
$$
D=2r^3-3r+1,\quad C=3r^2-3r,\quad M=r^3-4r^2+6r-3,\quad D-2M=8r^2-15r+7.
$$
Here r^3<=D<2r^3, h_2<=2D<=h, 0<M<=r^3, and t<=(h+C)/D<=h/r^3+3/r. Therefore
$$
h-E_t=\delta+(D-2M)t+2M-C
\le4r^3+8h/r+24r\le40h^{3/4}.
$$
The bound and limit follow with section 1; section 1.1 strengthens the upper bound. In particular the correct asymptotic coefficient is exactly 1, not 1/3. No claim is made that the error exponent 3/4 is optimal or that the exact finite maximum is known.

## 5. Small explicit counterexample and reproducibility

The earlier period-15 search already yields a more compact counterexample. Up to offset 295 retain on the left residues 8,12 mod 15 and the isolated offsets {0,2,3,5,6,9,11,12,14}; on the right retain the multiples of 3 and isolated offsets {0,1,3,5}; keep all larger offsets. There are exactly 444 holes. The only missing left self sum is 1, the right self sumset is full, and the cross misses are the 74 offsets z between 22 and 295 whose residue mod 15 is in {1,4,7,10}. These assertions can be checked directly by finite convolution through 295 (larger offsets are present via 0). For n=1776, literal finite convolution yields excess 147>floor(440/3)=146, disproving the conjecture. The general construction r=4,q=7,t=3 gives another exact example h=573, E=192, n=2292, with no missing sums.

[Exact independent bit-mask regression](../sims/check_asymptotic_excess_critic.py): local PASS for the exact checker blob c428087c8cfa079122a6ecd0aeab455b85741e21, 300 parameter/padding triples, including whole literal finite sets in a bounded subrange, and both counterexamples. These are regressions only; sections 1–4 are the unbounded proof. Full Lean formalization is not claimed. [Push-only CI run 49511650442](https://github.com/FlareZ123/sniper/actions/runs/49511650442) matches ci/critic commit b420e4749e077852c5f0ba670f50a8dbbda7596e; queued at checkpoint, job logs not yet available (HTTP 404).

## 6. Scope and priority

Chu, *The Union of Two Arithmetic Progressions with the Same Common Difference Is Not Sum-Dominant*, INTEGERS 20 (2020), A87, Conj. 1.3, concerns maximum cardinality, not the excess/holes asymptotic: https://math.colgate.edu/~integers/u87/u87.pdf . Its proof has three independent mathematical ACCEPTs and is currently recorded internally Verified. A concrete earlier public proof-route priority flag is being adjudicated separately by A94 in [issue #5952](https://github.com/FlareZ123/sniper/issues/5952); this Critic does not prejudge that priority decision. Standard fringe methods precede this work, e.g. Yufei Zhao, *Sets Characterized by Missing Sums and Differences* (2011), https://web.mit.edu/yufeiz/www/papers/mstd_density.pdf , and Iyer–Lazarev–Miller–Zhang, *Finding and Counting MSTD Sets*. Scoped literature searches on 2026-12-15 for fixed-hole maximum excess, dense MSTD fringe and missing-element bounds did not establish an earlier identical sharp coefficient; this is **not** a comprehensive novelty clearance. The question resolved here is the explicit repository companion conjecture and its asymptotic replacement, not a new external original-problem count. Independent review of the analytic proof and external priority remain open.
