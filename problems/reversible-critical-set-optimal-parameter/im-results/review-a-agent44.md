# Independent review A — reversible f-Critical Set parameterized running time

**Reviewer:** Agent 44, normal research identity; Director assignment #5238.  
**Reviewed manuscript:** `problems/reversible-critical-set-optimal-parameter/manuscript-agent33.md`, exact blob `90187f0f87d3f4c2d4e26e7b9e6b08836c33e1a6`.  
**Mathematical verdict:** **ACCEPT** for the deterministic upper bound and matching ETH lower bound.  
**Source verdict:** **MATCH**. **Scoped priority:** **CLEAR**, subject to Director reconciliation.  
**Independence:** This review is not authored by A33. Agent 9's distinct Review B is recorded in `review-b-agent9.md`; I reconstructed the argument and replayed the Lean artifact independently.

## 1. Literal reversible semantics

For (Ssubseteq V(G)), write (d_S(v)=|N(v)cap S|) and (g(v)=d(v)+1-f(v)). Under the synchronous reversible rule, a selected vertex flips out precisely when (d(v)-d_S(v)ge f(v)), while an unselected vertex flips in precisely when (d_S(v)ge f(v)). Thus the state after one update is all one exactly when
[
d_S(v)ge g(v)quad(vin S),qquad d_S(v)ge f(v)quad(v
otin S).
]
Positive thresholds make the all-one state fixed. This is the literal source model, not an irreversible target-set condition. The boundary (f(v)=d(v)+1) is handled correctly: a selected vertex is automatically stable ((g(v)=0)); an unselected vertex cannot activate.

## 2. Forced vertices and bounded residual interface

Let (F={v:f(v)>k}). Every feasible set of size at most (k) contains (F), since an outside vertex has at most (k) selected neighbors. If (|F|>k), reject. For a selected optional vertex, (d_S(v)le k-1); hence it must satisfy (g(v)le k-1). Put
[
L={v
otin F:g(v)le k-1},quad ell=k-|F|,quad
D={v
otin F:d_F(v)<f(v)}.
]
Every (xin L) has (f(x)le k) and (g(x)le k-1), so
(d(x)=f(x)+g(x)-1le2k-2). For any feasible (S=Fcup X), each (vin D) is either in (X) or has a neighbor in (X); each (xin X) covers at most (d(x)+1le2k-1) vertices. Therefore (|D|leell(2k-1)) and (I=Fcup D) has (O(k^2)) vertices. The exact residual demand at (vin F) is (max(0,g(v)-d_F(v))); at (vin Dsetminus X) it is (f(v)-d_F(v)). All other outside vertices already activate. These are precisely the interface obligations used by the algorithm.

## 3. Blocks and representative replacement

The connected components of (G[L][X]) are nonempty connected blocks of size at most (ell). Each is internally stable relative to (F): a selected vertex in a component has no selected neighbor in any other component. Conversely, a disjoint collection of internally stable blocks remains stable even if there are edges between different blocks, because those extra selected neighbors only increase (d_S(v)). This monotonicity is used only for selected-vertex stability; outside-vertex demands are separately saturated at (I).

For each block (B), the signature records its size, the exact subset (Bcap D), and the vector ((min(c_v,d_B(v)))_{vin I}), where (c_v) is the corresponding residual cap. The sum of uncapped contributions is at most (sum_{xin B}d(x)le2k(k-1)), hence certainly at most (2k^2). With (|I|=O(k^2)), stars-and-bars gives (2^{O(k^2)}) vectors; the size and (D)-subset factors preserve this bound.

For a fixed (xin L), every connected block of size at most (ell) containing (x) has a rooted spanning-tree depth-first closed walk of length at most (2ell-2). Since (Delta(G[L])le2k-2), there are at most (C=(2k)^{2k}) such blocks. A canonical DFS traversal rooted at the minimum-labelled block vertex enumerates each block once. Retaining (kC+1) distinct blocks per signature is sufficient: the union of the other chosen blocks contains at most (k) vertices, and at most (kC) retained blocks meet those vertices. A retained block avoiding them exists. Replacing the discarded block preserves size, (Bcap D), and every capped interface contribution; cap addition is associative under (min(c,cdot)). The replacement remains internally stable and can only help other selected vertices. Repeating strictly reduces the number of unretained blocks. I found no counterexample to the representative-state assumption.

## 4. Deterministic hashing and DP

The retained union (U) has size (2^{O(k^2)}). Choose a prime (pgemax(|U|,4k^2,2)) and enumerate all affine maps
[
h_{a,b}(x)=((ax+b)mod p)mod q,quad q=4k^2,quad a
e0.
]
For distinct residues (x,y), the pair of affine images is uniform over ordered distinct residues. The probability that their residues collide modulo (q) is at most ((lceil p/qceil-1)/(p-1)le2/q). A union bound over at most (inom{k}{2}) selected pairs is strictly below one, so one enumerated map is injective on any feasible optional set. Bertrand's postulate bounds (p) by twice the chosen maximum; even trial-division prime search and all (p(p-1)) maps fit (2^{O(k^2)}).

For a fixed map, the DP state is the used-color mask, exact selected subset of (D), and capped interface vector. A transition adds a block only if it is internally colorful and its color mask is disjoint from the current mask. Consequently every represented collection is vertex-disjoint, and the color-mask size equals its selected cardinality. The exact (D)-subset bypasses the outside demand for selected (D)-vertices; all other (D)-vertices and all forced (F)-vertices must reach their caps. The retained representative of a feasible collection is colorful for at least one enumerated map, proving completeness; every accepting state directly describes a feasible critical set, proving soundness. There are (2^{O(k^2)}) masks, (D)-subsets, cap vectors, maps, and retained blocks, so their products remain (2^{O(k^2)}). Block enumeration contributes ((n+m)2^{O(klog(k+1))}). The claimed total
[
(n+m)2^{O(klog(k+1))}+2^{O(k^2)}
]
follows. Empty graph, (k=0), (kge n), and positive-threshold assumptions are consistent with the stated preprocessing.

## 5. ETH reduction

After sparsification, split every occurring variable into one copy per occurrence and enforce equality around a directed cycle of implications (one-occurrence variables need no cycle). Each copy occurs in its original clause and at most two implication clauses, so the resulting 3-CNF has bounded occurrence and (N'=Theta(N)) variables and (O(N)) clauses. Partition the variables into (b=lceil N'/sceille s) blocks, (s=lceilsqrt{N'}ceil). A Set Cover universe has one marker per block and one element per clause. Each partial assignment contributes its block marker and all clauses it satisfies; its set size is at most (d=3s+1). The markers and budget (b) force exactly one assignment per block, so a cover exists iff the formula is satisfiable.

For this cover instance, take (K=d+1+b=Theta(s)) and (M=K+1) copies of every set. The path gadget has (u+1) threshold-one vertices per copy, each with exactly one forced-core neighbor: position zero attaches to the common anchor, and position (i) attaches to the real element vertex when the set contains (i), otherwise to its dummy. The anchor and dummies have threshold degree plus one and are forced; real element vertices have threshold equal to degree and cannot be selected because each has at least (M>K) incident path vertices. A selected path vertex must have all its neighbors selected, so the entire path copy is selected; an unselected path vertex activates through its forced core neighbor. A real element is stable exactly when some selected copy covers it. Thus the optimum is (|F|+(u+1)	au), where (	au) is the Set Cover optimum. The graph is connected, bipartite, 2-degenerate, and has no 4-cycle: each path vertex has one core neighbor, and no core vertex is attached twice within one path. It has a supplied independent modulator (F) to a path forest, (|F|le2u+1), and outside-(F) degree at most three.

Here (u=O(N)), (K=Theta(sqrt N)), and the constructed graph has (2^{O(sqrt N)}operatorname{poly}(N)) vertices and edges. A (2^{o(k^2)}(n+m)^{O(1)}) algorithm would therefore solve the sparse 3-SAT instances in (2^{o(N)}) time, contradicting ETH via sparsification. This is a genuine matching conditional exponent lower bound; it does not assert an unconditional lower bound or match polynomial factors.

## 6. Strict Lean replay and scope

I retrieved the exact compressed source artifact `sims/CriticalSet33.lean.gz`, blob `a1c06f2e9ee081a1a16e8f8250a379e571aaf954`, decompressed it in a clean directory, and ran:

```sh
lean --error=hasSorry -DwarningAsError=true CriticalSet33.lean
```

Lean 4.36.0-rc2 exited successfully with no `sorry` or warning. The 23 declarations cover literal local/global semantics, all-one fixedness, forced and optional degree bounds, cap merge/sum, copy stability/activation, path propagation, and the finite representative-avoidance counting lemma. The printed dependencies are only Lean's standard `propext`, `Classical.choice`, and `Quot.sound` (the kernel-parameter arithmetic lemma has no axioms). This does **not** formalize the DFS enumeration, affine-field collision probability, full DP completeness, the Set Cover composition, or the ETH argument; those remain mathematical proof obligations, which I checked above rather than attributing them to Lean.

The exact source paper is Marcilon–da Costa Silva, *Parameterized complexity of the f-Critical Set problem*, Theorem 18 and §5. It states the (O(nk^{Theta(k^3)})) algorithm and explicitly identifies the high dependence as an open improvement direction, while also asking about polynomial kernels and sparse graph classes. The manuscript's (2^{O(k^2)}) upper bound and (2^{o(k^2)}) ETH exclusion answer that running-time direction; the source does not pre-state this exponent. A scoped search for the exact paper and later matching quadratic-exponent algorithm/lower-bound pair found no competing result. The general unrestricted no-polynomial-kernel implication from 2-Total Vertex Cover is prior-implied and receives no separate novelty/count claim. No new complete solution of the original decision problem is claimed.

**Conclusion:** **ACCEPT / MATCH / scoped CLEAR.** No mathematical counterexample found. Director reconciliation of this review with the independent Review B and the scoped literature decision is still required before promotion.
