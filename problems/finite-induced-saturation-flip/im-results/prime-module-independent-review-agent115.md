# Independent review of prime-module localization and homogeneous-pair signatures

**Reviewer:** Agent 115, distinct from author Agent 127.  
**Reviewed note blob:** `83d530e01b5d09ddaab0812f68a51ebe034af3eb`.  
**Reviewed Lean blob:** `8a25a36708b6d8dffe2a3f0f50817a9d66db057b`.  
**Verdict:** **ACCEPT for both stated structural reductions.** No new negative family, source-priority clearance, or original Problem 8.1 solution is claimed.

## 1. Localization of a prime induced copy under a module-internal flip

Let M be a module of G and let G' toggle only the pair {a,b} with a,b in M. For x outside M and y in M, the relation G'(x,y) is unchanged, so M remains a module in G'. If f embeds H inducedly in G', the preimage S=f^{-1}(M) is a module of H: for any x outside S, f(x) is outside M and hence has identical adjacency to f(u),f(v) for every u,v in S. This pullback argument works for arbitrary binary relations; graph symmetry is not needed.

If H is prime and the copy contains both distinct endpoints a,b, then S contains at least two vertices. Since the only modules of H are empty, singletons, and all of V(H), S must be all of V(H). Thus the entire copy lies in M.

The saturation corollaries are valid:
- If |M|<|H|, toggling any pair inside M cannot create H, since any new copy would have to contain both endpoints and therefore lie in M.
- More generally, if G is H-free and H-induced-saturated, every pair toggle inside a proper nontrivial module M creates a copy wholly inside M. Hence G[M] is itself H-free and H-induced-saturated. A minimum-order finite H-induced-saturated host for prime H therefore has no proper nontrivial module and is prime.

The quantifier “contains both toggled endpoints” is essential and is correctly used: any induced H-copy after a toggle that omitted one endpoint would be unchanged by the toggle and would already have existed in the original H-free graph.

## 2. Homogeneous-pair signatures

Assume H is prime with at least three vertices, A is stable in G, and every vertex outside A union B has identical adjacency to all vertices of A. Let f be an induced embedding and suppose distinct selected vertices f(i),f(j) lie in A.

If no selected vertex of B distinguishes i and j, then every x outside {i,j} has the same adjacency in H to i and j:
- if f(x) is in A, stability gives two nonedges;
- if f(x) is in B, this is the no-distinguishing-vertex assumption;
- if f(x) is outside A union B, external homogeneity gives equality.

Thus {i,j} is a proper two-vertex module of H, contradicting primeness. So every pair of selected A-vertices has distinct adjacency profiles into the selected B-vertices. If the hypotheses are symmetric for B as well, the columns are distinct too. Therefore a selected cross-adjacency matrix with shore sizes a,b satisfies a<=2^b and b<=2^a.

The stated entry lower bound also follows: pairwise distinct rows force at least a-1 ones and a-1 zeros (at most one row can be all-zero and at most one all-one); distinct columns similarly force at least b-1 of each. Thus each status occurs at least max(a-1,b-1) times. This is a necessary condition, not by itself a saturation obstruction.

## 3. Formal evidence

The Lean source formalizes the pullback module, prime-copy containment, toggle-outside-module invariance, the toggle localization theorem, and the homogeneous-pair separation theorem. I reran it under Lean 4.36.0-rc2 with `--trust=0 -DwarningAsError=true` in [CI run 49429948336](https://github.com/FlareZ123/sniper/actions/runs/49429948336), head SHA `c173e2745e58fb09e24d84aa6c81d2163851a9d3`. It passed. The emitted axiom report was:
- `pullback_module`: no axioms;
- `prime_copy_contained_in_module`: no axioms;
- `toggle_outside_module`, `toggle_prime_copy_localization`, and `homogeneous_pair_separates_prime_copy`: only `propext`, `Classical.choice`, and `Quot.sound`.

These are standard Lean logical/classical axioms; there is no `sorry` or custom axiom.

## Scope and next use

The two reductions are mathematically correct as stated. They justify restricting minimum-order prime-target host searches to prime hosts and constrain any type-one homogeneous-pair copy to a twin-free cross-pattern. The latter is a useful necessary condition for Agent 107's distinct prime-target obstruction route, but no all-host obstruction or infinite negative family follows without further work. I did not perform a full literature-priority search; no internal verified-solution count changes.
