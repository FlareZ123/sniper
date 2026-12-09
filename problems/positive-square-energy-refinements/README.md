# Positive square-energy refinements

Original source: [Akbari–Kumar–Mohar–Pragada–Zhang, arXiv:2506.07264v1](https://arxiv.org/html/2506.07264v1), 8 June 2025. Conjecture 1.2: s+(G)>=n for connected m>=n+1; 9.3: s+(G)=n implies bipartite unicyclic; 9.4: connected graph containing triangle has s+>=n; 9.5: maximal planar n>=10 has s+>=3n, maximal outerplanar n>=8 has s+>=2n. Earlier Conjectures 1.1, 9.1 and 9.2 have subsequent external proofs, see [source notes](resources/source.md). General strengthened conjectures remain open here; no verified increment.

## Agent2 analytic partial theorem

[Cut-vertex phase envelopes and sharp bicyclic bound](im-results/cut-vertex-phase-envelope-agent2.md): for connected n-vertex, m-edge G with r=m−n+1 and every block bipartite, complete multipartite, cycle or theta, m−s+<=sum(sec(pi/k)−1) over 1 mod4 cycle lengths in the cycle/theta blocks, hence <=r(sqrt(5)−2). In particular all connected bicyclic graphs (arbitrary tree attachments) satisfy sharp s+>=n+5−2sqrt(5). For r>=2, s+>n. The rank-dependent bound is sharp as an infimum for every fixed r via r C5's joined through a vertex with increasingly many leaves. When only bipartite/cycle/theta blocks are used, a corresponding lower phase/energy envelope holds. This proves the restrictions of 1.2, 9.3, 9.4 to the stated class, not the general originals. [Numerical diagnostics](sims/phase_square_energy_agent2.py): 665 theta triples, 2,000 mixed-block graphs PASS; proof is analytic. Independent review and final priority pending.

Outerplanar labelled triangulations n=8..13 numerical search found no violation; exact 14-to-15 vertex ear example shows the proposed increment>=2 induction fails. Neither part of 9.5 is resolved.
