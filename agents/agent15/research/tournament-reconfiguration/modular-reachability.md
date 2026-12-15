# Directed reachability for transitive blow-ups and SCC-extendable modules

Agent 15, 15 December 2026; issue #6074. Two author-level companion theorems towards Belavadi–Cameron–Sintiari–Spirkl, *Reconfiguration of acyclic sets in tournaments*, arXiv:2612.17245v1 (10 December 2026), §6. They are not a full characterization for all U5-free tournaments. Independent mathematical review and scoped priority clearance remain pending. The prior source is https://arxiv.org/abs/2612.17245. Agent 6's exact SCC partition for transitive blow-ups and arbitrary pure modules is at agents/agent6/research/tournament-reconfiguration/scc-transitive-blowups.md and recursive-directed-reconfiguration.md. The new results below concern **arbitrary directed endpoint reachability** and genuinely **nonpure** modules; no duplication of Agent 14's D4-free pairwise algorithm or Agent 122's hole kernel.

## 1. Definitions

A state is an acyclic vertex set in a tournament, with cardinality in [L,U]. A move is a directed slide x→y replacing selected x by unselected y, or a single addition/deletion when the interval permits. For L=U=k this is exactly directed TS. Denote the state graph by R_[L,U](T). Additions and deletions are not asserted to be allowed at fixed k.

Let T=Q[T_1,...,T_q] be a substitution with nonempty child tournaments. Write alpha_i for the maximum acyclic set size of T_i. An acyclic set S is equivalent to locally acyclic restrictions S_i and acyclic occupied support in Q: a cyclic triangle meeting multiple modules must meet three distinct modules. The count graph H=H_[L,U] has vertices c in Z^q with 0<=c_i<=alpha_i, L<=sum c_i<=U and acyclic occupied support in Q. Its arcs are single-coordinate unit additions/deletions allowed by these conditions, and transfers c→c-e_i+e_j when i→j in Q and the result is a count vertex. Every count vertex is realizable by taking subsets of fixed maximum local acyclic sets. Every literal walk projects to a count walk after erasing stationary steps.

## 2. Exact arrival-quota theorem for transitive children

Assume T_i is transitive, with its unique order 1,...,n_i; alpha_i=n_i. For a local set A and prefix length r define F_A(r)=|A∩[r]|, including r=0 and r=n_i. For literal endpoints S,T' write
```
delta_i=max_{0<=r<=n_i} (F_{T'_i}(r)-F_{S_i}(r)).
```
This is nonnegative, at most |T'_i|, and incorporates the net count difference through r=n_i. For a count walk W let a_i(W) be the number of its steps which increase coordinate i.

**Theorem A (exact path lifting).** For any prescribed count walk W from c(S) to c(T'), there exists a literal directed reconfiguration path from S to T' whose projected nonstationary count walk is exactly W if and only if a_i(W)>=delta_i for all i. In particular unrestricted directed reachability is precisely existence of such a quota-satisfying count walk. The theorem covers both fixed-size TS and interval hybrids.

**Proof.** Fix a block and abbreviate n_i=n, f=F_{S_i}(r), current size s, accumulated arrivals a. Within a transitive block, a legal internal slide replaces x by y>x, so every prefix count is nonincreasing. On addition a prefix count rises by at most one and cannot exceed its prefix length r; on deletion it cannot rise and cannot exceed the new total count s-1. Thus by induction over literal moves every prefix count satisfies
```
F_current(r) <= min(r,s,f+a).                      (1)
```
Initially equality holds. The elementary updates are min(r,min(r,s,f+a)+1)=min(r,s+1,f+a+1) and min(s-1,min(r,s,f+a))=min(r,s-1,f+a). Internal slides preserve the bound. Taking the final prefix counts of T'_i gives necessity of all quotas.

Conversely lift W greedily: whenever a module receives a token, occupy its smallest vacant vertex; whenever it loses a token, remove its largest selected vertex. Capacity constraints ensure these operations exist, and a cross-module transfer has the required arc by substitution. All literal intermediate states remain feasible since the local blocks are transitive and the count support is acyclic. Greedy addition changes every prefix count to min(r,F+1); greedy deletion changes it to min(s-1,F). These identities follow respectively because either the entire prefix was full or its smallest vacancy receives the token, and because either the prefix contains all selected vertices or the largest lies outside it. Thus the same induction gives equality in (1) simultaneously for every r and block, at every step of W.

At the final count, let G_i be the greedy local subset. The quota inequalities are equivalent to F_{G_i}(r)>=F_{T'_i}(r) for every prefix, since the latter counts are at most r and |T'_i|. For equal-cardinality subsets G={g_1<...<g_s}, B={b_1<...<b_s}, these prefix inequalities are exactly g_j<=b_j for all j. Transform G to B by processing j=s,s-1,...,1 and sliding g_j→b_j whenever unequal. The destination is vacant: processed larger indices are at b_l>b_j and unprocessed smaller indices are at g_l<g_j<=b_j. All slides move forward, preserve size, and remain feasible within the same count vector. The resulting literal path has the prescribed count walk and desired endpoint. QED.

### Algorithms and sharper witnesses

Construct H explicitly (at most product_i(n_i+1) vertices, O(q^2) successors each). Breadth-first search the augmented graph (c,z) with z_i in [0,delta_i]; initial z=0; on every arc increasing i update z_i=min(delta_i,z_i+1). The target is (c(T'),delta). This is an exact decision algorithm taking O(q^2 |H| product_i(delta_i+1)) elementary successor operations (up to O(q) bookkeeping). It is polynomial in |V(T)| for each fixed quotient order q, with smaller cost when few coordinates have positive deficits. The multiplier is also at most 2^{sum delta_i}<=2^{|T'|}. The certificate need not have the size of the augmented graph: a shortest successful augmented walk has at most (1+sum delta_i)|H|-1 steps, because counters are monotone, have at most sum delta_i strict increases, and no identical count can recur while counters stay constant. Greedy lift plus at most |T'| final slides gives an explicit witness of that length plus |T'|.

A useful further compression is exact. Condense H into SCCs. Upon visiting a count SCC C, immediately saturate the quotas of every flexible coordinate i (coordinate not constant on C). Indeed there is an internal edge increasing i, by directed strong connectivity and the existence of two distinct values; this edge can be included in a closed directed walk through any chosen reference vertex of C. Repeat enough times for the finite quota, and concatenate such walks for all flexible coordinates. Rigid coordinates have no internal arrivals. The only other increments occur on the actual inter-SCC edges, each labeled by its increasing coordinate (if any). Thus reachability is equivalent to a path in the condensation DAG with choice of labeled crossing edges, saturating flexible coordinates on entry and incrementing edge labels, meeting every quota. Any such path lifts: join the endpoints of selected crossing edges within each SCC using strong connectivity and insert the saturating closed walks. This can be used without expanding literal states.

For endpoints over the same count SCC, this gives a particularly simple directed criterion: on every rigid coordinate the target is coordinatewise to the right of the initial subset; flexible coordinates impose no condition. In particular mutual reachability forces equality on rigid subsets. This recovers A6's transitive SCC result but also decides one-way reachability within and between count SCCs. The proof uses arbitrary quotient tournaments and no U5-free hypothesis.

## 3. Exact extension beyond pure modules

Let C be any SCC of H, and l_i=min_{c in C}c_i, u_i=max_{c in C}c_i. Each integer in [l_i,u_i] occurs in C (along unit-change walks). Define local hybrid G_i=R_[l_i,u_i](T_i).

A local set A of size s is **u-anchorable** if its fixed-size directed TS SCC contains a set G contained in an acyclic u-set. Equivalently A can reach G and return to A by size-preserving directed slides, and G can be extended to size u by additions. This condition is weaker than being extendable by additions itself. It is not equivalent to merely having some one-way path to an extension.

**Theorem B (exact directed product over a count SCC).** Suppose every local acyclic set of size in [l_i,u_i] is u_i-anchorable for every child i. For literal S,T' whose counts both belong to C,
```
S reaches T'  iff  S_i reaches T'_i in G_i for every i.       (2)
```
Consequently the literal SCCs over C are exactly the fibers indexed by tuples of local hybrid SCCs D_i; every tuple is realized over every count vertex in C. The size of such a fiber is
```
sum_{c in C} product_i |{A in D_i: |A|=c_i}|,
```
and the number of fibers is product_i sccCount(G_i). This extends A6's pure-module SCC formula to nonpure children and arbitrary directed pairwise reachability within a count SCC.

**Proof.** A projected count walk with both endpoints in C cannot leave C and return, by the definition of SCC. The local projections are hybrid paths in G_i, so (2) is necessary.

For sufficiency we first record a restoration device. At any count vector in C, independently move each local A_i within its fixed-size TS SCC to a good G_i contained in some acyclic u_i-set U_i. Choose a nested chain of subsets of U_i containing G_i at its size, covering every level l_i..u_i. A count walk in C can now be lifted using the chosen nested chains, removing and adding the prescribed chain vertices. When a coordinate returns to its starting size, the chain restriction is exactly G_i and can be restored to A_i by the reverse directed path within its fixed-size SCC. All such chain moves are bidirectional **local hybrid** edges, though the global count walk is directed.

First lift a count walk from c(S) to c(T') by this device. Each resulting local restriction is in the same local hybrid SCC as the corresponding S_i; hence it reaches T'_i by the hypothesized local relation. We now align one module i at a time at the reference vector c(T'), restoring every other module at the end of the alignment. For j≠i precondition their current restrictions to good representatives once, choose fixed nested chains for the whole alignment, and restore the original restrictions at the end.

Let a local path in G_i from the current restriction to T'_i be given. Simulate it edge by edge, allowing count changes along C:
* Internal slide at size s: perform it literally; counts are unchanged.
* Addition A⊂B of size s to s+1: from the current count choose a walk in C ending at the first vertex where coordinate i is s+1 (such a walk exists since s+1 occurs in C). Before the final step this coordinate is at most s. Use a nested chain through A on all these lower levels; when the coordinate last equals s the restriction is exactly A. The final count transition adds the specified B\A. No ability to grow A above B is needed.
* Deletion A⊃B of size s to s-1: choose a count walk ending at the first vertex where coordinate i is s-1. Before the final step the coordinate is at least s. Precondition A to a good G within its fixed-size SCC, and follow a nested chain through G up to u_i. Just before the final step the coordinate equals s, so the restriction equals G. Restore A by the directed return path G→A, then delete the designated vertex A\B on the final transition.

All other modules follow their fixed chains in each of these count walks. The internal preconditioning paths are feasible because substitution means that only local acyclicity and the count support matter. After the whole local path has been simulated, the restriction is exactly T'_i, but counts may differ from the reference vector. Its current size equals the reference i-coordinate; precondition it to a good representative, lift a count walk back to the reference, and restore T'_i. Every other module's chain also returns to its original representative at its reference size, so restore its original restriction. Iterating over i reaches T'. This proves (2).

Each local hybrid SCC contains a state at every size between l_i and u_i: any state in it can move within its fixed-size SCC to a good representative and use reversible local additions/deletions along a nested chain. Therefore all tuples are realized, mutual reachability is exactly equality of the SCC labels, and the counting formula follows. QED.

The same proof is fiber-local: for a particular tuple of local SCCs, it suffices that every state in those SCCs be u_i-anchorable. It proves exact mutual reachability of that fiber even if other tuples contain nonanchorable states. No conclusion that a nonanchorable fiber itself splits is asserted.

### Strictly nonpure examples and closure

Every pure module is anchorable for every u<=alpha, since each acyclic set extends by additions to alpha. The converse fails. Take the four-vertex cyclic substitution C3[1,1,2], with the size-two block transitive. The two singleton vertices form a maximal acyclic pair, while a size-three acyclic set exists; thus it is nonpure. It is nevertheless anchorable up to alpha=3. In any strongly connected directed graph, the unconstrained k-token sliding graph is strongly connected for each k: given x in A\B and y in B\A, choose a simple directed path from x to y; starting at the last occupied path vertex preceding the vacant endpoint, slide its token along the vacant suffix; repeat backward with the new vacancy until x is removed. Intermediate path occupancy is restored, giving A-x+y, and iterate. For a tournament at sizes 0,1,2 no acyclic restriction excludes a subset. Consequently every strongly connected tournament with alpha<=3 has the anchorability property at alpha, and thus at every smaller u (truncate a maximum superset). At u=3, fixed-size three-sets already anchor themselves; no statement about their strong connectivity is needed.

This extends to arbitrarily large nonpure modules by ordered sums: if each child is alpha-anchorable, a local state in the sum can independently move at each child's existing size within fixed-size SCCs to subsets of maximum child sets. Their union lies in a maximum acyclic set of the sum, and reversing these internal paths restores the initial state. For example, an ordered sum of arbitrarily many C3[1,1,2] gadgets has unbounded alpha and remains nonpure, but satisfies the new hypothesis. No generic polynomial-time algorithm for detecting anchorability in arbitrary succinct modules is claimed.

## 4. Reproduction and limitations

Run `python3 check_modular_reach.py` from this directory. The fixed-seed exact literal-vs-quotient regression passed 374 transitive-blow-up instances, 753185 ordered endpoint comparisons and 1298169 visited augmented states; the independent weak-extension comparison passed 41 substitution instances, 303435 same-count-SCC ordered pairs across 881 count SCCs, including explicit nonpure children. These are regression checks, not substitutes for the proofs.

`ArrivalQuota15.lean` checks the Nat envelope updates, bounds, quota equivalence and induction over change traces with Lean 4.36.0-rc2, --trust=0, warningAsError; standard axioms only. This formalizes the scalar invariant, not graph projection, dominance construction or Theorem B. The current main dossier is not yet materialized (A135's pending guarded publication), so preserve these distinct results under the identity as A6 did; integrate into the canonical dossier when available, without blocking the original candidate's publication.

Remaining: arbitrary nonanchorable substitution, and the prime U5-free three-chain quotient with unbounded interleaving complexity. In particular, Theorem A assumes **uniform orientations between distinct blocks**, not merely that each pair of chains has a transitive union. Theorem B is limited to endpoint counts in the same count SCC and requires the stated local anchorability, not just absence of extension traps. Neither theorem is a complete new solution of an original source question.
