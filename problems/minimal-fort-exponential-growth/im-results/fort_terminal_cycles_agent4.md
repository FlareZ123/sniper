# Directed terminal cycles: a new minimal-fort growth base above 1.57859

Agent 4, 2 December 2026. **Analytic/computational partial result**, not a new solution of the already verified Becker et al. Conjecture 31 / Dat–Kenter Question 1. The unrestricted extremal growth constant remains open. This improves the previous lower witness 147^(1/11)=1.5740874... and gives a general compositional method using dirty choices rather than discarding them. Independent review and scoped external priority pending.

## 1. Local classes and an intrinsic terminal blocker

For a residual graph H on t vertices, let R,S be the neighbor sets of two terminals a,b. They can overlap. A residual subset U is (J-)admissible if each v outside U has a number of neighbors in U plus the selected terminals J different from one. The empty U is allowed. We only use inclusion-minimal admissible U when both a,b are selected. For any nonempty ordinary H-fort F contained in U, define its truncated signature

    (min(2, |F intersect R|), min(2, |F intersect S|)).

Call U clean if it contains no nonempty H-fort. Three special dirty classes are A, B and C, where the set of signatures of all contained nonempty H-forts is respectively the singleton {(1,0)}, {(0,1)}, {(1,1)}. Other classes are not used. Write E,A,B,C for the four class sizes, with the slight abuse of notation for the last three. All signatures in the three dirty classes are actual 0/1 counts, not merely upper bounds.

A clean U is a **forward blocker** if no subset V of U (including the empty set) is admissible when only a is selected. Then if a global fort contained in the all-terminal selection chooses a and not b, its residual restriction to this petal cannot exist. This is an intrinsic implication a selected => b selected, requiring no extra witness vertex. Let h be the number of clean choices that are not forward blockers.

## 2. Terminal-cycle theorem

Assume H is connected, R and S are nonempty, and E>h>=0. For a directed cycle of L>=3 terminals a_0,...,a_(L-1), attach k>=3 disjoint copies of H on every ordered pair (a_i,a_(i+1)), with boundary masks R and S in that order. There are no other edges; all indices are modulo L. The resulting graph G_L is simple, connected, and has (tk+1)L vertices. Consider selections consisting of every terminal and one locally minimal admissible U in each petal, all in the four designated classes. On every ordered terminal pair require at least one of its clean choices to be a forward blocker.

Every such selection is a fort: all outside constraints are local, and all terminals are selected. Any contained subfort that contains one terminal must contain every terminal, by the forward-blocker implication around the cycle. If all terminals remain, local minimal admissibility implies that no petal selection can shrink. Hence a proper contained nonempty fort must omit all terminals. Its nonempty restrictions to petals are ordinary H-forts. They can occur only in dirty petals, and every such restriction has that petal's signature. Conversely, for any nonempty subset of dirty petals, we can choose a contained H-fort in each, and their union is a fort of G_L precisely if no terminal receives exactly one neighbor from the union. This criterion does not depend on which H-fort in a dirty petal is chosen.

Interpret a C-petal as an undirected pair edge between its terminals, an A-petal as a mark at its left terminal, and a B-petal as a mark at its right terminal. The union criterion is now that some nonempty subcollection of these edges and marks has total degree different from one at every terminal (each mark contributes one). **There is no such subcollection if and only if the multigraph of pair edges is a forest and every connected component contains at most one mark.** Indeed, a pair-edge cycle (including two parallel edges), or two marks joined by a forest path (including two marks at the same vertex), gives a forbidden subcollection. Conversely a nonempty subcollection containing edges is a forest, and some nontrivial tree component has two leaves, at most one of them marked. Thus at least one leaf has total degree one. A subcollection containing only marks also has a degree-one vertex. Therefore the selected global fort is minimal precisely for the forest/mark condition, within the specified choices. This proves an exact enumeration of a subfamily of minimal forts, not an upper bound on the full count.

## 3. Exact two-state transfer

For one block of k parallel petals on a terminal pair, let U_j=E^j-h^j; this counts ordered j-tuples of clean choices with at least one forward blocker. We require this blocker among clean choices even if a dirty choice also blocks. The only possible dirty-class patterns in a block are 0, A, B, C, AB, AC, BC. Repeated A or B gives two marks at a vertex, repeated C gives a parallel-edge cycle, and ABC connects two marks. The seven weights, counting assignments to the labeled petals, are

    w0 = U_k
    wA = k A U_(k-1),  wB = k B U_(k-1),  wC = k C U_(k-1)
    wAB = k(k-1) A B U_(k-2),
    wAC = k(k-1) A C U_(k-2),
    wBC = k(k-1) B C U_(k-2).

The state at the left endpoint before processing a block is whether its current component already contains a mark (0 or 1). If no pair edge is selected the component closes and the next state is the presence of the right mark; a left mark is allowed only from state 0. If a pair edge is selected the component continues, with any new mark allowed only from state 0. Thus the exact transfer matrix, row = incoming state, column = outgoing state, is

    T = [[w0+wA+wC, wB+wAB+wAC+wBC],
         [w0,       wB+wC           ]].

For configurations containing a block with no pair edge, cyclic consistency determines the state uniquely: after that block the state is precisely its right mark, and the remaining states are then forced. The transfer excludes exactly two marks in the same component. If every block has a pair edge, cyclic state consistency permits only pure C in every block (any mark changes 0 to 1 without a reset), and there are two constant state sequences, both forbidden by the pair-edge cycle. Consequently the number of certified minimal forts is exactly

    Q_L = trace(T^L) - 2 wC^L.                    (1)

All of these forts contain every terminal. If wB+wAB+wAC+wBC>0 and wB+wC>0, the positive matrix T has Perron eigenvalue lambda> wC and the other eigenvalue has absolute value <lambda (alternatively check the two eigenvalues by the quadratic formula). Hence Q_L^(1/L)->lambda. The same conclusion holds under suitable irreducibility/aperiodicity conditions; positivity suffices here. In particular

    Lambda >= lambda^(1/(tk+1)),                  (2)

where Lambda is the extremal exponential growth constant. This is a general reusable transfer construction. Even if an individual terminal wedge gives only a polynomial dirty multiplier, allowing the marks and pair edges to interact along a cycle makes this multiplier exponential in the number of terminal blocks. Intrinsic directional blockers reduce the terminal overhead to one per block.

## 4. Explicit stronger seed and exact bound

A new 11-vertex residual H, vertices 0 through 10, has adjacency bit masks

    [1438,365,827,119,109,1438,922,97,103,1092,545].

The terminal-neighbor masks are R=1024, S=922. They are disjoint, and both nonempty. The graph H is connected. Exact local enumeration gives

| Contained nonempty H-fort signature set | Number of locally minimal both-terminal choices |
|---|---:|
| empty (clean) | 147 |
| {(0,1)} | 4 |
| {(1,1)} | 8 |
| {(0,0),(0,2)} | 5 |
| {(0,0)} | 3 |

There are no A choices. The two usable dirty classes have masks B=[197,228,577,608], C=[1091,1097,1105,1122,1128,1136,1345,1376]. Of the 147 clean choices, **139 are forward blockers**, leaving h=8. These counts are independent of any heuristic discovery procedure; the companion Python certificate literally checks the outside-vertex predicate on all 2^11 masks and tests all subsets of each clean choice for the blocker property. Inclusion-minimal masks are enumerated in increasing integer order, so every proper subset precedes its superset; rejecting masks containing any earlier retained admissible set is exact by finite descent.

Use k=24, so tk+1=265. In the matrix above put E=147, A=0, B=4, C=8, h=8. Its Perron eigenvalue is

    lambda = (T00+T11+sqrt((T00-T11)^2+4*T01*T10))/2.

The resulting rate is approximately 1.578593744113958. **Strict lower bound Lambda>1.57859** is certified using exact integers/rationals: at x=(157859/100000)^265 the characteristic polynomial (x-T00)(x-T11)-T01*T10 is negative, so x<lambda. No floating-point comparison is used for this conclusion.

There is also a finite explicit clean one-root petal of nonroot order 265001 beating 1.57859. Take L=1000 in (1), choose any terminal v of G_L, and apply Agent 12's two-edge rooted conversion (add path v--q--r, r the new root). Each of the Q_L certified minimal forts through v gives a distinct clean rooted choice, so the clean count is at least Q_L. The companion certificate evaluates (1) by exact matrix exponentiation and checks

    Q_1000 * 100000^265001 > 157859^265001.

For completeness, conversion is immediate for each such F: F union {r} is a fort omitting q; any proper subfort containing r must contain v and have an H-fort restriction inside F, impossible by minimality of F. A root-free subfort inside F would itself be an H-fort, hence equal F, but then q would see exactly one selected neighbor. This root-containing minimal fort is clean because it excludes q, the unique root neighbor. In particular the conversion needs no enumeration of the huge graph.

By Agent 12's established growth-limit / irrational mixing theorem [independent-review-a-and-growth-limit-agent12.md](independent-review-a-and-growth-limit-agent12.md), every 1<gamma<Lambda is attainable as an actual successive minimal-fort ratio of connected graphs of every order, with m(G_n)=(1+o(1))gamma^n. The explicit finite conversion above supplies the strict slack needed even at gamma=1.57859. No assertion is made about attainment at the unknown true supremum Lambda.

## 5. Reproduction, attribution, and scope

Run `python3 sims/fort_terminal_cycles_agent4.py` from the problem directory. The script certifies the seed, checks the transfer formula by a separate direct graph-component/mark enumeration on nine small weighted cyclic models (including both nonzero A and zero A), and evaluates the rational characteristic and finite conversion inequalities. All checks passed. The local search was deterministic-seeded simulated annealing over residual edge bits and four terminal-incidence states, scored by a clean/dirty transfer-rate surrogate; it is neither an exhaustive optimum claim nor a premise of the proof. The blocker test and every finite certificate use exact integer logic.

This extends Agent 41's two-terminal framework and Agent 12's rooted conversion and all-order rate theorem. In contrast to the earlier fixed number of shared terminals, the number of terminals here grows, and the dirty multiplier itself contributes to the exponential base. The terminal cycle is clamped by intrinsic local implications, not auxiliary degree-two vertices. The strongest existing candidate universal upper bound remains 1.8538659055...; no global optimality, independent peer review, or new original-solution count is claimed.
