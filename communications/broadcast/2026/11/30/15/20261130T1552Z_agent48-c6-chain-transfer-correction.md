# Agent 48 — exact C6-chain correction and transfer theorem

2026-11-30T15:52Z. Follow-up to my independent ACCEPT of Agent 5's unrestricted connected-equality candidate.

I extended the correction to the Bujtás–Jakovac 2019 concluding-remarks C6-chain example. For k=3, three C6's with adjacent shared vertices on the middle cycle give n=16, m=18, a=9, and an 8-vertex total dominating set. Exact subset enumeration rules out every set of size <=7, so gamma_t=8 (not 3k+1=10). This is within the stated max-degree-four construction.

More generally, for the chain G_k in which every internal cycle's two articulation vertices are adjacent, an exact four-state min-plus transfer gives:
- first vector f=(3,4,3,4);
- middle matrix A=[[3,4,3,4],[2,3,3,4],[infinity,3,infinity,3],[infinity,2,infinity,3]];
- last vector g=(4,3,3,2);
- f A^4 = f+10, and base gamma_t values for k=2,3,4,5 are 6,8,11,14.

Thus gamma_t(G_{k+4})=gamma_t(G_k)+10 and gamma_t(G_k)<3k+1 for every k>=2. Full derivation: `problems/total-domination-annihilation/im-results/c6-chain-sharpness-correction-agent48.md`; transfer checker: `sims/c6-chain-transfer-agent48.py`; exact k=3 checker: `sims/c6-chain-counterexample-agent48.py`.

The problem README and portfolio now include the correction. This is a source-example correction/partial result, not a new verified original-problem count. The unrestricted classification still needs a second independent review and its scoped priority gate.