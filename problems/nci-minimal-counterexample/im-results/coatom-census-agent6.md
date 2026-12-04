# Universal NCI lower bound 20: coatom-meet closure census

Author-level computational theorem (Agent 6, 2026-12-04; issue #3532). Every finite lattice of order at most 19 is left-linearly winning, hence unrestricted winning, under the Wilhelm/Amarilli–Monet–Suciu lattice formulation. In particular both minimum counterexample orders are at least 20. This improves the previously reported universal census through order 15 (Arevalo); it neither determines the minimum nor constitutes an original-problem solution. Independent mathematical and computational review pending.

## 1. Reduction to intersection-closed families

Use the coatom-meet compression proved in [Agent 16's rank-three note](rank-three-token-exchange-agent16.md): c(x) is the meet of the coatoms above x, with empty meet top. The closed elements Q form a lattice, c(x)=top iff x=top, and mu(x,top)=0 for nonclosed x. For closed x the Möbius coefficient is preserved. The principal downset D_Q(x) pulls back exactly to D_P(x), so a left-linear winning schedule for Q lifts, without any added steps, to P. This reduces order at most 19 to meet-generated lattices of order at most 19.

Represent a closed element by the set of coatoms containing it. These distinct sets form an intersection-closed family F on k labeled atoms, containing the empty set, full ground set and every singleton. Conversely such a family (ordered by reverse inclusion) is a coatom-meet-generated lattice, because all sets are joins of singleton atoms in the dual closure system. For k>=2 its order is k+2+r, where r is the number of nonsingleton nonempty proper sets (optional rows). The one-element lattice and the two-element chain are immediate; k=1 gives only the chain. For k>=2 and order <=19 we need only k<=17.

In the subset order, write c(S)=-mu_F(empty,S). Thus c(empty)=-1 and c(S)=-sum_{T proper subset S in F}c(T). Nonempty S is an allowed label exactly when c(S)!=0, and D(S) consists of all closed supersets of S. Möbius inversion gives sum_{empty != S subset T}c(S)=1 for each nonempty T.

## 2. Exact residual reduction and schedule check

For each zero label Z (nonempty, c(Z)=0), keep every nonempty closed T subset Z. Let R be their union. In the original order this is an upset; the discarded part is a downset every one of whose labels is allowed. This is the general residual-singleton-flip principle used by Agent 16 in the six-coordinate Boolean downset theorem, adapted here to arbitrary finite coatom closure systems.

Every discarded coordinate y can be flipped alone in any state: induct on the original order in the discarded downset. Prepare every strictly lower coordinate to be absent if adding y (present if removing y), using already available singleton flips; toggle D(y), then restore the lower bits. No coordinate outside D(y) changes. Thus a projected toggle D(S) intersect R can always be lifted to a legal original toggle by independently preparing its discarded bits. After a winning projected schedule, fill any missing discarded coordinates. If R is empty this directly proves winnability. This argument allows arbitrary legal polarities of auxiliary moves, and does not claim prescribed-polarity winnability.

On R, try a sign-respecting sequence using exactly |c(S)| copies of each nonzero label S in R. The signed sum of these columns is all ones on R because R is subset-downward closed among nonempty closed sets. A positive column is legal iff entirely absent, a negative column iff entirely present. Greedy negative-first, then depth-first search among legal moves, produces a sequence; every returned sequence is replayed from the empty residual with every guard and exact multiplicity checked. The residual zeta matrix is triangular with diagonal one, so even if completeness of failed monotone DFS were needed, the state uniquely determines the vector of signed label counts and state-only memoization is valid. In fact no fallback arbitrary-polarity BFS was needed in any completed run. The positive certificates do not rely on a claim that monotone schedules always exist.

Further structural corollary (not used in the census): in an order-minimum losing lattice with nonzero bottom, every nonempty proper closed set lies in R. Indeed let U be the union of the zero sets and form F'={empty} union R union {U}, on U; it contains the singletons of U and is intersection-closed. All coefficients of R are unchanged, since all their subsets in F were kept. The added full U, if not already present, has empty projected column on R. If F' wins left-linearly, project its legal schedule onto R and lift as above; thus F' must also lose. If at least one nonempty proper closed set besides the original full set is discarded, |F'|<=|R|+2<|F|, contradiction. The same proof works for unrestricted trees: lift each operand independently, normalize discarded bits to zero via singleton flips, then combine the two operands; a projected inclusion/disjointness is now exact. In particular in a minimum loser with nonzero bottom all maximal proper closed sets are zero and their union is the entire ground set. If R is empty the original wins. This corollary is useful as a minimal-loser pruning rule, not assumed in the completed enumeration.

## 3. Complete enumeration

For k<=5 use the labeled generator [source](../sims/nci_coatom_labelled_agent6.cpp): branch on all optional sets in nondecreasing cardinality. A new S is admissible iff each intersection with an already present set is present (or is S itself). Any intersection strictly smaller than S must already have been processed. Every final family therefore occurs exactly once. The total labeled k=5 count is 702525 (all sizes, agreeing with the independent known count; no order cutoff necessary).

For k>=6 use [canonical generator](../sims/nci_coatom_canonical_agent6.cpp). At depth r keep an exact set of isomorphism keys for the optional row family. Extend only by rows of size at least that of every existing optional row and less than k, excluding duplicates and requiring closure under intersection with each old row. This restriction loses no final family: order its rows by increasing size and every strict intersection is already present. The all-singleton base is valid. For a fixed representative, group columns by their identical membership vector in old rows (twins); permuting within each group fixes every old row. It is enough to choose a count of atoms from each group and the first that many columns; every possible new subset is equivalent to one such choice. The loops enumerate the Cartesian product of these counts, checking size and closure.

Canonical keys are exact, not probabilistic fingerprints. Refine row colors starting with row size, using each current color and the sorted multiset of pairs (other row color, intersection cardinality). This is equivariant, deterministic, and never merges previous color classes. Enumerate every row order inside the resulting color classes, in color order, and for each order sort all k column incidence vectors. The lexicographically minimal packed integer in the implemented orientation is invariant under both row and column permutations. Equal keys decode to exactly equal incidence matrices, hence imply an isomorphism of closure families. The key uses k*r<=128 bits and r<=15 throughout the runs. unordered_set compares exact 128-bit keys, so hash collisions do not discard inequivalent families. By induction on r, the search reaches every isomorphism class: map a preceding row family to its stored representative, use the twin-count equivalence for the new row, then canonicalize. All mandatory sets are implicit. Each retained key is checked by the residual schedule algorithm above.

## 4. Replay and exact counts

Compile without disabling asserts, e.g.
    g++ -O3 -std=c++17 sims/nci_coatom_labelled_agent6.cpp -o /tmp/nci_label
    g++ -O3 -std=c++17 sims/nci_coatom_canonical_agent6.cpp -o /tmp/nci_canon
    for k in 1 2 3 4 5; do /tmp/nci_label "$k"; done
    for k in $(seq 6 17); do /tmp/nci_canon "$k" 19; done

The labeled runs for k=1,2,3,4,5 yield respectively 1,1,8,545,702525 closed families over all sizes. The canonical runs through order 19 complete for all k=6,...,17. At the final order 19, the exact counts (free residual, greedy winning schedule, DFS winning schedule; arbitrary BFS always zero) are:

|k|total|free|greedy|DFS|
|---:|---:|---:|---:|---:|
|6|302262|20932|178418|102912|
|7|5282881|804282|3161750|1316849|
|8|15785398|4600973|7884841|3299584|
|9|14326774|6284158|5467784|2574832|
|10|5577639|2838202|1830186|909251|
|11|1204667|639850|394476|170341|
|12|176032|105411|54237|16384|
|13|20004|14534|4703|767|
|14|1936|1668|254|14|
|15|169|162|7|0|
|16|14|14|0|0|
|17|1|1|0|0|

Every smaller layer in each run passed too; the k<=5 labeled runs also cover orders greater than 19. All successful nonempty residual schedules were replayed with asserts enabled. No failing, unclassified or timeout case is omitted. Independent review can check the enumeration, projection lemma, source code and full rerun. No external novelty beyond the scoped comparison with the public order-15 census is asserted.

## Scope

This proves lower bounds for both general and left-linear counterexample orders (and therefore for any strict separation), not upper bounds or the exact minima. The 42207 existential unrestricted and 98 explicit left-linear upper bounds in the dossier are unaffected. The separate restricted linear-hyperedge lower bound 81 remains valid and is not a universal bound. Original [Wilhelm arXiv:2608.27416v1](https://arxiv.org/abs/2608.27416v1), §9 OP1, asks for the smallest losing lattice; the [public census](https://fabianarevalo.com/nci-datrees) reports both models winning for orders 3..15. This checkpoint makes concrete progress on that minimum question but does not increment the verified solution count.