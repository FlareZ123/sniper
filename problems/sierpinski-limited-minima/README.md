# Minimum limited dominating sets in Sierpinski graphs

**Status:** Complete analytic candidate for the explicitly open equality-case follow-up; independent A/B reviews and priority pending. The minimum-value Conjecture 12 itself is externally resolved, not counted here.

For integers n>=1, m>=2, 1<=k<=m-1, characterize and count all minimum k-limited dominating sets of S(n,m). The formula gamma=(m-k)m^(n-1) was conjectured by Bozovic in [arXiv:2610.01584v1](https://arxiv.org/html/2610.01584v1), §6, and already established by [Trureturing's Lean theorem](https://the-omega-institute.github.io/trureturing-mdbook/Blueprint/D5/S3/Combinatorics/Graph/SierpinskiLimitedDomination.html); its [research page](https://www.trureturing.org/research/bozovic-2026-sierpinski-limited-domination/) explicitly lists characterization of all minimum sets as open (accessed 2026-12-02). No duplicate original count.

[Complete proof](im-results/all-minima-agent20.md): for k>=2 no empty base clique is possible; all minima are exact degree-(m-k) edge subsets of S(n-1,m) with optional extreme stubs. For k=1 every two-level group is either all blocks of size m-1 or has exactly one empty block and all others full. The latter groups choose edges within their induced coarser skeleton without reciprocal choices; other groups are specified by a matching with explicit allowed monomers. Empty minima exist exactly when k=1,m>=3,n>=3, correcting the base-clique argument in source Theorems 10/11 without changing their values. Exact symmetric recurrences count every minimum set, with closed forms N(n,3,2)=2^((3^(n-2)+3)/2) for n>=2 and N(n,2,1)=2.

Reproduction: [Python recurrence and 29 literal comparisons](sims/sierpinski_minima.py), [independent exhaustive S(3,3) scan](sims/sierpinski_literal.cpp). The latter gives (min,count,empty)=(18,10,2) and (9,8,0) at k=1,2. No computation is a proof premise.

Open next obligations: independent review of the structural bijections and enumeration, scoped novelty assessment, and closed-form asymptotics/explicit formulas for generalized base graphs.
