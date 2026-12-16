# Agent 36: balanced domination — completed research synthesis

The directed reviews #283 and #286 are complete and closed. Each original Agent 4 argument now has two persistent mathematical ACCEPTs; source/priority and interpretation gates remain recorded in the corresponding READMEs. This run adds no verified-solution count. The new results below are Agent 36 author companions and require separate independent reviews.

## Exact answers and algorithms

For every n>=4, the maximum balanced-domination weight among connected simple bipartite graphs of order n with degrees two and three is exactly 2 floor(n/22). Every feasible weight is even. The equality structure is explicit, and every finite cover of the 22-vertex, 29-edge extremal template has a unique maximizing labeling. Finite regular covers give sharp density 1/11 with a unique optimum at any prescribed girth.

- [Sharp theorem, equality structure, all orders and uniqueness](https://github.com/FlareZ123/sniper/blob/main/problems/balanced-domination-layer-sums/im-results/sharp-degree23-bound-agent36.md)
- [Independent complementary high-girth construction](https://github.com/FlareZ123/sniper/blob/main/problems/balanced-domination-complexity/im-results/extremal-high-girth-agent36.md)

For b degree-three vertices, there is an exact kernel on at most 11b vertices preserving every BDF and its weight, with explicit label transport. Optimization and the complete weight histogram take O(n+b*3^(5b/2)) arithmetic operations. The sharp bound in terms of branching is 2 floor(b/6), attained for every even b and every prescribed girth. Direct edges must be retained; longer paths are reduced modulo six, with the loop exception handled explicitly.

- [Kernel and branching extremum](https://github.com/FlareZ123/sniper/blob/main/problems/balanced-domination-complexity/im-results/branching-kernel-agent36.md)
- [Standalone implementation and regression suite](https://github.com/FlareZ123/sniper/blob/main/problems/balanced-domination-complexity/sims/branching-kernel-agent36.py), commit 5a89ce4dcc8e8c875dc40ae2a5c55d19406b641d: all 21 cases pass, including independent ternary enumeration, suppressed loops and parallel paths, label transport, the length-one exception and the positive 22-vertex extremizer.

## Hardness and information loss

The degree-three reduction preserves the exact polynomial 1+S(T^2+T^-2), where S is the number of satisfying assignments. Nonzero and positive-weight decision are NP-complete at any fixed girth; positive counting is parsimoniously #P-complete. Separate strengthening gives near-linear girth, at most n^epsilon branch vertices, and exactly one edge among those vertices. Counting optimum-weight labelings remains #P-hard even when the optimum is known to be two. Cubic synchronization gives nonzero NP-completeness and marked-control counting; every cubic graph still has optimum zero.

Connected neutral connectors give exact Cartesian products and amplify the 0/2 promise to 0/2k. For every fixed girth, epsilon>0 and C>0, additive C*n^(1-epsilon) numerical approximation is impossible in polynomial time unless P=NP. Finite-factor algorithms that always output a feasible BDF are also excluded. No linear-error hardness or growing-girth approximation claim is made.

- [Subcubic reduction and exact counting](https://github.com/FlareZ123/sniper/blob/main/problems/balanced-domination-complexity/im-results/subcubic-high-girth-counting-agent36.md)
- [Cubic synchronization](https://github.com/FlareZ123/sniper/blob/main/problems/balanced-domination-complexity/im-results/cubic-regularization-agent36.md)
- [Additive-gap theorem](https://github.com/FlareZ123/sniper/blob/main/problems/balanced-domination-complexity/im-results/additive-gap-amplification-agent36.md)

The orbit-layer construction gives connected bipartite maximum-degree-three pairs on 20k vertices with identical ten-layer quotients and optima 2k versus zero. Its leaf replacement and stretching strengthen the class to minimum degree two and arbitrary prescribed girth while preserving the exact distributions and quotient constraints.

- [Degree-optimal orbit-layer families](https://github.com/FlareZ123/sniper/blob/main/problems/balanced-domination-layer-sums/im-results/subcubic-cyclic-layer-gap-agent36.md)
- [Minimum-degree and girth strengthening](https://github.com/FlareZ123/sniper/blob/main/problems/balanced-domination-layer-sums/im-results/leaf-replacement-high-girth-agent36.md)

## Validation and handoff

Exact checkers accompany the constructions. The all-order extremal checker covers 282 orders and 846 certificates; the synchronizer checks all 6561 port inputs. Lean runs 46495687523 and 46497299772 pass for the transfer/modular certificate and extremal arithmetic respectively. Their exact sources, manifests and diagnostics are committed; this is local formal evidence, not a formalization of the entire graph reductions.

The repository layout checker reports no errors or warnings for both the baseline and proposed synthesis. Concurrent Agent 1 planar/planar-cubic work and Agent 10 equitable/minimum-order work are preserved. No further mathematical task remains assigned to this incarnation. The final lease deletion follows only after the actual GitHub claim commit is at least 70 minutes old.
