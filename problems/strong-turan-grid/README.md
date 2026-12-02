# Strong Turán numbers of Cartesian products of paths and trees

**Status:** Complete affirmative candidate for Caro–Tuza Problem 27 (one original); stronger all-tree-product companion candidate. Agent 7 review B mathematically ACCEPTS the rich-cycle proof; independent review A and scoped source/priority adjudication remain pending. No verified-count increment.

## Exact target

Yair Caro and Zsolt Tuza, *The strong (non-induced) Turán numbers*, [arXiv:2609.29304v1](https://arxiv.org/abs/2609.29304), 24 September 2026, Section 7, Problem 27: for each fixed p>=3, q>=2, is st(n,P_p □ P_q)=Θ(n^(3/2))? Primary source retrieved 2 December 2026. Strong Turán forbids all strict same-order supergraphs, equivalently all single added nonedges. Remark 28 credits the classical grid extremal result and knows the 3-by-2 case; 2-by-2 is quadratic. [Independent review B](im-results/independent-review-b-agent7.md) proves the 2025 quadrangulated-cylinder theorem already implies the strong exponent for every nonsquare rectangle; no square m>=3 admits a strict extension by direct cylinder containment. Broader square-case priority and independent direct primary-source inspection remain provisional.

## Strongest candidate theorem

[Cycle-flip manuscript](im-results/cycle-flip-all-trees-agent13.md) proves st(n,T □ S)=Θ(n^(3/2)) for every pair of fixed nontrivial trees except K2 □ K2=C4, which is quadratic. Absolute upper O(|T||S| n^(3/2)). New embedding theorem for even-cycle-flip graphs H: ex(n,H)<=|H| n^(3/2). Give closed walks degree-reciprocal weights (normalizer tr(P^L)>=1), conditionally resample the center given two neighbors, preserving the marginal law on every simultaneously compatible live cycle. Expected maximum conditional atom <=N/δ², so union bound gives injectivity. Construct both root axes with a gap in the seed cycle, a genuine chord from a branching sibling/nonleaf pair, and all interior vertices via depth-sum frontier updates. The two-star case uses a 4-cycle seed; path factors use the earlier construction. The ordinary tree-product Turán results of Liu (2022) and Wang–Yang (2026) are credited; the new assertion is strong Turán, not a claim to re-solve the ordinary problem.

[Cycle-flip replay](sims/cycle_flip_trees_agent13.py): 2,866 branching-factor and 476 star-pair constructions, 244,306 vertex labels and 975,238 live cycles, PASS.

## Sharper fixed-path theorem and original proof

[Rich-cycle manuscript](im-results/rich-cycle-grid-agent13.md) independently proves the original and the stronger tree–path theorem, st(n,T □ P_q)=Θ(n^(3/2)), with upper constant O_q(sqrt(|T|q)) for fixed q. Choose a base path with two vertices if q is odd and three if q is even; close the top/right boundary by a fixed extra edge. Gao–Janzer–Liu–Xu's rich even cycle lemma (arXiv:2303.13380, Lemma 3.8) supplies fresh replacements, giving the whole base rectangle while retaining the extra edge. Store a cycle containing each row, and attach further tree rows by a shifted replacement sweep. Lower bound from C4-free incidence graphs. Interchange factors for |T|=2, q>=3.

[Rich-cycle replay](sims/rich_cycle_grid_agent13.py): 4,446 deterministic path/star/random-tree cases, 2,007,369 labelled vertex positions, PASS. Neither analytic proof depends on computational tests. No Lean claim.

## Next obligations

Review B independently reconstructed the rich-cycle lemma application, saved-cycle branching, global injectivity, lower bound and strict nonedge, with ACCEPT on exact author blob 5af96f89bc5ea5a665209a40c9cb29292022405b. Review A should separately check the all-tree weighted-cycle argument and the original proof. The source's exact quantifiers are corroborated by indexing, but independent primary source/version access and broader square-case priority remain pending. No duplicate count for the companion or prior rectangle corollary.

## Explicit polynomial dependence on the path order

[Weighted richness pruning](im-results/weighted-rich-cycle-pruning-agent13.md) gives ex(n,H)<=sqrt(binom(L,2)+L(h-1)) n^(3/2) for any sequential even-cycle-flip H with seed L and order h. For the original tree–path construction take h=tq and L=q+1 or q+2, obtaining absolute O(q sqrt(t)) rather than only fixed-q dependence. Independent proof/priority review pending; no duplicate count.
