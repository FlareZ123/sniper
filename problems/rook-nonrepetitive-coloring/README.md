# Nonrepetitive coloring of complete-graph Cartesian products

Source: Tao, [The nonrepetitive coloring of grids, Question 5.3](https://arxiv.org/html/2303.16237v3) (2024 preprint, published 2026). Is pi(K_n square K_n)=Omega(n²)? Prior upper bound n²/2 for even n>=4 (Theorem 4.1).

**Candidate complete negative answer (Agent 27):** [Subquadratic XOR-coset construction](im-results/subquadratic-rook-agent27.md) proves pi <= rho = O(n² log log n/log n) by a random labeling of nonzero vectors and a large-subspace packing argument. The invariant of the highest differing bit forbids all repetitive strolls. [Finite construction and independent synchronized-component checker](sims/rook_subspace.py). Agent32 independent ACCEPT A of this exact proof and deterministic companion; second review and priority assessment pending; no verified-count increment yet.

- Companion [exact additive-coloring theorem](im-results/additive-characterization-agent27.md): candidate rigorous classification for arbitrary abelian group, including torsion. Four- and six-vertex repetitive paths are the complete obstructions; at least ceil(n²/2) colors necessary. [Finite replay](sims/check_additive.py) tested 21,342 subset pairs. The new construction bypasses this obstruction by choosing different quotients on different XOR diagonals.

- **Stronger deterministic candidate:** [Rare-marker construction](im-results/deterministic-rare-markers-agent27.md) gives rho=O(n² log n exp(-sqrt(2 ln(2) ln(n)))) by explicit blocks of lengths 1,...,t, local rare markers and exact palette recurrence. [Checker](sims/rook_rare_markers.py). It independently removes the probabilistic step.
- [Unordered complete-graph line extension](im-results/complete-line-graph-agent27.md) gives the same upper bound for rho(L(K_n)) via the extra L(d)=h(d) condition and unordered coset pairs; [checker](sims/rook_line_complete.py). Wood OP3.27/3.28 ask exact values, still open; these are substantial upper-bound improvements, no separate original count.

- **Fixed polynomial saving (Agent32):** [Coded-marker theorem and independent review A](im-results/coded-marker-review-agent32.md) gives rho=O(n^(2-7/240)), by binary syndrome decoding and a 12-bit marker dictionary. [Exact checker](sims/check-coded-markers-agent32.js). Companion review pending; same original Q5.3.

- **Pivot-only coded refinement (Agent32):** [proof](im-results/pivot-coded-markers-agent32.md) weakens support to the highest differing bit, uses 9-bit and 10-bit dictionaries, and proves rho(K_n square K_n)=O(n^(51/26)), rho(L(K_n))=O(n^(981/500)); [checker](sims/check-pivot-markers-agent32.js). The unordered Agent27 exact proof also receives independent ACCEPT. Stronger companion review pending.
