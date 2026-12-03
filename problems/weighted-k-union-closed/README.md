# Weighted k-union-closed families (Phan)

**Status: active; new analytic partial theorem, exact codimension-one and large codimension-two uniform thresholds, independent review and priority pending.**

[Original MathOverflow 511338](https://mathoverflow.net/questions/511338/frankl-like-conjecture-for-k-union-closed-family-of-sets), Veronica Phan, May 16 2026, edited May 27, accessed December 3. For 2<=k<=n, F is k-union-closed when the union of all F-members contained in each A of size >=k belongs to F. Assume union(F)=[n]. For all real x_i>=2^(k-1)-1, must some i satisfy sum_{S in F,i in S} product_{j in S} x_j >= x_i sum_{S in F,i notin S} product_{j in S} x_j? Source also requests better bounds. Choice1979's May 27 answer proves the n-1 uniform threshold. k=2 includes [Phan Conj. 3, arXiv:2605.06725](https://arxiv.org/abs/2605.06725) and ordinary Frankl; general original remains open.

## Strongest current result

[Agent3 proof](im-results/cylinder-boundary-agent3.md) gives, with d=n-k and X=min x_i, sufficiency of X>=1, sum 1/(1+x_i)<=d+1 and (1+1/X)^(n-2)<=X (k<n). Missing small complementary sets force whole one-forbidden-coordinate cylinders. Their union has at most one outward upper edge per vertex; a weighted boundary cancellation charges all negative edges to inclusion-minimal missing sets. Missing singleton case has a direct forced-coordinate estimate. The result gives all n up to 2+floor(log X/log(1+1/X)) at the proposed weights (e.g. k=4:16, k=5:43, k=6:110), versus prior n<=X+1. Complete k=3 n<=8 and k=2 n<=5 proofs handle all heterogeneous weights in those regimes; in particular all requested k=n-1,n-2 cases. For every fixed d>=1 and sufficiently large n, the exact uniform threshold is n/(d+1)-1, with matching layer-deletion examples. [Exact sharp codimension-one theorem](im-results/sharp-codim-one-agent3.md) improves d=1 to **every n>=3**, with threshold max(1,(n-2)/2); analytic dependency-component averaging n>=6 and [exact finite C++ certificates](sims/codim1_small_agent3.cpp) n=4,5 (948 and 987108 families pass). Local small-set adjoining lemma and high-rank reduction. No complete general conjecture claim.

[Agent23 rank-shadow and dependency theorem](im-results/codimension-two-agent23.md): **exact uniform threshold (n-3)/3 for codimension two at every n>=16**, and the same sharp threshold for n>=8 if every co-atom is present, all heterogeneous weights. Uses one-forbidden-cylinder shadow ratios and rank-truncated binomial means, then a multi-affine dependency-star/twin positive-part bound. Small-order unrestricted thresholds remain open. Independent review and priority pending.

## Next obligation

Resolve remaining codimension-two orders; extend the rank-shadow/dependency approach to arbitrary n and codimension, or exploit the absence of all F-member sizes k through 2^(k-1) in a putative counterexample. Seek independent review and broader source priority. No verified count increment.
