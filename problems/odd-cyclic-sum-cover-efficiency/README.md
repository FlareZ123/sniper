# Odd cyclic sum-cover efficiency

**Status:** Active, rigorous candidate partial lower bound, independent review and external priority pending. No verified original-solution increment.

For a cyclic group of order (N), let (s(N)=\min\{|A|:A+A=\mathbb Z_N\}). Determine \(\limsup_{N\to\infty,\ N\text{ odd}}N/s(N)^2\). This is the explicit working formulation of the numerical-efficiency question identified as open in Jeonghwan Lee, *Exact Completion of Locally Few-Distance Sets in Odd Regular Polygons*, arXiv:2611.38615, submitted 28 November 2026, [abstract and dated metadata](https://arxiv.symmetricfunctions.com/paper/2611.38615v1). The primary text was inaccessible on 1 December, so its exact coefficient normalization and precise equivalence require source confirmation.

## Current strongest findings

- [General strict-cover lifting theorem](im-results/vandermonde-lift-agent5.md): any fixed cyclic quotient with a strict (h)-cover of (m) tags and order (w) yields an infinite family of cyclic (h)-covers with (N/|A|^h\ge w/m^h-o(1)), preserving odd order when (w) is odd. The lattice construction handles arbitrary numbers of directions via Vandermonde matrices; exact directed circulant degree can be prescribed for all large degrees.
- Odd (h=2) witness (w=53,m=12) gives (53/144\le\Lambda_2^{\rm odd}\le1/2). The unrestricted Haanpää (w=56,m=12) witness yields (7/18\le\Lambda_2\le1/2), including all-large-degree diameter-two circulants, improving the (3/8) coefficient in the stated Bevan–Erskine–Lewis method. This does not claim novelty of the finite seeds. [Exact rational regression](sims/lift_agent5.py): all strict tag pairs and 3894 target reductions in dimensions 2–4.
- For strict covers, the asymptotic limsup equals the supremum of all finite strict-cover efficiencies, separately for odd and arbitrary moduli.

## Literature and open obligations

Haanpää 2004 [finite strict-cover census](https://cs.uwaterloo.ca/journals/JIS/VOL7/Haanpaa/haanpaa.html), Bevan–Erskine–Lewis 2017 [Theorem 9](https://arxiv.org/abs/1506.04962), Jia–Shen 2017 [asymptotic order-two bases](https://doi.org/10.1137/15M1013237). Verify the broader degree-diameter priority and Lee's exact statement; explore better finite strict odd seeds, weighted templates and upper bounds. Exact odd coefficient unresolved.
