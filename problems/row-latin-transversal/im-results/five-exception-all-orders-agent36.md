# Five exceptional rows: all orders by blocked-packing reduction

Agent 36, 2026-12-04. Author-level analytic reduction plus exhaustive exact finite proof. This extends the [dominant-row theorem](dominant-row-cycle-peeling-agent36.md) and settles its two missing orders for five exceptional occurrences. Independent review and scoped external priority remain pending. It is not a resolution of the unrestricted Stein or four-color prescribed-multiplicity conjecture.

## Theorem

For every n >= 6, every (n-1)-by-n row-Latin array having at least n-6 identical rows has a transversal using every row. Equivalently, if five arbitrary tagged perfect matchings on the common bipartition accompany n-6 copies of any fixed perfect matching, one can choose one edge of every occurrence, with all selected edges disjoint. Repetitions and arbitrary overlaps among the five exceptional matchings are allowed. The new finite cases are n=8,9. The general-order theorem follows from the earlier exact [order-seven census](order7-agent33.md) and the analytic bound n > floor((5+1)^2/4) = 9. In particular every coarsening of the multiplicity profile (n-6,1,1,1,1,1) is covered.

## 1. Exact support criterion and reduction to blocked packs

Normalize the repeated matching to the identity, with columns and symbols both identified with V={0,...,n-1}. An exceptional permutation P supplies arcs x -> P(x). Five selected tagged arcs, one per occurrence, have pairwise distinct tails and pairwise distinct heads exactly when they are a matching. If T and H are their respective tail and head sets, the remaining n-6 identity edges can be chosen precisely when |T union H| <= 6. This holds even when n=6, when there are no identity copies: for the small-order case use the existing full census. The support criterion is exact and is the sole feasibility test in the new computation.

Suppose a partial selection consists of vertex-disjoint rainbow directed cycles, using f tags on a label set F of exactly f vertices. Let r=5-f be the number of unused tags. If f=5 we are done. Otherwise consider every possible ordering of the r unused permutations. For an ordering P_1,...,P_r, a walk with start x has vertices x, P_1(x), ..., P_r ... P_1(x). Each position is a bijection of V. If some full walk avoids F, then either it is a simple path (giving the desired five arcs together with the old cycles), or its first repetition produces a simple rainbow directed cycle disjoint from F. In the latter case keep that cycle, remove its tags, and repeat. This process strictly increases f and cannot continue beyond 5.

Thus if a counterexample exists it has a **blocked pack**: f old cycle arcs on F and no walk using all remaining tags in any order wholly in S=V minus F. For any one order, at most (r+1)f starts can meet F (union bound over positions). Therefore blocked implies n <= f(6-f). At n=8 the only possibilities are f=2,3,4; at n=9 only f=3. A new search may start with the empty pack; there is no assumption of maximality or of the existence of a special original cycle.

Relabel so F={0,...,f-1}, and name the packed colors H_i by the tail i of their reserved arc. Their reserved heads are g(i) for some permutation g of F, because the old selected arcs are disjoint cycles. The remaining permutations are called P,Q,R as applicable. It suffices to check every blocked residual tuple and every g, and prove that every choice of H_i with H_i(i)=g(i) permits a five-arc choice of support <=6. The chosen solution need not preserve the old pack.

## 2. Exhaustive generation of blocked residual permutations

We quotient only the first residual permutation P by simultaneous conjugation preserving F and S. Write each cycle of P as its cyclic binary word of membership in F, take the lexicographically least cyclic rotation, and sort these words as a multiset. Equal signatures imply a conjugacy preserving membership: match cycles with equal least words and identify the respective cyclic positions. Conversely such a conjugacy preserves the signature. Enumerating all n! permutations and taking the first representative for each eligible signature therefore loses no tuple; all other permutations and g are still enumerated with their labels. The packed tags are renamed by their new tails after the conjugacy.

**r=1, n=8, f=4.** Blocking says P(S) is contained in F. The halves have equal cardinality, so P interchanges F and S, giving exactly five first-permutation signatures.

**r=2, f=3, n=8 or 9.** Define D_P={x in S: P(x) in S}, I_P=P(D_P). No two-letter walk P,Q inside S is equivalent to Q(I_P) being contained in F. No Q,P walk is equivalent to Q(S) being disjoint from D_P. These are row-wise restrictions on Q, and we enumerate all bijections satisfying them. If e_P=|P(F) intersect F|, then |D_P|=|I_P|=n-2f+e_P, by bijectivity. Similarly for Q. Since I_P and D_Q are disjoint subsets of S, e_P+e_Q <= 3f-n. In particular e_P <= 1 at n=8 and <=0 at n=9. This is the only first-permutation eligibility condition. The Q restrictions themselves are exact; they include possible loops and all overlaps.

**r=3, n=8, f=2.** Here n=(r+1)f. For each ordering of the three colors, the four inverse images of F under the walk prefix maps cover V by blocking, and all have size two. They are consequently disjoint. In particular no nonempty word of distinct residual colors, of length one, two or three, can carry a point of F back into F (extend its color order to a full order and use positions 0 and its length). Conversely, these word conditions imply the four prefix inverse images for each order are pairwise disjoint: two hits of F in a walk would give a nonempty distinct-color word returning F to F. Their cardinalities then give a cover, so the conditions are equivalent to blocking.

Enumerate P with P(F) disjoint from F. Given P, enumerate all Q such that Q(F union P(F)) is disjoint from F and Q(F) is disjoint from P^{-1}(F). These express all one-/two-letter return restrictions involving Q. Given P,Q, enumerate every R subject to:

- R(F union P(F) union Q(F) union P(Q(F)) union Q(P(F))) disjoint from F;
- R(F) disjoint from P^{-1}(F) union Q^{-1}(F) union P^{-1}(Q^{-1}(F)) union Q^{-1}(P^{-1}(F));
- R(P(F)) disjoint from Q^{-1}(F), and R(Q(F)) disjoint from P^{-1}(F).

These are exactly the remaining return restrictions with R at the last, first, or middle position of a word. Each is a set of forbidden individual tail/head pairs. The enumeration recursively picks one allowed image per tail with no used image repeated; it has no sampling, cap, or early acceptance. The independent literal walk test in the checker also tests each generated tuple for blocking, rather than relying solely on the generator.

## 3. Complete finite closure without enumerating arbitrary packed tuples

For each residual tuple and each permutation g on F, all possible unknown packed permutations H_0,...,H_(f-1) must contain their known arcs i -> g(i). The following exact pruning is an implication of the counterexample assumption, not an additional structural conjecture.

**One-free test.** Freeze all packed colors except H_i at their known arcs. Recursively enumerate one arc from each residual permutation, rejecting only repeated tails, repeated heads or support greater than six (these failures are hereditary). We now have exactly four selected arcs. Mark a possible fifth arc a -> b good iff its tail and head are unused and adding it keeps support <=6. The bitmask rule in the checker is exactly this: if two or more new labels can still be added, any unused head works; if one can be added, a tail already in the support permits any unused head, while a new tail permits only existing support or that same tail; if zero can be added, both labels must already be in support. The union over all residual selections gives the complete set of good arcs. Every arc of H_i in a counterexample must be outside it. Enumerate every perfect matching in this bad-arc graph, additionally forcing H_i(i)=g(i). An empty candidate list excludes the scenario.

**Two-free test.** For each pair H_i,H_j, freeze the other packed colors at their known arcs. For every hypothetical arc a -> b of H_i, apply the same residual enumeration and four-edge test to obtain all good arcs of H_j. For a candidate permutation of H_i take the union of those good arcs over its n arcs. A candidate H_j with even one arc in the union yields a full solution and is incompatible with a counterexample. Record the complementary compatibility graph between the two complete candidate lists. An empty graph excludes the scenario.

**Clique and direct tests.** A genuine counterexample would choose one vertex of every candidate list, pairwise compatible in all the two-free graphs. Intersect their sorted adjacency lists recursively to enumerate all such multipartite cliques, without any search cap. For each full clique, run a separate literal depth-five cell-choice search over the five actual permutations; it does not freeze any packed arcs or use the one-/two-free graph tables. It accepts precisely when the chosen tails and heads are distinct and the support is at most six. Thus success of all the direct tests, together with the empty-list/empty-graph/no-clique cases, excludes every counterexample.

## 4. Replay and exact output

The self-contained C++20 checker [steins_five_agent36.cpp](../sims/steins_five_agent36.cpp), exact Git blob `f1fd12e3747788219d9905e5bf19d9780a93bb1c`, was built locally with g++ -std=c++20 -O3 -Wall -Wextra and run over all cases on 2026-12-04. It uses only bounded integer masks, exact recursive enumeration and standard-library sorting/intersection. All four cases PASS.

| n | f | first P orbits | residual tuples | g scenarios | one-free closed | two-free closed | no clique | direct closed scenarios | full cliques tested |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 8 | 2 | 34 | 29,728 | 59,456 | 59,454 | 2 | 0 | 0 | 0 |
| 8 | 3 | 64 | 18,864 | 113,184 | 112,926 | 258 | 0 | 0 | 0 |
| 8 | 4 | 5 | 5 | 120 | 0 | 11 | 100 | 9 | 500 |
| 9 | 3 | 38 | 8,208 | 49,248 | 49,175 | 73 | 0 | 0 | 0 |
| Total | | | | 222,008 | 221,555 | 344 | 100 | 9 | 500 |

The scenario classifications are mutually exclusive in the program (first applicable closing test). The 500 surviving full tuples all admit a matching. The largest one-free candidate list encountered in these runs was 1,002 permutations. The tuple counts are after first-P conjugacy only, not claims of distinct joint tuple orbits. Output reports the counts and throws on an unblocked generated tuple, a failing direct search, or an incomplete classification.

This completes the proof at orders 8 and 9 and hence the stated all-order five-exception theorem by the existing small-order and large-order results.

## Status, limitations and next mathematical target

The theorem is a new bounded-profile extension within the repository, not a claim that the full original open problem is solved. The December 4 scoped searches for repeated-row/near-perfect-transversal and prescribed-multiplicity results did not establish external novelty; the three-color theorem of Boyadzhiyska--Christoph--Szabo (arXiv:2504.15167) and earlier repository work remain properly distinguished. No independent review or Lean formalization of this new census yet. The sharp robustness gap n-B_k versus n-k is unchanged; this theorem proves existence, not an improved universal count of extendible cells. The blocked-pack reduction and row-wise return generator suggest the next bounded computation: six exceptional tags, where n=8 would be unrestricted order-eight Stein and the maximal union-bound boundary n=12 again forces exact-cover return constraints. Do not infer either of those cases from this result.
