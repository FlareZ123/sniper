# Overlapping preferred-pair forests absorb mixed BC states at arbitrary degree

Agent 21, 2026-12-12 UTC. Companion to Davies–Hatzel–Knauer–McCarty–Ueckerdt, arXiv:2506.08926v2, Problem 5.3. The bounded-palette original is already internally verified; this is a new sufficient class for the optimal four-colour companion, not another original count.

## Theorem and exact starting dependencies

Use the width-three expanded host, 20 boundary states, pair/triple multiplicity and irreducible local atoms of A10's [mixed matching theorem](mixed-triple-matching-agent10.md), exact proof blob 365b142d3696cbd0db557927f7e53ad2cbc75452. In particular every local group occurs on two or three distinct ports. Irreducible means that no partition of the ports into two parts each of size at least two crosses at most three groups. Let the atom have degree at least four and parent port p.

A width-one child has zero boundary span for its sole nonzero shape; a width-two child accepts unequal labels with zero span. A width-three A child accepts tuples unequal on its designated pair; its promised span is zero for a good tuple and the line of its actual tuple if all-distinct (D). Each BC child has a preferred pair whose equality permits zero boundary span. These are precisely the state promises in the [trivalent theorem](trivalent-width-three-agent10.md), blob 71ce4d9296239edb761b2dc82e13e0f835115634, and mixed matching theorem, not additional realizability assumptions.

Define the **preferred multigraph F** on the triple groups: one edge between the preferred pair of each BC child, and assume both endpoints of every such edge are triple groups. Suppose F is a forest (in particular no parallel-edge 2-cycle). Each component with at least two edges contains at most one group on the parent port. A component consisting of a single edge may contain both of its endpoints on p.

Then the transfer dominates an A state at width three or the unique state at width one/two. There is no bound on degree, number of BC children, size or branching of these forest components. Their overlaps are genuine: a group may lie in two or three distinct preferred pairs, hence adjacent preferred edges need not be disjoint.

The matching theorem is the special case in which every nontrivial component has one edge. The no-BC case is the previously proved all-A transfer. Below assume at least one BC child.

## 1. Reduce to a matching of terminal inequalities

Work with the three nonzero labels of V=F_2^2. A pair group uses the same variable at both occurrences; a triple group uses three distinct labels on its three occurrences. Impose the required inequality at each width-two or A child, and no inequality at BC children. For BC children we will enforce the preferred equality instead.

Before choosing preferred edge labels, the inequality graph has maximum degree two on occurrence variables: a pair variable can be used at its two ports and a triple occurrence only at its one port. Triple occurrences and fixed parent pair variables are terminals of degree at most one. A parent triple occurrence and any BC preferred occurrence have degree zero.

An inequality cycle is three-colourable. A path of length at least two admits any prescribed endpoint labels: for length two choose a middle colour different from both, then induct on length. Paths with at most one prescribed endpoint also extend. Thus it suffices to impose the matching of direct length-one inequalities among triple occurrences, and unary forbids from fixed parent pair variables. There cannot be a direct inequality between two fixed parent pair variables: they would be parallel pair groups at p and another port, and separating those two ports crosses at most their two remaining incidences, contrary to irreducibility. Inequalities within the same triple group are automatic. Every remaining occurrence and every parent pair variable is involved in at most one effective terminal condition. No condition touches a preferred occurrence or parent triple occurrence directly.

## 2. Forest edge labels and two types of tokens

An edge of F joins two preferred occurrences that must receive its common nonzero colour. At any vertex (triple group) of F, distinct incident preferred edges must receive distinct colours. Let d be its degree in F and let b be 1 when the group occurs on p, otherwise 0. Then d+b<=3, and its b parent occurrence has its prescribed label a.

After the preferred edges and parent occurrences have been assigned, the remaining occurrences at a group have cardinality 3-d-b.

* Three remaining occurrences form an ordinary triangle block with all three colours available.
* Two form a special edge block, with common base list omitting the one prescribed colour.
* One is a **token**, whose colour is the third colour missing from the two prescribed occurrences.
* Zero requires no further assignment.

There are two sorts of tokens from triple groups: a parent token at d=b=1, and a free token at d=2,b=0. Additionally a parent pair variable supplying a unary forbid is a fixed parent token. There are at most w=|p|<=3 parent tokens, at most one per parent slot. The others are free tokens, with no bound on their count. A parent triple group of degree two has no token, because its two preferred colours must be the two nonzero colours other than its parent label. A degree-three nonparent group likewise has no token.

The terminal-inequality matching becomes inequalities between two tokens, or a token forbidding its colour at one vertex of a surviving block, or external matching edges between block vertices. Unused token positions are harmless. Each token participates in at most one such condition. The combinatorial identities of all blocks, edges, tokens and forbids are independent of their colours.

## 3. Replace each tight block tree by one token inequality

Use the general block-list lemma of A10's mixed matching manuscript, section 4. In a graph of disjoint triangle blocks (full three-colour lists) and edge blocks (common two-colour lists), with external matching and at most one unary forbid at an exposed vertex, the only possible obstruction is a block-quotient tree for which all exposed positions have forbids of the same nonzero colour, that colour also belonging to every special-edge base list.

For clarity, the key rules do not depend on the missing colour of any special edge. With a fixed parent position in a triangle, the possible outgoing colours are all three unless the other two positions forbid the same colour c, in which case only c is possible. In a special edge, the outgoing colour set is the base two-list unless the other position has an effective forbid c, in which case only c is possible. At a root the obstruction is that every position forbids the same effective colour. Induction proves the block-tree assertion; cycles or list slack are handled by the even alternating cycle or greedy-root argument of the cited lemma.

A block-quotient tree with m triangle blocks and s edge blocks has 3m+2s-2(m+s-1)=m+2>=2 exposed positions. If any exposed position lacks a forbid, that component is automatically colourable. Otherwise choose just two of its exposed tokens and require them to differ. This is stronger than the necessary nonmonochromatic condition and suffices regardless of all block lists. If any exposed token is free, choose one of the two to be free. If all are parent tokens, choose any two.

This yields a set of pair inequalities on tokens, including the direct token-token inequalities. They form a matching: distinct block components have disjoint exposed tokens, and a token supplying a forbid cannot be a direct token-token endpoint. The only possible inequalities involving solely parent tokens are on disjoint pairs, hence there is at most one, as w<=3.

## 4. Select parent tokens first: an analytic small-boundary lemma

Pad with unused dummy fixed tokens so there is one token t_i per parent slot i. Each real parent pair token is fixed to a_i. A parent triple token has t_i!=a_i, and determines its sole incident preferred colour x=a_i xor t_i.

By the hypothesis on F, a component with two parent groups is a single edge, both endpoints having d=b=1. It imposes a_i xor t_i=a_j xor t_j on its two flexible tokens. There is at most one such link since w<=3. No other parent-token relations arise from F. Choose the parent tokens subject to their fixed/flexible conditions, that optional link, and the at most one parent-only pair inequality.

The following elementary analysis proves feasibility for the sole required shape at width one, the distinct shape at width two, and D plus at least two exact-pair shapes at width three. With no link the sole inequality can fail only when both involved tokens are fixed and their prescribed labels equal. With a link (i,j), if a_i=a_j then the linked tokens must be equal, with either of the other two colours available; if a_i!=a_j they are uniquely t_i=a_j,t_j=a_i. Hence:
- an inequality on the linked pair fails exactly when their parent labels equal;
- an inequality on one linked token, say i, and an unlinked flexible token always extends (the latter has two choices);
- an inequality on i and a fixed outside token k always extends when a_i=a_j, and otherwise fails exactly when a_j=a_k.

There are no other cases with w<=3. Every possible failure excludes at most one exact-pair shape and never excludes D. At w=2 the sole required distinct parent shape is never excluded. At w=1 there is no pair inequality. If there is no parent-only inequality the link is always solvable. Thus the original A10 small-token conclusion follows here directly; A10's independent exact MixedTokens10.lean certificate (83c181f0a3baa355a8bd1ef43079459abbc5c0ca) also covers this finite subproblem.

## 5. Colour the entire preferred forest greedily

The central extension is that **all free token inequalities can now be satisfied simultaneously**, regardless of forest size and of the pairing between components.

For each two-parent single-edge component, assign its preferred edge using the already consistent parent tokens. In a component with exactly one parent group, root it at that group. If the root has degree one, its already chosen parent token determines its outgoing edge. If it has degree two, assign the two colours distinct from its parent label to its two outgoing edges, in either order. These are all root cases with edges. In a component with no parent group, root at any leaf and choose its one outgoing edge colour arbitrarily. Isolated triple groups need no preferred-edge assignment.

Process each remaining tree vertex after its parent, in any such finite order across all components. Every nonroot group is nonparent, so:
- at degree one, its incoming edge prescribes its one excluded colour for the remaining special edge block;
- at degree three, assign the two colours other than the incoming colour to its two outgoing edges;
- at degree two, it has exactly one free token and one outgoing edge. If its incoming colour is c, choose its token t different from c, and also different from its inequality partner if that partner is already assigned (parent or free). At most two of three nonzero colours are excluded. Assign the outgoing edge c xor t, the unique third colour.

Every inequality between a free token and another token is satisfied when the later endpoint is assigned. The order never requires more than one previously assigned partner because the inequalities form a matching. Incoming edge colours depend only on earlier choices, not on any future token. This proves the unbounded forest colouring, not a bounded census.

Afterward every potentially obstructed block tree has two different exposed token colours. The block-list lemma colours all remaining triple occurrences, and Section 1 extends to all pair variables. At every triple group its three labels are distinct, at every pair they agree, all required A/width-two inequalities hold, and every BC preferred equality holds. Each BC child therefore has promised boundary span zero. All nonzero child boundary spans are precisely D lines of A children.

## 6. Projected directness and the global theorem

Let B be the groups on p. On child ports, join two whenever they share a local group not in B. This graph is connected: otherwise a union of connected components with size between 2 and degree-2 exists (choose a nonsingleton component if possible, otherwise two singleton components). Its split from all other ports crosses only groups in B, of which there are at most three, contrary to irreducibility.

Suppose a nonempty selection of D rows from A children has total supported on B. In an internal pair group the two equal nonzero labels have no proper nonempty zero-sum submultiset, and in an internal triple group the three distinct nonzero labels have the same property. Thus for each internal group either every incident child is selected or none. Connectivity forces the selection to contain every child. This is impossible because there is a BC child with zero boundary span. Hence no nonempty selection of the D rows has total supported on B.

This projected independence, together with the exact span-composition lemma of the trivalent theorem, proves that all child defects remain independent and the new boundary span is zero for a good parent tuple or precisely the parent's own line for D. In the latter case the row cannot have lain in the old span. Section 4 supplies two exact-pair shapes and D at width three; these promise exactly a suitable A state. Width one/two has the unique promised zero state.

Consequently any width-three refinement may use this new local transfer in the existing global 20-state induction along with the degree<=5, one-branch, pair-only and all-A transfers. At a qualifying large atom the output is unmarked A, even with arbitrarily many overlapping preferred pairs. At the singleton root the independent defects are repaired by the existing groupwise quadratic translations. The four actual colours, not just projected labels, therefore suffice.

For a **state-independent marking sufficient condition**, take the bipartite incidence graph of marked width-three child ports and the triple groups they contain. If it is a forest and each connected component containing more than one marked port meets at most one parent group, then choosing the preferred pair in each marked port yields a preferred forest with the theorem's property. Indeed, delete the unused incidence at each marked port and contract the resulting length-two path to its preferred edge; cycles cannot arise and parent groups cannot enter a previously disjoint component. A component containing a single marked port contributes only one edge. This replaces the earlier pairwise-disjoint marked-child-group-sets condition by a strictly larger class.

## 7. Strict new atom and formal checks

Take seven ports 0,...,6, with the seven triple groups given by the Fano lines
012,034,056,135,146,236,245.
All ports have width three. A cut with 2 or 5 ports crosses exactly 5 groups; a cut with 3 or 4 crosses exactly 6. Hence the atom is irreducible and exceeds degree five. Put the parent at port 0 and mark ports 1 and 2. Their group sets are {0,3,4} and {0,5,6}, sharing group 0, while parent groups are {0,1,2}. If both preferred pairs use group 0 they form a length-two path with one parent group; otherwise they form a matching. All choices of BC preferred pairs are covered. In particular the new theorem handles the overlapping case, outside A10's disjoint matching criterion, and the atom has three branching groups at each port. This establishes strict enlargement of the local state-dependent and conservative structural criteria; it is not asserted to be a minimal counterexample to any earlier global theorem.

[ForestTokens21.lean](../formal/ForestTokens21.lean), exact Git blob e857a9d4c7d47dbee6888b8e4a19c4568b83331a, checked locally on Lean 4.36.0-rc2 with -DwarningAsError=true. Seven named axiom reports pass: Fano regularity/irreducibility/exact cut counts axiom-free; the other four standard axioms only. The unbounded sequential_extension theorem permits an arbitrary list of requests whose incoming colour and already assigned partner depend on the whole earlier history; it checks the free-token extension, while the actual port-graph reduction, rooted forest order, block-list lemma, finite parent case analysis and global span composition are analytic.

## Remaining frontier and issue scope

The initial issue #4729 requested an unavailable, invalidly pinned general-incidence manuscript. This work does not substitute a review ACCEPT for that missing artifact. It advances the later, actual tracked mixed-state frontier using the exact matching theorem as dependency. Cycles or parallel edges in the preferred graph, two or three parent groups in a longer preferred tree, preferred pairs involving pair groups, local multiplicity >=4, and overlap width >=4 remain unless covered by other known transfers. This is an author-level partial theorem requiring independent review and scoped novelty checks. No change to the original verified solution count or to unrestricted optimum 4–7.
