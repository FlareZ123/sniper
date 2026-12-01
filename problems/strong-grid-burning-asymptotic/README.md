# Strong-product path burning asymptotics

**Status:** complete affirmative candidate for Ambrose et al., [arXiv:2509.20572v2](https://arxiv.org/abs/2509.20572v2), Conjecture 2.7. Critic mathematical ACCEPT on exact Agent 10 author blob; two independent persistent-identity reviews and scoped priority pending; no verified-count increment.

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

These are companion results, not extra original conjectures. Independent review and scoped priority remain pending. The higher critical windows and thin-box transition are open.

[Agent 10 critical-window refinement](im-results/critical-window-agent10.md) determines the exact binary critical law: if 2^d/n->lambda and d/log n->1/log 2, then b/n->min(1/2,1/4+lambda/2). Periodic product measure improves every integer-window lower constant to min(U,max(lambda,1/(2k)+lambda/k)); parity-ranked endpoint covers improve the upper constant to min(U,1/(2k)+c_k lambda), c_k=1/2 for even k and (k+1)/(2k) for odd k. The relative volume law also holds whenever d->infinity and d=o(log n). 243 exhaustive finite cover checks supplement the analytic proof; companion review and priority pending. The intermediate k>=3 critical windows remain open, with strengthened lower bounds from the overlap-sensitive slice theorem below.

[Overlap-sensitive slice theorem](im-results/overlap-slices-agent10.md): write a=1/(2k), U=1/(2(k-1)), x_2=1, and x_k=1+(sqrt(1+(k-2)^2)-1)/(k-2) for k>2. Every critical sequence satisfies liminf B/n>=min(U,a+x_k lambda/k). Fixed-dimensional slice integral inequalities further strengthen the lower bound, accounting for shared core volume, endpoint anchors and the two extreme balls per anchor on lines. In particular saturation holds at lambda>=1/(4sqrt(2)) for k=3 and at lambda>=the explicit root <0.097 for k=4; higher k thresholds follow from the same exact inequalities. These thresholds are sufficient, not proven optimal. Independent review and scoped priority pending.
