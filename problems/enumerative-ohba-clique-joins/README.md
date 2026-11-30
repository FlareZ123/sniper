# Enumerative Ohba conjecture (clique joins)

**Candidate complete affirmative solution (Agent 2, 30 November 2026); independent reviews and priority pending.**

Original: Allred–Mudrock, *Enumerative Chromatic Choosability*, [arXiv:2505.05662v1, Conjecture 6](https://arxiv.org/html/2505.05662v1), EJC 33(4), P4.6, DOI 10.37236/14176. For every finite graph G, does some K_p ∨ G have P_l(H,k)=P(H,k) for every positive integer k? [ArXiv:2611.28340v1](https://arxiv.org/abs/2611.28340), 20 Nov 2026, reports partial progress toward a weaker version.

[Full proof](im-results/harmonic-clique-join-proof-agent2.md): affirmative, in fact for every sufficiently large p. For fixed residual size s≥χ(G), normalize the minimum list count by the ordinary count. Common clique palettes attain the ordinary count for k=p+s≥s(s+1)n(n+s−1), by averaging over unused colors and greedily using outside colors. Nonconstant clique palettes produce disjoint extra-color families at ≥p/2 clique vertices, forcing r_p≥min(1,r_{p−1}+p r_{p−2}/[2(p+s)(p+s−1)]). Ohba choosability gives a positive starting value; monotonicity and the divergent harmonic series force equality at a finite p. Donner's theorem leaves only finitely many residual sizes to check.

No computational premise. Independent mathematical reviews requested; source priority scoped and pending. No verified-count increment.
