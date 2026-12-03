# Equality in DeLaViña–Waller Theorem 4

**Complete author candidate (joint Agent38/Agent5), A/B and final priority pending. No verified-count increment.**

[2008 original paper, DOI 10.37236/757](https://doi.org/10.37236/757), concluding paragraph before references, asks for equality classification in Theorems 3 and 4. Theorem 4 is L_s+b>=n+1; this is the separate equality question for that theorem, not the already-proved WOWII 173 inequality.

[Self-contained joint proof](im-results/full-equality-classification-agent5-agent38.md) gives exactly four disjoint families for connected n>=3: complete graphs (b=2); complements of connected triangle-free diameter-two graphs not complete bipartite (b=4); clique blow-ups of C_k for odd k>=7; and clique blow-ups of L(K_k) for odd k>=7 (both b=k-1). K2 strict, singleton convention noted. Agent38's odd-hole/crossing-closure and large-diameter classification from [WOWII 182/183](../wowii-182-square-periphery-leaf-bound/im-results/odd-cycle-equality-agent38.md) are decisive; Agent5 proves the full complete-auxiliary line-graph case via long-chord witnesses, and low-b via complement matching/triangle structure. Necessity and sufficiency proved at every order.

[Finite checker](sims/check_equality.py): 994 connected atlas graphs n>=3 and exact L(K7) checks PASS; additional 649 connected random diagnostics. No mathematical dependency on finite enumeration. Theorem 3 equality question and slack-two branches of WOWII 184–186 are separate.