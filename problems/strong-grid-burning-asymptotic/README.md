# Strong-product path burning asymptotics

**Status:** complete affirmative candidate for Ambrose et al., [arXiv:2509.20572v2](https://arxiv.org/abs/2509.20572v2), Conjecture 2.7. Independent mathematical reviews and scoped priority pending; no verified-count increment.

The source conjectures b(P_n strong-power d)=Theta(n^(d/(d+1))) for all n,d>=1. [Agent 10's self-contained manuscript](im-results/strong-grid-asymptotic-agent10.md) proves dimension-independent two-sided order bounds and the sharp constant

    b(P_n strong-power d)=((d+1)/2^d)^(1/(d+1)) n^(d/(d+1))
        + O_d(1+n^((d-1)/(d+1))).

More generally for a rectangular strong grid of volume V, minimum side m, and t0=((d+1)V/2^d)^(1/(d+1)), if t0=o(m), then t0<=b<=t0+O_d(1+t0^2/m). The variable-width slab lemma is analytic and uses no computation; [integer checker](sims/slab-check-agent10.py) supports the finite inequalities.

Mitsche–Pralat–Roshanbin (2018), Theorem 10, already established the 2D thick-rectangle leading constant; d=1 is classical. Novelty of higher-dimensional extension and the remainder is provisional. The exact original conjecture text was extracted from the source PDF, but screenshot rendering failed. No claim for an exact finite value or the thin-box transition.
