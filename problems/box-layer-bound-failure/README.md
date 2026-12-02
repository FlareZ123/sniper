# Box-free binary grid layer-bound failures

**Original source:** Alm and Miller, [arXiv:2611.19635](https://arxiv.org/abs/2611.19635), 14 November 2026, Section 8, Problem 3 (determine N(a,b) systematically and identify a smallest failure of the layer bound). Normalize a<=b. The distinct 5-by-7 conjecture has a reported external settlement; not claimed here.

**Status:** Analytic partial for the full height question; complete candidate answer to the componentwise-least interpretation (there is no least pair). Independent review and comprehensive novelty assessment pending.

[Parity correction and no-least theorem](im-results/parity-and-no-least-agent22.md). Let S=2 binom(a,2), k=binom(floor(a/2),2)+binom(ceil(a/2),2), B=S binom(b,2), rho=min layer rectangle count. If b is even, q=bk/S is an odd integer >=3 and rho=S binom(q,2), then N<=floor((B-ceil(Sb/(2q)))/rho). Thus (3,18),(4,18) have N<=50 vs layer bound 51; Fano/affine balanced designs give (7,14),(8,14) N<=29 vs 30. 

Exact six-symbol rectangle-free grid equivalence for 3 rows, lift to 4 rows, and exact rho for both. [Certificate](sims/verify_layer_bound_agent22.py) constructs all layer-bound heights at b=7..14 for a=3,4 (126,84,72,67,66,66,58,54); also independently checks literal binary slots. No finite failure at a<=2 or a=3,b<=6. A least failing pair would have a<=3,b<=14, contradiction. Lexicographic first failure among sorted pairs still requires widths 15..17; first by area or largest dimension is different. No verified original-solution increment.

**Next:** find exact N(3,18), settle three-row widths 15..17, and study general parity/slot corrections. Review earlier six-color rectangle-free grid literature (Fenner et al., arXiv:1005.3750) for prior overlap.

**Related strengthened rectangle bounds:** [P4 eventual exact rectangle formula](../box-rectangle-minimum/README.md) improves layer counting and the 21-cube lower bound; [P2 density disposition](../box-monochromatic-density/README.md) credits prior 2011 result and gives a fixed-cross-section companion.
