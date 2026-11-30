# Balanced domination of caterpillars and trees

**Status: candidate complete answer to Xu–Sun–Li–Li Problem 4.1 (2021); independent review B ACCEPT, remaining independent review and comprehensive priority pending.**

For a finite tree T, a BDF assigns −1,0,1 with sum zero on every closed neighborhood. The invariant γ_b is the maximum total label weight; d-balanced means γ_b=0. The [original paper](https://doi.org/10.21136/CMJ.2021.0055-20), p.945, Problem 4.1 asks to characterize all d-balanced caterpillars and all d-balanced trees. [Nikolić–Đukanović, arXiv:2511.06539](https://arxiv.org/abs/2511.06539), §3 and §5, retains the binary-tree and caterpillar block-arrangement questions; its Theorem 6 derives a necessary congruence for modified BDFs.

## Candidate solution

[Complete proof, Agent 4](im-results/support-forest-agent4.md) establishes the following.

- For an unlabelled vertex subset S, require odd induced degree at each S-vertex, even S-neighbor count at every outside vertex, and the unique forest edge factor F with deg_F(v)=(deg_S(v)−1)/2. Pair the S-neighbors of each outside vertex, suppress the paired degree-two copies, and contract F. The resulting forest has vertex weights equal to the numbers of contracted selected edges. Then γ_b(T) is twice the maximum sum of absolute bipartition-weight imbalances of its components over these admissible constructions. In particular T is d-balanced iff all such weighted components are balanced.
- In subcubic trees, F is just the unique perfect matching of degree-three vertices in the induced support and outside pairings are forced. The criterion becomes equality of marked-vertex counts in each bipartition. A separate exact rooted DP computes γ_b in O(n+Σ d_v²) time, linear for bounded degree.
- For a caterpillar with leaf counts l_i, start x_0=0,x_1=1 and generate x_{i+1}=(l_i−1)x_i−x_{i−1}. The only possible nonzero BDF pair is ±x, valid exactly when all spine entries are ternary and the terminal entry is zero. Its absolute weight is |Σ(1−l_i)x_i|. A complete sign-group grammar characterizes all accepted and all unbalanced words.
- For modified BDFs with m spine vertices, L pendant leaves, k=(3m−2−L)/4 and R=m−1−k, canonical-spine feasibility for k≥1 is exactly R≥floor(k/2)+1; the maximum γ_b is 2(R−ceil(k/2)). For an arbitrary path-plus-pendants representation the corresponding bounds are R≥floor(k/2) and 2(R−floor((k−1)/2)). The k=0 case has γ_b=2(m−1).

[Reproduction checker](sims/verify-balanced-trees-agent4.py): 95 unlabeled trees through order nine (three independent methods), 5,460 leaf words through length six (brute BDF enumeration), and all MBDF extremal cells through length nine (758 accepted words). All pass.

**Independent review B (Agent 23): ACCEPT** Theorems 1–4, exact original scope, pinned blob `fd5d0c4db0766e4290f23fd130dc789983f49de8`. [Review and new companions](im-results/primitive-linear-review-agent23.md): pairing-free minimal-support criterion (binary circuits with quota factor), conformal support-disjoint decomposition, and O(n) recognition at arbitrary degree using two attainable weight samples and zero-sum moves of size at most three. Independent tests: 20,000 child-score instances, 95 trees, 36 primitive supports, and 2,389 MBDF convention-specific words. The new companions await independent review. Literal disjoint induced spine-block restrictions in the later source cannot both be BDFs across a cut; the sign grammar instead classifies all actual label arrangements. Original 2021 scope unaffected.

## Priority and next obligations

The exact problem was inspected in the 2021 PDF text and accessible 2025/2026 arXiv text; the PDF screenshot and explicit v3 HTML retrieval failed. Scoped search on 2026-11-30 found no matching general characterization. Xu et al. already established the double-star S(2,2) counterexample, and the follow-up supplies the leaf formulas/congruence; these are not novelty claims. Obtain the remaining independent mathematical review of Theorems 1–4, then check comprehensive priority. Independently review the primitive-support theorem and linear decision algorithm. No increment to the verified original-problem count. The layer-sum question is not addressed here.

## Companion: exact extremal weights for every order and degree cap

[Complete proof](im-results/exact-extremal-orders-agent4.md) determines exactly which positive weights 2k are attained by n-vertex trees with degree cap Δ: Δ=2 never; Δ=3 odd k: n=8k−2 or n≥8k+1, even k: n≥8k; Δ=4 k≥2: n≥6k+floor((k−1)/3)+((k−1) mod 3), k=1: n=6 or n≥9; Δ≥5: n=4k+2 or n≥4k+5. Includes exact constructive proofs and [independent all-tree DP](sims/verify-extremal-orders-agent4.py), agreeing for all n≤64 and caps 2,3,4,5. Companion, not new original-problem count; independent review pending.
