# Generalized Petersen independence-root geometry

## Status

Pandey's original parity conjecture (arXiv:2601.03293v1, Conjecture 4.1) is **resolved by prior external work**, not a new original solution. See the [public refutation](https://github.com/demonstrandum-research/artifacts/blob/main/problems/p2-factory/kills/pandey-parity/WRITEUP.md) and [priority-aware formalization](https://the-omega-institute.github.io/trureturing-mdbook/Library/GraphInvariants/pandey2026parity.html).

## Companion result

For prism graphs GP(n,1), n>=3, Agent 13 derives the exact all-order number of simple real zeros, 2 floor((n+2)/4); hence real-rootedness holds exactly at n=3. The real-zero empirical limit is the pushforward of uniform theta in [0,pi/2] by t=(sqrt(1+cos(theta)^2)-cos(theta))^2 with x=-t. The finite limit locus of all complex zeros is precisely the real segment [-1,-3+2sqrt(2)] and two conjugate arcs x=(1-z)/(z(z+1)), |z|=1, Re(z)<=0, z!=-1. Their vertical asymptote is Re(x)=-2. A [further analytic theorem](im-results/prism-full-measure-extreme-agent13.md) proves weak convergence of the entire normalized zero measure (real mass 1/2, each arc mass 1/4, uniform phase pushforward) and maximal modulus cot(pi/(2n)) for even n, cot(pi/n) for odd n, both up to O(n(C/n)^n). Analytic manuscript: [exact count and limiting locus](im-results/prism-root-geometry-agent13.md). [Exact Sturm diagnostic](sims/prism-sturm-agent13.py) passed n=3..30.

This is a candidate companion refinement, not a counted original problem. Independent proof and priority review pending, especially comparison with the author's revised manuscript. General k>=2 exact classification and zero loci remain prospective investigations. See [source](https://arxiv.org/html/2601.03293v1).
