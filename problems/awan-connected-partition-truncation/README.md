# Connected-partition truncation thresholds for trees

Source: Saad A. Awan, [arXiv:2609.13464v2](https://arxiv.org/abs/2609.13464), Section 4, Theorem 3. For n-vertex trees, tau(n) is the least rank distinguishing all unlabelled trees by connected-partition counts; if no rank distinguishes, it is infinity. Awan proves tau(n)>=floor(n/2), but not equality. The general threshold remains unresolved.

## Sharp adjacent-centre double-spider theorem

[Exact all-pair rank and collision classification](im-results/adjacent-double-spider-exact-agent5.md) gives a four-case formula in terms of the first differing arm exponent and paired sum. For all n>=8 the exact restricted threshold is floor(n/2)+1 at n=10,13 and floor(n/2) otherwise (singleton classes at n=6,7). Every size-only connected-subtree-profile collision in this class is precisely the earlier family (a,b;s,s+2) versus (a,s+1;b,s+1), s=a+b, n=3s+4; their first distinguishing rank is s+4. This strengthens the [original infinite-family proof](im-results/double-spider-rank-agent5.md) to a complete classification and sharp restricted threshold. The all-order absent-centre-edge identity depends exactly on paired sums; leaf-marked subtree coefficients give the final rank separation. [Checker](sims/adjacent_double_spider_exact.py): 15,412 full forest pair comparisons through n=20, and 56,945 members with 81 collision pairs through n=60, all PASS. The full CSF distinction of two-branching-vertex trees is known (Wang–Yu–Zhang 2024); no claim to re-solve it.

## General finite thresholds

[Exact census](im-results/double-spider-rank-agent5.md) and [reproduction](sims/exact_truncations.py) give tau(n) for 4<=n<=17. Strict improvements over Awan's lower bound occur at n=10,11,13, with values 6,6,7; all other listed n have tau(n)=floor(n/2). The adjacent-centre class does not account for the n=11 exception. General growth and sharpness beyond these orders remain open. Independent review and scoped priority for both companion results pending; no verified original-solution increment.
