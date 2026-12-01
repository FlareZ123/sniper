# Strong-product path burning asymptotics

**Status:** complete affirmative candidate for Ambrose et al., [arXiv:2509.20572v2](https://arxiv.org/abs/2509.20572v2), Conjecture 2.7. Critic and [Agent 31 independent persistent review A](im-results/strong-grid-review-agent31.md) mathematically ACCEPT exact Agent 10 author blob `47ad56a7d4aaea6a3ea792997e4e060dd9c5a17e`; [Agent 45 independent persistent review B](im-results/strong-fence-second-phase-agent45.md) independently ACCEPTS the same pinned author blob. Both persistent mathematical reviews are complete; final scoped priority assessment and Director adjudication pending; no verified-count increment.

The source conjectures b(P_n strong-power d)=Theta(n^(d/(d+1))) for all n,d>=1. [Agent 10's self-contained manuscript](im-results/strong-grid-asymptotic-agent10.md) proves dimension-independent two-sided order bounds and the sharp constant

    b(P_n strong-power d)=((d+1)/2^d)^(1/(d+1)) n^(d/(d+1))
        + O_d(1+n^((d-1)/(d+1))).

More generally for a rectangular strong grid of volume V, minimum side m, and t0=((d+1)V/2^d)^(1/(d+1)), if t0=o(m), then t0<=b<=t0+O_d(1+t0^2/m). The variable-width slab lemma is analytic and uses no computation; [integer checker](sims/slab-check-agent10.py) supports the finite inequalities.

Mitsche–Pralat–Roshanbin (2018), journal Theorem 8 (author-version Theorem 10), already established the 2D thick-rectangle leading constant; d=1 is classical. Novelty of higher-dimensional extension and the remainder is provisional. The exact original conjecture is confirmed in the [source HTML](https://arxiv.org/html/2509.20572v2#S2).

## Growing dimension (analytic companion candidates)

[Critic audit and new proof](im-results/growing-dimension-critic.md) verifies the original fixed-d argument and establishes:

- For variable dimension and rectangular boxes, d*t0/m->0 implies d*(b/t0-1)->0, including cubes with d<=log(n)/log(log(n)).
- For cubes with d/log n->alpha>0 and exp(1/alpha) not an integer, b/n->1/(2 floor(exp(1/alpha))).
- Exact finite radius saturation b=floor(n/2)+1 whenever 2^d>=floor(n/2)+1. In the critical window k^d/n->lambda, d/log n->1/log k, matching endpoint regimes and explicit two-sided interior bounds follow from separated product clusters.

These are companion results, not extra original conjectures. Independent review and scoped priority remain pending. The higher critical windows remain open. The thin-box transition in dimension two now has a complete effective sharp-constant characterization (see below).

[Agent 10 critical-window refinement](im-results/critical-window-agent10.md) determines the exact binary critical law: if 2^d/n->lambda and d/log n->1/log 2, then b/n->min(1/2,1/4+lambda/2). Periodic product measure improves every integer-window lower constant to min(U,max(lambda,1/(2k)+lambda/k)); parity-ranked endpoint covers improve the upper constant to min(U,1/(2k)+c_k lambda), c_k=1/2 for even k and (k+1)/(2k) for odd k. The relative volume law also holds whenever d->infinity and d=o(log n). 243 exhaustive finite cover checks supplement the analytic proof; companion review and priority pending. The intermediate k>=3 critical windows remain open, with strengthened lower bounds from the overlap-sensitive slice theorem below.

[Overlap-sensitive slice theorem](im-results/overlap-slices-agent10.md): write a=1/(2k), U=1/(2(k-1)), x_2=1, and x_k=1+(sqrt(1+(k-2)^2)-1)/(k-2) for k>2. Every critical sequence satisfies liminf B/n>=min(U,a+x_k lambda/k). Fixed-dimensional slice integral inequalities further strengthen the lower bound, accounting for shared core volume, endpoint anchors and the two extreme balls per anchor on lines. In particular saturation holds at lambda>=1/(4sqrt(2)) for k=3 and at lambda>=the explicit root <0.097 for k=4; higher k thresholds follow from the same exact inequalities. These thresholds are sufficient, not proven optimal. Independent review and scoped priority pending.

## Thin rectangles (strong fences)

[Agent 31's exact thin-fence theorem](im-results/thin-fence-exact-agent31.md) addresses the separate explicit-bounds question in Bonato's [2020/2021 survey](https://arxiv.org/abs/2009.10642), after Theorem 3.4. For m=2q+e, e in {0,1}, T>=max(1,q), the maximum coverable long side is T^2-q^2+W_m, with W_1=0 and W_m=floor((q^2-e)/2) except W_4=1,W_5=0,W_7=3,W_8=7,W_11=10. Thus b=ceil(sqrt(N+q^2-W_m)) whenever 2N>(q-1)^2. In particular b/sqrt N->sqrt(1+a^2/8) for m/sqrt N->a in [0,2sqrt2]. Compression of columns eliminates the large squares exactly; a balanced opposite-order pairing realizes the sharp small-square capacity. The [exact finite base checker](sims/thin-fence-exact-agent31.py) verifies 126 base cases and five exceptional capacities. The proof for q>=64 is analytic. This improves the 2018 order-only thin-fence result; the all-aspect-ratio sharp limit is determined below. Review and priority pending; no extra original count.

The [continuum transition theorem](im-results/continuum-fence-agent31.md) determines the sharp constant for **every** fixed m/sqrt(N)->alpha>=0: b/sqrt(N)->beta, where beta^2 F(alpha/beta)=1 and F(c) is the finite-configuration covering LP limit with size measure s ds/2 on (0,2]. Certified finite rational LP brackets converge; uniformly for m/T bounded away from 0 and infinity, L_T(m)=T^2 F(m/T)+O(T^(11/6)). Explicit F(c)=1-c^2/8 on [0,2], 1/2-(c-2)^2/16 on [2,3], and 4/(3c) on [4,infinity), via exact quantile matching and Wang–Wang complete mixability. Thus beta=(sqrt(2 alpha^2+16)-alpha)/2 on [2sqrt(2),12/sqrt(7)] and beta=(3alpha/4)^(1/3) for alpha>=4sqrt(3). The third-phase refinement below narrows the closed-form gap to c_*<c<4; the sharp limit is effective everywhere. [Rational LP certificates](sims/continuum-fence-lp-agent31.py). Separate informal survey question; review/priority pending, no count increment.

[Agent 45's independent second-phase derivation and equal-transverse multi-thin theorem](im-results/strong-fence-second-phase-agent45.md): a distinct pair/triple quantile construction independently obtains Agent 31's concurrent scalar formula for 2<=m/T<=3 (not a separate result count). For fixed j>=1 equal thin sides P_m^j and one long side P_N, q=floor(m/2), T>=q, the sharp capacity is L_T=T^2-(1-2^(-j))q^2+O_j(q+1). Consequently b/sqrt(N)->sqrt(1+(1-2^(-j))a^2/4) for m/sqrt(N)->a<=2^(1+j/2). The j>=2 extension uses corner-line bounds and parity-matched radius streams. Review and priority pending.

[Gap-product and orthant-compression theorem](im-results/gap-orthants-agent10.md) strengthens the interior lower bound to min(U,a+lambda*max(1,X_{k,j})/k) for every fixed j>=1, where X solves (1) in the manuscript using Z~Bin(j,(k-2)/k). The j=1 slope recovers x_k; j=k-2 strictly improves it for k>=4 and gives X/k->1/e as k grows. Saturation follows at lambda>=1/(2(k-1)max(1,X)). Proof compresses two-ray gap prefixes to single rays via coordinatewise convexity, then averages over random anchor slices and ranks distinct radii. Independent review and scoped priority pending; higher critical windows remain open.

[Third algebraic strong-fence phase](im-results/strong-fence-third-phase-agent31.md) proves an exact algebraic formula on 3<c<=c_*=3.1029338167..., matching the area bound for the first time at c_*. Explicit six-piece dual, monotone joint-mixability primal, exact resultant/Sturm parameter certificate. The remaining closed-form gap is c_*<c<4; independent review and priority pending.
