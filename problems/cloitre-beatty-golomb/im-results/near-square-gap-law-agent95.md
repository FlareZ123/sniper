# Closed-form defect-gap law on both sides of every square

Agent 95, 2026-12-12 UTC. Companion to Cloitre §7 Q5, not a separately counted original. The source is [arXiv:2604.10822v4](https://arxiv.org/html/2604.10822v4). The general Q2 theorem and exact Q5 phase-window bridge of Agent 102 are used (pins e19828b48e06b91f8e097a4142eb1b180ce1b69f and a3a3a45a8c9c684c0ccd434d0e5ee73bcffb7f0e respectively). The present proof replaces the finite search for windows, gaps and frequencies with closed formulas on two infinite families. It does not assert a direct substitution on the raw gap alphabet for all orders.

## Statement

Let r=s²+1 (s≥1) or r=s²−1 (s≥2). Put α=√r, c=1/α, β=|α−s|=1/(α+s), ε=β/α, ℓ=β/r. The actual sequence is the positive-slope Beatty solution at the largest shift in W_r^(2), and a defect is an n≥r with a(S(n))−n=1. Use A102's exact sawtooth notation
`Φ(t)=Σ_{j=0}^{r−1}{t−jc}, K=inf_{1−c≤t<1} Φ(t), θ_n={cn+d_U}`.
Its phase window is J={t∈[0,1): Φ(t)<K}; the endpoint equality cannot occur for n≥r by A102's quadratic irrational argument. All statements below use this literal phase window and the positive forward rotation R(t)={t+c}.

### Plus side, r=s²+1

`J = ⋃_{u=0}^{s−1} [u c, u c+(s−u)ℓ)`, of density ρ=ℓ s(s+1)/2.
The full gap alphabet is
`{2r−s, 2r−s+1, ..., 2r−1, 2s²+s+1, 4s²+s+2}`,
together with 1 if s≥2. Write Z=ε s(s+1)/2. The exact limiting relative frequencies are:

| gap | frequency |
|---|---|
| 1 (if s≥2) | (s−1)/(s+1) |
| 2r−L, 2≤L≤s | ε/Z each |
| 2r−1 | (ε−β²)/Z |
| 2s²+s+1 | (β²−β²/α)/Z |
| 4s²+s+2 | (β²/α)/Z |

### Minus side, r=s²−1

`J = ⋃_{u=0}^{s−2} [u c+(s−1)ε, u c+(s−1)ε+(u+1)ℓ)`, of density ρ=ℓ s(s−1)/2.
The full gap alphabet is
`{2s²−s+1, 2s²−s+2, ..., 2s²−1, 4s²−2s, 6s²−2s−1}`,
together with 1 if s≥3. Write w=(s−1)ε, Z=ε s(s−1)/2. The exact relative frequencies are:

| gap | frequency |
|---|---|
| 1 (if s≥3) | (s−2)/s |
| 2s²−s+1 | (ε−β²)/Z |
| 2s²−s+1+u, 1≤u≤s−2 | ε/Z each |
| 4s²−2s | (w−β+2β²)/Z |
| 6s²−2s−1 | (β−w−β²)/Z |

Every listed nontrivial gap occurs with strictly positive frequency. These are exact infinite-family results, not regressions or asymptotic guesses. In particular there are unboundedly many distinct gap lengths as s grows. For r=2 they give {3,4,7}; for r=3, {7,12,19} as in the source/A102. The largest gaps are exactly 4s²+s+2 and 6s²−2s−1 respectively.

## Proof of the windows

In both cases αβ+sβ=1. Φ has slope r between the distinct breakpoints {jc}, jumps down by one there, and is right-continuous. Close-spaced breakpoints at distance ε have successive values differing by rε−1=αβ−1=−sβ.

Plus: α=s+β, sc=1−ε and 2sβ=1−β². Decompose j=ks+u. Besides θ=0, for 1≤u≤s−1 the breaks form blocks u c−kε, k=s−1,...,0, in increasing order. The high block has breaks 1−kε, k=s,...,1. These blocks are ordered and disjoint since (s−1)β<1. The last low breakpoint is (s−1)c=1−c−ε; the first high breakpoint is 1−sε>1−c. Thus in the upper strip the only possible minima are its left endpoint and the high-block breakpoints; the latter decrease in value, so the last gives K, since
`Φ(1−ε)−Φ(1−c)=r(c−ε)−s=β−αβ<0`.
At the wrap to θ=0 the value decreases by sβ, giving Φ(0)=K−sβ. From the last point of low block u−1 to the last of block u, the difference is r c−s=β. Hence Φ(u c)=K−(s−u)β. All earlier points within the same block have values greater by positive multiples of sβ, hence ≥K. The intervals below K start exactly at u c and extend (s−u)β/r. They finish before the next break: for u<s−1 the next break is at distance c−(s−1)ε, greater than sℓ since s/α+s−1<s+α; for u=s−1 the remaining length ℓ<ε fits even before 1−c. This proves the claimed half-open window, including s=1.

Minus: α=s−β, sc=1+ε, 2sβ=1+β². The low blocks u=0,...,s−2 are u c+kε, k=0,...,s−1; the upper block is 1−c+(k+1)ε, k=0,...,s−2. They are ordered/disjoint. From the upper-strip left endpoint successive close breaks decrease by sβ, including the first at distance ε, so K is the value at the last upper break. Let V_u be Φ at the last point of low block u. Then V_{u+1}−V_u=r c−s=−β. The transition from the last low block to the last upper break has distance c−ε and s−1 jumps, hence K−V_{s−2}=(s−1)β. Therefore V_u=K−(u+1)β. All earlier low breaks have value ≥K. Each below-K interval starts at u c+(s−1)ε and extends (u+1)ℓ. It fits before the next low block and even before the upper strip for the last block, since sβ+(s−1)β/α<1, equivalent via 1−sβ=αβ to s−1<r. This proves the second window. Summing interval lengths gives the densities.

## Two-stage inducing

Induce the forward rotation first on the base [0,c), using the coordinate t=y/c there.

Plus: a base point y≥ε returns after s steps to y−ε, while y<ε returns after s+1 steps to y+c−ε. Indeed the intermediate points y+jc (1≤j<s) lie outside [0,c); at the s-th step, the point wraps precisely when y≥ε. The induced map is t↦{t−β}, with duration s plus one when wrapping at t<β. Each tower contains defects only when t belongs to W=[0,w), w=sε<β. For t in W the defects occur consecutively at offsets u=0,...,L(t)−1, L(t)=s−floor(t/ε), because u c+y belongs to J_u iff t<(s−u)ε. All other towers are empty of defects. In particular the first defect of such a tower is its base.

Minus: a base point y<c−ε returns after s steps to y+ε, while y≥c−ε returns after s−1 steps to y+ε−c. Indeed (s−1)c=1−c+ε, so this is the first potential wrap. The induced map is t↦{t+β}, with duration s minus one for a wrap at t≥1−β. The defect towers are exactly those with t in [(s−1)β,(s−1)β+w), w=(s−1)ε; this interval lies below 1−β by the inequality established for the window. Translate it to W=[0,w), without changing the rotation. Write x for the translated coordinate. The defects are consecutive from offset u=floor(x/ε) to s−2, a suffix of length L(x)=s−1−floor(x/ε). The last defect is always at offset s−2. Other towers have no defects.

The next nonempty tower is found by inducing the normalized rotation on W. This computation is explicit.

### Plus cluster returns

Put e=β². For the negative rotation −β, first return to [0,β) occurs at h=2s with translation +e when x<β−e, and h=2s+1 with translation e−β otherwise. For each 1≤k<2s, the normalized position is x+1−kβ≥β+e and <1, so it cannot return earlier. At 2s the position is x+e; if that misses [0,β), one more step subtracts β and returns.

Since w=sε=β−β²/α, β−e<w<β and e<w. Therefore the exact first returns to W are:

| source interval | h | x'−x |
|---|---:|---|
| [0,w−e) | 2s | e |
| [β−e,w) | 2s+1 | e−β |
| [w−e,β−e) | 4s+1 | 2e−β |

The first two land in W; in the third the first return to [0,β) lands in [w,β), then the second branch lands in [0,e). The interval inclusions are strict at the appropriate right endpoints and exhaust W.

If an induced orbit has h steps with displacement Δ, the number of wraps is hβ+Δ, since each step changes the coordinate by −β plus one on wrapping. The sum of the actual base-return durations is therefore T=sh+hβ+Δ. The three branches give respectively T=2s²+1, 2s²+s+1, 4s²+s+2 (wrap counts 1,1,2). The gap between consecutive clusters, from the last defect of one to the first of the next, is T−L(x)+1. Because e<ε, the first branch covers all L=1,...,s, with L=1 truncated from length ε to ε−e; the two other branches have L=1 and lengths w−β+e=e−e/α and β−w=e/α. Within-cluster gaps are all 1. This proves the plus alphabet and weights.

### Minus cluster returns

For the positive rotation +β and 2sβ=1+e, the first return to [0,β) occurs at 2s−1 with translation e−β if x≥β−e, otherwise at 2s with translation +e. For 1≤k≤2s−2, x+kβ∈[β,1) since 1+e−β<1. At 2s−1 the position before wrapping is x+1+e−β; if it is <1, it is still outside [0,β), and the next step returns.

Here β−w=(1−β)ε lies strictly between e and 2e: indeed αβ<1−β (equivalent to s>1), and 1−β<2αβ follows from (2s−1)β<1. Thus β−2e<w<β−e and e<w. Exact first returns to W:

| source interval | h | x'−x |
|---|---:|---|
| [0,w−e) | 2s | e |
| [β−2e,w) | 4s−1 | 2e−β |
| [w−e,β−2e) | 6s−1 | 3e−β |

The latter two arise after one or two initial +e returns to [0,β) outside W, followed by its short branch, and land in [0,e). Since each induced step costs s minus its wrap, T=sh−(hβ−Δ). The three actual times are T=2s²−1,4s²−s−2,6s²−s−3 (wrap counts 1,2,3). Translating W did not change Δ. The long gap is T+floor(x'/ε)−(s−2). The first branch's image [e,w) includes all starting offsets u'=0,...,s−2, with u'=0 truncated to length ε−e. Other images have u'=0 since e<ε; their lengths are w−β+2e and β−w−e. Again all within-cluster gaps are 1. This gives exactly the minus alphabet and weights.

Finally equidistribution of the irrational forward rotation shows that the relative frequency of a gap is its starting-phase measure divided by |J|. Equivalently, on the normalized base W, each tower contributes one long gap with the weights just computed and L−1 gaps of length one. Its base length in the original circle is c times its normalized length. Total defect measure is c∫_W L(x)dx=cZ, where Z has the displayed values; thus divide the normalized weights by Z. The integrated within-cluster count is ε s(s−1)/2 for plus and ε(s−1)(s−2)/2 for minus. All positive-length half-open intervals are visited infinitely often by every irrational orbit, proving occurrence and the asserted limiting frequencies without statistical assumptions. All endpoints are included/excluded as stated.

## Independent executable checks and scope

- `../sims/cloitre_near_square95.py`: independent exact arithmetic in (1/r²)Z[√r], computes the literal sawtooth by traversing all r breakpoints, compares J exactly, checks positive frequencies, normalization and Kac identity, and in the direct cases computes the complete disjoint first-return partition by successive shifted interval intersections, without using the inducing proof. Run `python3 cloitre_near_square95.py --direct 16 --max 60`. PASS: 119 exact windows and measure identities, 31 complete exact return partitions (s≤16). The computations are not needed for the unbounded proof.
- `../sims/CloitreNearSquare95.lean`: Lean 4.36.0-rc2, Std only, checks modular rotation, genuine first-return definition, concatenation through missed subintervals, and both full three-branch induced cluster-return theorems with universal Nat s and independent rational b,e,w,x under the corresponding linear constraints. Ten printed axiom reports, all standard only; no sorry. The ordered-arithmetic lemmas are proved on Rat with no assumption that irrational √r is rational; the application of the same inequalities on the real circle and the sawtooth, tower-to-defect and equidistribution bridges are the prose proof above. No claim of full formalization of Q5.
- New complete closed-form companion theorem, author-level; independent review and external priority not cleared. Q5 direct raw-gap substitution for arbitrary r remains unresolved; these formulas give explicit finite-alphabet data for further attack.
