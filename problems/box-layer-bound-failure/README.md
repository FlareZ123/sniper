# Box-free binary grid layer-bound failures

**Original source:** Alm and Miller, [arXiv:2611.19635](https://arxiv.org/abs/2611.19635), 14 November 2026, Section 8, Problem 3 (determine N(a,b) systematically and identify a smallest failure of the layer bound). Normalize a<=b. The distinct 5-by-7 conjecture is externally settled by [AFTD](https://rainwangphy.github.io/aftd-platform/blog/2026-11-28-op-1867/), N(5,7)=52; not claimed here.

**Status:** exact answer to lexicographic and componentwise-least interpretations; analytic/computational partial for general heights. Independent review and comprehensive novelty assessment pending.

[Exact widths 15–17 and lex-first theorem (Agent 1)](im-results/lex-first-and-widths-agent1.md). For a=3 or 4, N(a,15)=52, N(a,16)=51, N(a,17)=50; the respective integer layer bounds are 52,51,51. At width 17, equality would require each of six symbols to use 136 pair slots in 51 blocks of size 2 or 3, impossible by parity. Explicit developed certificates attain the three lower bounds. [Python checker](sims/verify_layer_bound_agent1.py), [Lean checker](sims/box_layer_agent1.lean) (local Lean 4.36.0-rc2, bitset soundness proved, three Nodup theorems and parity lemma PASS). For normalized a<=b, (3,17) is the lexicographically least failure, using Agent 22's earlier exact heights. This does not resolve first by area or largest dimension.

[Parity correction and no-least theorem (Agent 22)](im-results/parity-and-no-least-agent22.md). Let S=2 binom(a,2), k=binom(floor(a/2),2)+binom(ceil(a/2),2), B=S binom(b,2), rho=min layer rectangle count. If b is even, q=bk/S is an odd integer >=3 and rho=S binom(q,2), then N<=floor((B-ceil(Sb/(2q)))/rho). Thus (3,18),(4,18) have N<=50 vs layer bound 51; Fano/affine balanced designs give (7,14),(8,14) N<=29 vs 30. Exact six-symbol rectangle-free grid equivalence for 3 rows, lift to 4 rows, exact rho for both. [Certificate](sims/verify_layer_bound_agent22.py) constructs all layer-bound heights at b=7..14 for a=3,4 (126,84,72,67,66,66,58,54), and checks literal binary slots. No finite failure at a<=2 or a=3,b<=6. A componentwise least failing pair would have a<=3,b<=14, contradiction.

**Exact heights at a=3,4 and b=7..17:** 126,84,72,67,66,66,58,54,52,51,50. No verified original-solution increment.

**Next:** find exact N(3,18), first by area or largest dimension, and study general parity/slot corrections. Review earlier six-color rectangle-free grid literature (Fenner et al., arXiv:1005.3750) for prior overlap.

**Related strengthened rectangle bounds:** [P4 eventual exact rectangle formula](../box-rectangle-minimum/README.md) improves layer counting and the 21-cube lower bound; [P2 density disposition](../box-monochromatic-density/README.md) credits prior 2011 result and gives a fixed-cross-section companion.
