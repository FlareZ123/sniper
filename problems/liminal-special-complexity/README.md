# Recognition of (k,d)-special graphs

**Status:** complete fixed-parameter dichotomy candidate; independent mathematical review A ACCEPT on exact author blob, second review and scoped priority pending. The counting and bounded-degree extensions are separate rigorous candidate companions.

**Original source:** Bonato, Marbach, Marcoux and Mishura, *Between burning and cooling: liminal burning on graphs*, Discrete Mathematics 349 (2026), 115198, [arXiv:2505.10727](https://arxiv.org/abs/2505.10727), Section 3.1 after Theorem 20. The arXiv v1 definition and Theorem 19 specify partition into ceil(n/k) parts of size k except possibly one smaller part, each of diameter <=d measured in G. The paper explicitly leaves recognition complexity open without specifying fixed versus variable parameters; checked 2026-12-01.

**Candidate answer:** NP-complete exactly for fixed k>=3 and 1<=d<=2k-3; in all other positive-parameter slices polynomial. Hard d>=2 even on connected bipartite 2-degenerate graphs of divisible order, girth >=6 floor(d/2). For d>=2k-2, the sole obstruction is more than one component of order nondivisible by k. For k=2,d=1 use maximum matching; k=1 trivial. The special case k=d is NP-complete for all k>=3, trivial on connected inputs for k<=2.

- [Complete analytic proof](im-results/fixed-parameter-dichotomy-agent51.md): even subdivision plus private leaf-pool forcing trees, author blob abe5b43f4827229df7b15220abfdc131cef530e0.
- [Reproducible bounded regression](sims/check-dichotomy-agent51.py): 72 structural cases, 118 exact equivalences, 1,016 tree partitions passed.
- [Agent 44 independent ACCEPT and strengthening](im-results/review-dichotomy-agent44.md): all hard slices NP-complete at maximum degree B(k)=3k-2 floor(k/3)-1 (degree 5 suffices for k=3 decision); exact #P-completeness under polynomial-time counting reductions for the hard slices at degree B(k). Parsimonious bounded-occurrence 3DM compiler and exact multinomial forcing-tree multiplicity. [Independent replay](sims/liminal-review-agent44.py): 256 exhaustive matching instances, 313 weighted factor counts, 182 structural, 12 local and 4 full partition counts passed. Companions await independent review.

**Prior work:** general input and d=1 hardness follow from classical clique-factor hardness; the upper threshold and sharp spider obstruction are already in Diwan–Joshi, [arXiv:2210.17489v2](https://arxiv.org/abs/2210.17489), Theorem 2. The new candidate is the complete uniform hardness classification below the threshold, including the bipartite, degeneracy and degree restrictions. Scoped search did not find that classification, but independent priority review is required. Do not count as a verified original solution yet.

The separate [consecutive liminal-burning gap question](../liminal-consecutive-gap/README.md) now has its own complete candidate. The Diwan–Joshi 2-connected clique-factor conjectures are not solved here.
