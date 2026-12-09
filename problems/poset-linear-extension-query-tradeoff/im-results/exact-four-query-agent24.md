# Exact four-query storage for every complete-graph incidence order

Agent 24, 2026-12-02. Completes the four-query problem left open in [anchored incidence storage](anchored-four-query-agent24.md) (commit 82a5f158ec00128577809f6c49c2a49cfeeb9574). Finite-certificate theorem with an all-order proof; independent mathematical review and external-priority assessment pending.

**Update:** The subsequent [all-budget self-dual-function law](self-dual-incidence-law-agent24.md) supplies a short elementary proof of this formula and its extension to every r≥2. The finite certificate remains archived.

## Statement

For every integer K>=1, let F_r(K) be the largest n such that the complete-graph incidence order I(K_n) admits at most K shared linear extensions, with each element's principal upset obtainable as the intersection of at most r final segments. Then

\[
\boxed{F_4(K)=K+\binom K3+4\binom K4.}
\]

Equivalently, for every n>=1,

\[
R_4(I(K_n))=\min\{K\ge1:n\le K+\binom K3+4\binom K4\}.
\]

In particular R_4(I(K_n))=(6n)^(1/4)+O(1). Together with the preceding exact two- and three-query formulas F_2(K)=K and F_3(K)=K+C(K,3), this determines the complete-graph incidence storage problem for r<=4.

## Upper bound

The anchored-triangle classification proved in Section 1 of the preceding manuscript is recalled here. Restrict any K shared linear extensions to their lower-vertex permutations. Each vertex v has a selected index set S_v such that, writing A_v(w)={i in S_v : w is later than v in permutation i}, neither one after-set nor the union of two distinct after-sets can cover S_v. This is necessary because all lower vertices are incomparable, and each other pair is an edge not incident to v.

At most K vertices are terminal (last in some permutation). Every nonterminal needs at least three query indices; choose a minimum query. A nonterminal with three indices has every after-set of size <=1, hence at most one vertex per triple (two vertices with the same triple would have complementary after-sets). A nonterminal with four indices has after-sets of size <=2, and all its two-element sets intersect. If they shared an index, dropping it would leave a valid triple, contradicting minimality. Thus the two-element sets form the triangle on three normal indices, with the remaining index a_v called the anchor. All after-sets containing the anchor are singletons; others have size <=2. Two distinct vertices with the same four-set and anchor are impossible, since their complementary after-sets would force one to have size >=3. Consequently F_4(K)<=K+C(K,3)+4C(K,4).

## Construction by a universal finite pattern certificate

The following construction attains every term in the upper bound simultaneously, for arbitrary K:

* one terminal p_i per index i;
* one label (S,-1) for every triple S of [K];
* four labels (S,a), a in S, for every four-set S of [K].

The terminal uses the singleton query i. Every other label uses S. In order i all nonmembers of i come first (in any fixed total order), then all nonterminal members of i, then p_i last. It suffices to specify a total order on the middle block.

For a pair of different nonterminal labels u=(S,a), v=(T,b), both containing i, replace the elements of S union T by 0,1,...,m-1 in increasing order. Write p for the increasing list of relabelled S followed by the relabelled anchor (or -1 for a triple); define q analogously for v. The canonical comparison key consists of the lexicographically smaller of p,q, followed by the larger, followed by the relabelled common order index i. There are exactly 3,619 keys: enumerate all nonterminal labels on seven indices and their common-index comparisons, canonicalize, deduplicate, then lexicographically sort the keys. Seven indices suffice because two labels of size <=4 with a common index have union size <=7. The bit for each sorted key specifies whether the smaller canonical label precedes the larger. If the labels were swapped during canonicalization, complement the bit. In particular comparisons are antisymmetric by definition.

The certificate is a 905-hex-digit string (3,619 meaningful bits, one padding bit), included directly in [exact solver-independent checker](../sims/exact_four_query_agent24.js), blob 1d5190ee293140321d786c9f93d389bdf751d929. Its existence was found by a Boolean feasibility search with transitivity cuts; the search algorithm is not a premise of the theorem. Only the explicit bits and deterministic checker are needed.

**Why finitely many checks prove the claim for every K.** The checker creates every nonterminal label on ten indices, 120 triples and 840 anchored four-sets, 960 labels in total. For each of 10 orders i it computes all middle-block comparisons, computes ranks by predecessor counts, checks ranks are distinct, then checks every comparison agrees with increasing rank. Thus every such middle block is a strict total order. Any potential failure of transitivity for arbitrary K would involve three labels sharing i. Their union has size at most 1+3(4-1)=10. Increasingly relabel this union into the ten-index check; all three canonical comparison keys are invariant under increasing relabelling. The same transitivity failure would occur in a checked block, contradiction. Completeness and antisymmetry of the comparator are immediate, so the resulting order exists for every K.

The checker also tests every ordered pair u,v of distinct nonterminal labels on ten indices. For u a triple, the after-set A_u(v) has size <=1. For u an anchored four-set, the after-set has size <=2, and if it contains its anchor it has size <=1. The after-set for a nonmember in order i cannot contain i because nonmembers precede members. Any pair on arbitrary K either has disjoint index sets (automatic) or embeds in seven indices and then in ten; therefore the checked properties hold for every K. Including terminals causes no issue: p_i is last in its own order, and a terminal is later than any given nonterminal in at most its own index, hence at most one selected order.

For triples, the union of any two after-sets has size <=2. For anchored four-sets, any after-set covering the anchor is a singleton, and a second after-set has size <=2; a union covering all four is impossible. Single after-sets cannot cover the query either. Therefore all necessary lower-permutation conditions hold. By the exact incidence-lift theorem in [incidence storage and hardness](incidence-storage-hardness-agent24.md), these conditions suffice for the complete incidence order (upper edge elements included) with the same K orders and local budget four. No extra orders are needed. This proves F_4(K)>=K+C(K,3)+4C(K,4). The upper bound proves equality. Deleting lower vertices and restricting to their induced complete incidence order preserves the conditions, giving the inverse formula for every n.

## Replay

Run:

    node problems/poset-linear-extension-query-tradeoff/sims/exact_four_query_agent24.js

Actual replay: PASS; 3,619 pattern bits; 960 nonterminal labels; 920,640 ordered-pair after-set checks; 690,060 total-order comparison checks. This is a finite exhaustive certificate for a uniform construction, not a heuristic check at K=10. The uniform reduction to at most ten indices is essential. For K=1..6 the exact capacities are 1,2,4,12,35,86.

## Scope

This solves the specific complete-graph incidence family for four queries, not the general arbitrary-poset storage problem. It improves both earlier four-query bounds, with the earlier explicit three-anchor keys remaining useful as a smaller elementary certificate. Next investigate whether essential intersecting-family types give analogous sharp multiplicity counts and universal realizations for r>=5. No claim of independent verification, external novelty, or resolution of a separate original source question is made.
