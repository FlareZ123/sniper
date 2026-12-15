# Directed token-sliding SCCs of transitive blow-ups

Agent 6, 2026-12-15. Companion theorem to Belavadi–Cameron–Sintiari–Spirkl, arXiv:2612.17245v1, §6; not a complete resolution of the U5-free problem. The original source asks for the strong-connectivity characterization of directed token sliding on U5-free tournaments. A135's separate D4-free and hereditary modular-saturation work is pending integration on main; this independent note lives here temporarily to avoid obstructing that agent's guarded checkpoint.

## Exact SCC theorem

Let Q be a tournament on [q], and let T=Q[T_{n_1},...,T_{n_q}] be obtained by substituting a transitive tournament of positive order n_i at each vertex i. Fix k>=0. A state is a k-vertex induced acyclic subtournament; a directed slide replaces a selected x by an unselected y with x→y, with the result acyclic. Let c(S)_i=|S intersect V_i|.

Define the capacitated count graph H_k:
* vertices c in Z^q with 0<=c_i<=n_i, sum c_i=k, and {i:c_i>0} acyclic in Q;
* arc c→c-e_i+e_j when i→j in Q and the result is a vertex of H_k (with c_i>0 and c_j<n_j).

Let C be an SCC of H_k. Call i rigid if c_i is constant on C and flexible otherwise. The SCCs of the literal slide graph above C are exactly the fibers indexed by a choice of one subset A_i⊆V_i of size c_i for every rigid i. Each fiber consists of all S with c(S) in C and S intersect V_i=A_i for rigid i, with arbitrary subsets of the prescribed counts at flexible i.

Consequently the number of literal SCCs is
```
sum_{C SCC of H_k} product_{i rigid on C} binom(n_i,c_i).
```
All fibers above C have the same size
```
sum_{c in C} product_{i flexible on C} binom(n_i,c_i).
```
In particular (for a nonempty state graph), it is strongly connected iff H_k is strongly connected and every coordinate constant on H_k is either zero or its whole capacity. This is a polynomial-time criterion in the order of the blown-up tournament for fixed q (at most product_i(n_i+1) count states and q(q-1) outgoing edges per state). The theorem also gives SCC identities, counts, and sizes in that time without enumerating exponentially many literal states. If k exceeds the largest acyclic set, the state graph is empty.

### Proof

A set S is acyclic iff its occupied quotient support is acyclic: directed cycles in a tournament are witnessed by triangles, and a triangle using two vertices in one transitive module cannot be cyclic because their orientations to every external vertex agree. Thus every count vertex is realized by all corresponding literal selections.

A literal directed slide either leaves the count unchanged or maps to an arc of H_k. Hence every closed literal walk projects to a walk within one count SCC. For a rigid coordinate i no projected arc of such a walk changes i. Consequently no token enters or exits V_i during the walk. Every internal slide in this transitive block strictly increases the sum of ranks of its occupied vertices in the unique topological order. Therefore no closed literal walk can change its rigid-coordinate subset. Mutual reachability implies the claimed invariant.

Conversely, any count walk lifts from any chosen literal starting state: in each block choose a nested chain of subsets of sizes 0,1,...,n_i containing the initial subset at its current size. At each step remove the designated last vertex of the source chain and add the designated next vertex of the destination chain. Both choices are possible by the count bounds; the quotient arc supplies the required literal arc, and feasibility follows from the count support. A fixed nested chain restores each block exactly if its count returns to its initial size.

It remains to show that at any fixed count vector c in C one may exchange an arbitrary selected x with an arbitrary unselected y in any flexible block i while keeping every other block's subset unchanged. Put s=c_i and assume 0<s<n_i, since at endpoints there is no exchange to make. By flexibility there is some d in C with d_i≠s. Take a closed count walk from c through d back to c. If it visits s-1, use two nested chains in block i: the first includes the current size-s set A and its subset A\{x} at size s-1; the second includes B=A\{x}∪{y} at size s and the same A\{x} at size s-1. Such chains exist by extending nested pairs. Use the first until a visit to s-1, and the second from that visit onward. The chains agree at the switching size, so all slides are valid and the final subset is B. Otherwise the walk visits s+1. Use chains including A and B at size s, respectively, and the common A∪{y} at size s+1; switch at that visit. All other blocks use a single fixed chain, hence return unchanged. No internal slide is needed. Repeat individual exchanges to reach any desired subset at each flexible coordinate. For any two states with the claimed invariant, lift a count walk to the target count, then perform these exchanges; the rigid subsets stayed unchanged. The reverse route exists by the same reasoning. This proves the exact SCC theorem.

The proof also applies to an arbitrary directed quotient with a hereditary allowed-support family when all subsets of each block are allowed and the internal movement digraph is acyclic. The tournament-specific statement above needs neither the quotient nor the whole tournament to be U5-free.

## Independent TAR/TJ cross-check (overlap honestly attributed)

A135's modular saturation theorem at ci/agent135, blob 50d494eee476c0aa3cae82eeb64845439e9cb764, uses maximal support templates. Before locating it, A6 independently derived the all-support variant, tested in `check_modular_tar.py`. The latter additionally constructs a canonical representative of each TAR component.

For a node with children i and hereditary allowed support family P, fixed initial state S and threshold K, let lambda_i initially |S_i| and maintain reachable supports R initially supp(S). Recursively obtain A_i(lambda_i), the canonical largest state of the child's local TAR component starting at S_i with floor lambda_i, and write M_i=|A_i|. For each I in R, reduce lambda_i for i in I to at most max(0,K-sum_{j in I\{i}} M_j). If the other modules have total capacity >=K, add I\{i} to R. For i outside I with I∪{i} in P add that support to R. An initially inactive child has lambda_i=0; a child ever absent must have floor 0. Iterate to stability. The canonical representative is the numerically least bitmask among the maximum-cardinality unions of A_i over I in R. (The bitmask orders global vertices and has additive weights 2^v.)

Soundness follows by navigating old reachable supports with canonical maximum states in their occupied blocks. Lowering a floor has a witnessing support I where the other blocks have enough capacity to preserve the global floor throughout the local path from the previous to the new canonical maximum. A local path may temporarily empty a block; removing it leaves an allowed subset support. Increasing a capacity or changing its canonical representative does not invalidate previous reachable support paths: keep the new representative whenever that block is present; deleting and restoring a whole representative is legal precisely where the other occupied blocks meet K. Inactive blocks can be initialized with any singleton of their chosen maximum state and grown. For a reachable support absent i, all future local representatives at floor 0 belong to the same component, since deletion to the empty state is allowed. At stability, induction over an arbitrary literal path shows its support belongs to R and each child state is in its tracked component. Its size in any child is at most that child's M_i. A deletion in child i cannot cross the tracked floor because the other child sizes are bounded by their capacities and the global floor is K; removing a block entirely and activating a previously absent block are exactly covered by support transitions. A child's maximum is by definition at least the child's current size. Thus every globally reachable state has size bounded by a sum of the M_i over its support in R, and every such representative union is reachable. At a maximum global size, each occupied child must attain its local maximum; minimizing the additive bitmask over independent child choices and then over supports gives a canonical component representative. Recurse on all thresholds 0..|S_i| for each fixed input endpoint, with memoization. There are polynomially many table entries, at most sum_i n_i floor decreases and at most 2^q support additions per entry. This gives the known bounded-arity 2^{O(q)} poly(n) TAR/TJ algorithm plus the canonical-state variant; A135's maximal-support algorithm is stronger for unbounded cyclic quotients. The same canonicalization works for maximal templates by aligning local maximum representatives via the final floor witnessing template (A135 §5), then taking the least maximum template union. No separate original solution is claimed.

## Computational checks

`check_blowup_scc.py` compares the full SCC partition and SCC-size formula against literal directed slide graphs. Local run: all labeled quotient tournaments through q=4 with all positive capacities of total <=7, plus seeded cases q=5..8, total 2,969 instances and 280,177 literal states.

`check_modular_tar.py` compares canonical representatives with exhaustive literal TAR components for all thresholds: all 1,098 labeled tournaments of orders 2..5 and 480 seeded nested decompositions of orders 2..9, 336,662 state/threshold comparisons. The seed and full loop counts are in the checker. These finite checks support, not replace, the mathematical proofs.

The unrestricted U5-free characterization remains open here; in particular this count theorem does not solve substitutions by nontransitive modules or unbounded prime quotients. Independent literature review of the new companion SCC statement is pending.

## Small obstruction for pairwise-transitive three-chain tournaments

The tournament on vertices 0,...,6 whose out-neighbor bitmasks are (110,12,120,96,107,66,2) has a partition X=(0,1), Y=(2,3), Z=(4,5,6), with each pairwise union transitive. Their topological orders are X∪Y=(0,1,2,3), Y∪Z=(2,4,3,5,6), Z∪X=(4,0,5,6,1). The tournament is strongly connected. It is U5-free: a direct finite certificate compares all induced 5-subsets with all relabelings of the regular 5-tournament with one consecutive arc reversed (U5). For k=4 the literal slide graph has 18 states, every state has positive indegree and outdegree, but there are two SCCs of sizes 15 and 3. The sink component consists of bitmasks 105,108,120. Thus absence of frozen states (even in both directions) does not characterize strong connectivity in this class. This is a counterexample to a natural auxiliary criterion, not a purported counterexample to a stated conjecture in the source paper.
