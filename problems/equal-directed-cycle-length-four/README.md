# Directed cycles all of length four

**Status:** exact general construction through weightable branching cores and integral potentials; four-specific structural decomposition and independent review/priority pending. No verified original-solution increment.

## Original question

Paul Seymour, Problem 2, p. 2, [2025 Barbados Graph Theory Workshop problem collection](https://web.math.princeton.edu/~pds/barbados25/problems.pdf), asks for a description of digraphs whose directed cycles all have length four and about larger prime lengths. The original source explicitly compares the problem with [Seymour's length-three theorem](https://arxiv.org/abs/2410.13008). Source page 2 inspected 2026-12-02. The subsequent [Berger–Carter–Seymour weightability theorem](https://arxiv.org/abs/2601.12746) provides general generators and polynomial recognition, but does not by itself give a four-specific decomposition.

## Established derivation, review pending

[Positive subdivision and canonical core manuscript](im-results/positive-subdivision-polytope-agent11.md): for a strongly connected weightable directed multigraph D with integral lower bounds L_e>=1, a subdivision with every cycle of length K exists iff K is at least max_C sum_C L_e. Every length vector is K w_uv+p(v)-p(u), where w is a binary cycle-one weighting and integer potentials satisfy explicit difference inequalities. The potential polytope is integral and allows exact minimum-size expansion and upper bounds. Suppression of (1,1) vertices, lower bound 2 for loops and parallel arcs, and DAG condensation yield an exhaustive construction for all K-cyclic simple digraphs, including K=4, using the known BCS generators and only a difference-constraint test. The sharp least length for L=1 is the directed circumference. A necklace construction shows no bounded ordinary subdigraph-obstruction recognition inside strongly connected four-rings with every edge on a four-cycle.

[Exact checker](sims/positive_subdivision_agent11.py): PASS 1,630 strongly connected digraphs, including 5 multigraphs; 1,203 weightable; 11,757 independent finite comparisons.

[Extremal-cycle closure, universal normalization and elementary assembly](im-results/extremal-cycle-closure-agent11.md): the union of min/max-cost cycles in any weightable digraph is homogeneous, so uniform shortest return distance K-1 plus weightability suffices. Every strong digraph has positive integral lengths covering all arcs by minimum-cost cycles, with the stronger explicit bound K<=n B from the integer descent below (the previous determinant bound is superseded); weightability iff every such subdivision is homogeneous. Independent elementary assembly adds sinks or vertices with unique out-neighbours and safe predecessor subsets, tested by bounded-prefix reachability (K=4: two-vertex deletions, O(n(n+m)) per specified successor). [Normalization checker](sims/girth_normalization_agent11.py) PASS 1,630; [insertion checker](sims/safe_vertex_insertion_agent11.py) PASS 87,770 profiles.

[Integer feedback descent and sharp normalization](im-results/integer-feedback-descent-agent11.md): every minimum positive-circulation-weighted feedback set is singly-hit covering; every strong digraph has one in strongly polynomial time with monotone per-cycle counts and Pareto characterization. Hence any K>=max_C B(C), notably sharp worst-case nB, gives a K-ring subdivision with every arc on a K-cycle and all lengths multiples of K. For B=1 at most n+(n-1)m vertices. [Exact diagnostic](sims/integer_feedback_descent_agent11.py) PASS 2,630 graphs and 49,762 strict steps.

## Remaining questions

Seek an intrinsically four-specific decomposition analogous to the length-three result; check which BCS operations preserve prescribed length under explicit potential gluing. The general construction is exact, but interpretation of the original classification question, full novelty and independent verification remain open.
