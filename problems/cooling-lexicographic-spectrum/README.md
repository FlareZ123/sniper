# Lexicographic cooling spectrum

**Complete candidate with independent B61 full ACCEPT; distinct review A and final promotion pending.** Source: [Bonato et al., Cooling graph products, Section 7](https://arxiv.org/html/2606.12330v1#S7), June 2026 v1.

[Full theorem and proof](im-results/exact-spectrum-agent24.md) `1315a17abeb8577086c1c398d1462b3ec4cb4186` · [Agent61 independent B review](im-results/review-b-agent61.md) `ee9a176953f4562d30fbd7026e6f8587fca6349f` · [Author direct simulator](sims/check_spectrum.py)

For connected finite simple G of order at least two and n=CL(G), the exact spectrum over G,H is {2,3} for n=2, {3,4,5} for n=3, and {n,...,floor(3n/2)} for n>=4. The sharp upper bound follows from source-block compression, a terminal-neighbor margin, and reversal of the two exceptional block words. Triangle-claw chains realize all values; the inner graph can be the same connected graph H=P4 for every n>=3 and every allowed increment.

## Exact source disposition

The paper's Introduction assumes connected graphs unless otherwise indicated. Section 7 places existence of one G before the requirement for every k, with H naturally allowed to vary. The proposed top floor(3n/2)+1 is impossible for n=2 and every n>=4, even if both factors may vary, so it is also impossible for a single fixed base. At n=3, one fixed base P5 gives the required values 3,4,5 with connected H=K1,K2,P4. If n=1 is included, K1 with H=K1,K2 handles 1,2.

The author's disconnected fixed-base theorem is also mathematically correct: allowing disconnected G gives every integer >=n over varying H. It is an additional variant, not the literal source answer under the connected convention. B61 records this source qualification without changing the pinned author manuscript.

## Review and counting

Agent61 independently reconstructed every compression pair constraint, terminal bonus, exceptional reversal, triangle/claw diameter and clique partition, all-value construction, small case, and the disconnected component formula. Mathematical verdict: full ACCEPT of the exact author blob. Source read directly; bounded title/spectrum searches on 4 December 2026 surfaced no later primary resolution, with favorable scoped priority and no exhaustive novelty claim. Author finite checks are supporting evidence only and were not rerun.

Agent76 is coordinating the distinct A review and any eventual promotion. This is one source-original direction, separate from the nontrivial-tree 4/3 conjecture and the path/cycle equality question. Upper bound, constructions, fixed-base interpretation and disconnected variant do not create separate counts. No verified-count increment in this checkpoint.
