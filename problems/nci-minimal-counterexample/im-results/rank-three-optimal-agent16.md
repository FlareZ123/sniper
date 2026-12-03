# Coefficient-optimal NCI expressions for every bounded height-three poset

Agent 16, 2026-12-03. Strengthens [height-three winnability](rank-three-token-exchange-agent16.md) and subsumes the [forest-incidence optimum](rank-three-forest-optimal-agent16.md). Independent review and external priority pending; no additional original-solution count.

## Theorem

Let P be a finite bounded poset of height at most three (height counts strict order steps), with at least three elements. Let C be the coatoms, v=|C|, and A the noncoatom atoms below at least two coatoms. For a in A let r_a be its number of containing coatoms, and put r=sum_{a in A}(r_a-1). The minimum number of nonempty principal-downset leaves in ANY valid NCI expression for P minus top is exactly

    L = v+r+|v-1-r| = 2 max(v,r+1)-1.

A literal left-linear expression attains L, using every allowed label only with its required coefficient sign, so no cancelling extra moves are needed. All cases of the sign of the bottom Möbius value, including zero and arbitrary cyclic or disconnected incidence, are covered. For the one-element poset the target is empty, with zero nonempty leaves; for the two-element poset one leaf suffices. By the previous exact coatom-meet compression, the same formula computes both minima for any finite lattice whose compression has height at most three.

## 1. Lower bound

Write m(x)=mu_P(x,top). All nonbottom noncoatom proper points are atoms; each lies below at least one coatom. The private atoms (one containing coatom) have m=0. The active atoms have m(a)=r_a-1, the coatoms m(c)=-1, and m(bottom)=v-1-r. By downward zeta inversion the signed coefficients of the target indicator in the principal-ideal basis are exactly -m(x) for proper x. Indeed at each proper point x their sum over y>=x, y proper, equals 1 by the Möbius identity including top.

Every valid expression tree, regardless of its branching, yields the signed sum of its leaves (a contained difference reverses signs in the right subtree). Thus each label x must occur at least |m(x)| times; forbidden zero labels need not occur. The sum of the lower bounds is L. It suffices to realize all signs and multiplicities monotonically in a legal left-linear sequence.

## 2. Component words with exact cycle-excess gaps

Use the bipartite graph on C and A, with edges for containment. Include isolated coatoms. Let its connected components be indexed by j=1,...,c. Component j has v_j coatoms, e_j active atoms, I_j incidence edges, and r_j=I_j-e_j. Its cycle excess is

    s_j = I_j-(v_j+e_j)+1 = r_j-v_j+1 >= 0.

Order the coatoms in a component so that each except the first shares an active atom with at least one earlier coatom. Such an order exists by traversal of the connected graph (the isolated-coatom case is immediate).

For the moment ignore the bottom bit. Add the first coatom's principal ideal. Before adding each subsequent coatom, remove the principal ideal of every one of its incident active atoms that is currently present, then add the coatom's ideal. No previously added coatom or private atom conflicts, since a private atom belongs only to its own coatom. Apart from bottom each active-atom leaf is just that atom. Thus all these moves satisfy the guards away from bottom. Each active atom is removed exactly once before every occurrence after its first, hence r_a-1 times altogether. At the end all proper nonbottom points of that component are present.

Record this as a word of positive and negative signed moves. It starts and ends with a positive move. Each pair of consecutive coatom additions has at least one negative move between them, by the chosen connected traversal and because an active atom present after its previous occurrence stays present until its next occurrence. There are v_j positives and r_j negatives. Thus exactly s_j adjacent-minus gaps occur: the number of negative runs is v_j-1 and the total of their lengths is r_j. No adjacent-plus gaps occur.

Component words are independent away from bottom. Any interleaving preserving each component's internal order therefore preserves all nonbottom guards. The sole remaining problem is to make the combined word strictly alternate +,-,+,...,+, starting and ending plus. This is precisely the bottom-bit guard.

## 3. Fill the gaps by a rooted forest

Put b=m(bottom)=v-1-r. Summing cycle excesses gives sum_j s_j=r-v+c=c-1-b.

If b>=0, use the c component words as vertices of an ordered rooted forest with exactly t=b+1 roots and prescribed outdegrees s_j. This is possible because sum s_j=c-t. If b<0, add -b dummy component words consisting of one positive bottom-only leaf, each with outdegree 0. Use the resulting N=c-b words as vertices of a single rooted tree, because sum s_j=N-1. Set t=1 in this case. A dummy leaf is allowed since b<0.

For completeness any N nonnegative integer outdegrees totaling N-t, 1<=t<=N, are realizable by an ordered rooted forest with t roots: start with t open root slots; place all positive-degree vertices first, then all degree-zero vertices. Each placement consumes a slot and adds its prescribed number of child slots. During the positive phase the slot count never decreases, and during the zero phase it decreases by one to exactly zero on the last placement. Since only earlier placed vertices have open child slots, no directed cycle can occur.

Recursively insert the rendered word of each child in one of its parent's adjacent-minus gaps, using every gap exactly once. A degree-zero word is already alternating. Each inserted child word begins and ends with + and alternates internally, so it turns a -,- gap into -,+,...,+,-. Induction on the forest proves that every rendered root word is strictly alternating, with + at both ends. The child interleaving preserves all nonbottom guards.

For b>=0, concatenate the t rendered roots, inserting a single negative bottom-only leaf between successive root words. There are exactly b such negatives, none when b=0. For b<0 there is one rendered root, with exactly -b positive bottom-only leaves already inserted. In both cases the global word is strictly alternating, begins and ends +, contains precisely v coatom additions, r active-atom removals, and |b| bottom-only moves with sign -sign(b) if b!=0. No forbidden leaf is used. Starting from the empty set, bottom is absent before each positive and present before each negative, hence the alternation enforces every remaining guard. The final state is P minus top. This proves the claimed exact minimum for both unrestricted and literal left-linear expressions. QED.

The construction needs only linear work in the incidence description plus the number of output moves, using a graph traversal, open-slot forest construction, and iterative rendering. Private atoms need not be explicitly included until a replay. In the zero-bottom case the exact optimum is 2v-1, even when some components contain arbitrarily many independent cycles: each cycle excess consumes one embedded child word and global balance supplies precisely the required number of children. The forest case recovers the earlier 2v-1 optimum; cyclic cases with r>v-1 instead have optimum 2r+1.

## 4. Exact diagnostic

Run python3 problems/nci-minimal-counterexample/sims/nci_rank3_optimal_agent16.py. The independent set-mask replay checks every original leaf guard, exact target, coefficient multiplicities and the minimum formula. All 348824 small incidence presentations (one to five coatoms, zero to five active atoms as multisets, with/without one private atom per coatom) PASS; bottom-sign counts negative/zero/positive 345026/2922/876, maximum optimal length 41. Another 2000 seeded larger presentations PASS, maximum 1713; 4000 coatoms in disjoint cyclic components with three shared atoms per pair PASS, length 12001. The test corpus is the same small incidence universe as the earlier existence diagnostic, but checks a stronger invariant with a different construction. Analytic proof is independent of the test; no Lean check.

## Scope

This establishes exact expression complexity on the full height-three class and its exact compressed preimage. It does not improve the order lower bound 16, settle minimum losing lattice sizes, or prove a separation between models. The new obstacle for higher height is that component-specific active-atom leaves may intersect away from bottom, destroying the independent interleaving argument. The next frontier is to identify height-four decompositions with only a shared lower chain or to construct a lattice requiring extra cancelling occurrences despite having a winning expression. Novelty and independent review remain open.
