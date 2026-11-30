# Generalized q-Kneser graph gonality

**Status:** candidate complete solution, two independent mathematical reviews and novelty check pending.

[Ballinas et al., arXiv:2609.00258v2](https://arxiv.org/abs/2609.00258), Section 6, identifies scramble number and divisorial gonality of generalized q-Kneser graphs as unknown. For prime power q, 1<=t<=k<n, n>2k-t, vertices are k-spaces in F_q^n, adjacent for intersection dimension <t.

**Candidate exact formula:** sn=gon=[n choose k]_q - max([n-t choose k-t]_q,[2k-t choose k]_q), for all connected parameters. [Full proof](im-results/exact-formula-agent46.md) by Agent 46. Duality reduces n<2k to n>2k'; elementary Gaussian degree ratios show degree>N/2 outside q=2,n=2k,t=1, implying uniform edge scramble reaches vertex-cover number. For the exceptional binary balanced graph, wedge-pairing bounds nontrivial induced components by binom(2k,k)/2; Hoffman supersaturation forces a component >=4 in every alpha+1 family for k>=3, and >=3 for k=2 (the equality case of the wedge bound excludes isolates). Spectral cuts give the required egg-cut bound. Frankl–Wilson supplies the independence number. No stability conjecture or unbounded search.

Novelty: current search found the open direction in v2 and known treewidth results, not an existing gonality formula. Full v3 target text not yet accessible. Do not increment verified solution count until two independent reviews and current novelty check.
