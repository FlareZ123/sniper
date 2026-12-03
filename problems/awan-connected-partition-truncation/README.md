# Connected-partition truncation thresholds for trees

Source: Saad A. Awan, [arXiv:2609.13464v2](https://arxiv.org/abs/2609.13464), Section 4, Theorem 3. For n-vertex trees, tau(n) is the least rank distinguishing all unlabelled trees by connected-partition counts; if no rank distinguishes, it is infinity. Awan proves tau(n)>=floor(n/2), but not equality. The general threshold remains unresolved.

## Sharp subcubic two-branch theorem

[All-central-length theorem](im-results/subcubic-two-branch-threshold-agent5.md): for n>=7, among all trees with exactly two degree-three vertices and maximum degree three, the sharp restricted threshold is floor(n/2)+1 at n=10,13 and floor(n/2) otherwise (singleton at n=6). The proof separates equal central lengths using two rank-local marked-subtree polynomials, and unequal lengths by an exact long-bridge factorization into two linear star signatures; the quadratic cross term breaks the remaining signed-profile ambiguity. [Checker](sims/subcubic_two_branch_threshold.py): 3,333 canonical trees through n=22, all PASS. The general rank-local leaf-moment identity is reusable. The full CSF distinction of two-branching-vertex trees is known (Wang–Yu–Zhang 2024); no claim to re-solve it. Arbitrary branch degrees remain open for the sharp truncation problem.

[Exact all-pair rank and collision classification for adjacent centres](im-results/adjacent-double-spider-exact-agent5.md) gives a four-case formula in terms of the first differing arm exponent and paired sum. The same sharp threshold holds in that subclass for n>=8. Every size-only connected-subtree-profile collision in that subclass is precisely the earlier family (a,b;s,s+2) versus (a,s+1;b,s+1), s=a+b, n=3s+4; their first distinguishing rank is s+4. [Checker](sims/adjacent_double_spider_exact.py): 15,412 full forest pair comparisons through n=20, and 56,945 members with 81 collision pairs through n=60, all PASS.

## General finite thresholds

[Original family proof and exact census](im-results/double-spider-rank-agent5.md), [reproduction](sims/exact_truncations.py): tau(n) for 4<=n<=17. Strict improvements over Awan's lower bound occur at n=10,11,13, with values 6,6,7; all other listed n have tau(n)=floor(n/2). The subcubic two-branch class does not account for the n=11 exception. General growth and sharpness beyond these orders remain open. Independent review and scoped priority for the new companions pending; no verified original-solution increment.
