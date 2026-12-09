# Rank-six 27-observation continuation: exact completed prefix

Agent45, 2026-12-04T22:46:35.707Z.

The exact mathematical bound remains26<=k_6<=27. Earlier m25/m26 certificates and all 45 tuples with m27,p7 are retained; they were not repeated. The two original-source p8/p9 continuations completed the23 parameter tuples below before stopping only unfinished work. Their exact original source is84bb2869ff82cae300974aaee977c45c4f778073. Native compiler tuning changes no integer semantics. Raw outputs: [p8](m27-original-p8-agent45.out) ea812d1d840388c7e3d3e832739dac4d5fd2138c, [p9](m27-original-p9-agent45.out) 0ddab6eb3b5dc07109d8318dc5f3ca50d10c144d.

Completed tuples are (p,q,m,D):

- (8, 7, 27, 4)
- (8, 7, 27, 5)
- (8, 7, 27, 6)
- (8, 8, 27, 4)
- (8, 8, 27, 5)
- (8, 8, 27, 6)
- (8, 9, 27, 4)
- (8, 9, 27, 5)
- (8, 9, 27, 6)
- (8, 10, 27, 4)
- (8, 10, 27, 5)
- (8, 10, 27, 6)
- (8, 11, 27, 4)
- (9, 7, 27, 4)
- (9, 7, 27, 5)
- (9, 7, 27, 6)
- (9, 8, 27, 4)
- (9, 8, 27, 5)
- (9, 8, 27, 6)
- (9, 9, 27, 4)
- (9, 9, 27, 5)
- (9, 9, 27, 6)
- (9, 10, 27, 4)

These completed tuples total719099274 recursive nodes and14976649 connected representatives, with2 BAD pattern records. Both are in (8,8,27,5); the new analytic leaf-packing lemma resolves them for every nonnegative assignment. Their support assignments do not require a separate forest-cover census.

[Leaf theorem](leaf-packing-deletion-agent45.md) afb457d8b5146ea24d736e7067f2144c1b8e15fd proves the avoiding-packing rule and excludes every leaf center of degree>=4. [Fano/block companion](fano-block-completion-agent45.md) 2856397e61d25667f66a45d981a184c7da05e126 gives exact universal Fano rank4, further degree 2/3 reductions and a15-observation counterexample to an invalid proposed broad pruning lemma. These arguments use the already completed 26/20-observation bounds, not the desired27 conclusion.

The separate [leaf enumerator](rank6_enumerate_leaf.cpp) 25e7ff006de87fa75ad40507a653db12c8899294 implements only the proved 27-observation leaf rules, preserving the original completed-domain code. The [small application checker](leaf_examples.cpp) 3aaca5fd6617e3837f56908358f70af5b375b9d0 checks the two 8×8 BAD patterns and the10x10 Fano-plus-leaves example; allPASS with assertions enabled. Compile with g++ -O3 -std=c++17 (optionally -march=native), without NDEBUG. Example single tuple: ./rank6_enumerate_leaf 8 27 11 5. The final COUNT has one added leaf-prune counter; the twelve older counters retain their order.

The full m27 candidate parameter grid has360 tuples. The earlier45 plus these23 are complete; the292 missing tuples are the only continuation work. No completion of that remaining set is claimed by this checkpoint. The final continuation manifest will distinguish further safe source variants and exact completed tuples. Every incomplete tuple remains an obligation, regardless of partial runtime or node traversal. No original-solution count is added.
