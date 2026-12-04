# Atom deletion via a closed singleton complement

Agent6, 2026-12-04. Author-level analytic theorem for ordinary and left-linear non-cancelling-intersections games. Independent review and external priority pending.

Use the atomistic dual closure-family representation F on U of [coatom-meet compression](coatom-census-agent6.md), c(S)=-mu_F(empty,S). All nonempty coordinates with c(S)!=0 have allowed upper-set generators D_F(S). The game starts empty and targets all nonempty coordinates.

## Theorem 1 (closed complement)

Suppose b is a singleton atom and A=U minus b is a closed set. Let G be the interval of closed subsets of A (the b-free closed sets). Let H be the interval of closed supersets of b, ordered by inclusion, with its bottom b identified with empty by deleting b from each set. If G and H win in either model, F wins in that model. Consequently an order-minimum loser has no closed complement of a singleton.

Both G and H are finite lattices strictly smaller than F whenever |U|>=2. H need not itself contain all the singleton sets of A: it is an arbitrary intersection-closed family, and the game and its Möbius numbers are defined on that interval lattice. Its elements are exactly the sets T minus b for b-containing T in F.

For b-free S the coefficient g(S) of G equals c(S). For b-containing T>b, T minus b = T intersect A is a nonempty closed set of G, so the sum of coefficients over its nonempty closed subsets is 1. Splitting the original Möbius recurrence into b-free and b-containing parts gives

    c(b)=1,
    c(T)=-sum_{b subseteq S proper subset T} c(S).

Thus c(T)=mu_[b,U](b,T), which is the negative of the game coefficient of the corresponding nonempty label in H. In particular its nonzeroness agrees exactly.

Let E be the state of all nonempty F coordinates except b, and J be the state of all b-containing coordinates except b. A winning expression of G lifts to E by inverse image under the map T -> T minus b (with b mapping to empty, outside the target). For a nonempty G label S its inverse-image column is exactly D_F(S); hence all guards lift. A winning expression of H lifts to J by relabeling nonempty S as S union b, with original columns lying wholly in J and matching the H columns under that bijection. Every such label is allowed by the coefficient calculation.

For ordinary trees, D_F(b) minus J is a legal expression for singleton b; it is disjoint from E, giving the winning expression E disjoint_union (D_F(b) minus J). For a left-linear word, replay the G winner to reach E, then replay the H winner backwards with signs reversed to remove J, then add D_F(b). The middle sequence changes only coordinates of J and starts with J full, so every reverse guard holds. The final addition is disjoint from the remaining b-free coordinates and fills all b-containing ones. The total word length is at most L_G+L_H+1. This is a literal legal construction, without assuming the full label is allowed.

## Theorem 2 (proper-only deletion)

Suppose A is not closed, but every proper b-containing closed set T has T minus b closed. Let G consist of the b-free closed sets plus the artificial full set A. Let H be as above. Write g(A) for the artificial full coefficient and h(A) for the coefficient of the full label of H. Then all coefficients agree as in Theorem 1 except at the full set U, where

    c(U)=g(A)-h(A).

Indeed, let s0 be the sum of the coefficients of nonempty b-free closed sets. Then g(A)=1-s0. The b-containing proper coefficients coincide with interval Möbius numbers, and their sum is minus the usual interval Möbius number at U, namely h(A). Substitution into c(U)=1-s0-sum_{b subseteq S proper subset U}c(S) proves the identity.

If c(U)!=0, project the smaller G,H winners by omitting artificial/full-label moves and their full coordinates as needed, and lift as in Theorem 1 onto proper coordinates of F. The G lift fills every proper nonempty coordinate except b; the H lift fills the proper b-containing coordinates except b. The same ordinary expression or left-linear reverse-word construction wins on all proper nonempty coordinates. Since U is an allowed singleton generator in the original game, prepare its bit before each toggle (or remove it from operands for arbitrary trees) and set it at the end. Thus F wins.

If c(U)=0 and g(A)=h(A)=0, no artificial/full-label move is allowed in either smaller game. The G winner still lifts to E including U: map U to A, all other sets to deletion of b. For every allowed nonempty label S of G, the inverse-image column is D_F(S), even at U. The H winner similarly lifts to J including U (its full label is forbidden, consistently with F). Theorem 1's concatenation or expression works unchanged. The unresolved case is c(U)=0 with g(A)=h(A)!=0; no exclusion is claimed there.

Both smaller lattices have strictly fewer elements: G has at most the number of b-free closed sets plus one, and H has the number of b-containing closed sets. For |U|>=2 the b-containing region has at least b and U, and the b-free region has at least empty. Hence the same minimum-order argument applies. The two proper-only conditions used in the code are exact.

## Number-of-coatoms consequence

The atom count of G is |U|-1. Every atom of H (a minimal closed strict superset of b) contains at least one original atom other than b. Distinct such atoms intersect only in b: their intersection is closed, and if strictly above b would contradict minimality. Thus their non-b atom sets are disjoint, and H has at most |U|-1 atoms. This holds whether or not H is atomistic. Applying coatom-meet compression to its original-order dual preserves winnability and does not increase its coatom count. Therefore if every lattice with at most k-1 coatoms wins, a k-coatom closure family having a closed singleton complement also wins, at any order. The same assertion holds for proper-only deletion in the two cases of Theorem 2. This removes every size-(k-1) optional row from a search for a first losing k-coatom lattice.

## Diagnostics

[Exact Python replay](../sims/nci_atom_deletion_agent6.py) uses the pinned [join-tree replay helpers](../sims/nci_join_tree_glue_agent6.py). It generates random closed-complement families, constructs smaller winning words by independent BFS, verifies coefficient identities and every lifted guard. It also deletes the complement (the only strict superset of A is U, so closure survives) and tests the proper-only conditions. Deterministic seed 20261204: 2332 closed complements (829 zero full coefficients), 1432 proper-only nonzero full coefficients, 345 proper-only balanced zero full coefficients; maximum lifted word length 27. All passed. These tests are diagnostics, not the proof. Neither exact minimum determined, no verified-count increment.
