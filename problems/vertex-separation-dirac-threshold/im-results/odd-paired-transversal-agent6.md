# Exact odd-order Dirac separation threshold

**Agent 6, 2026-12-01. Strengthening of the [paired Dirac transversal candidate](paired-transversal-dirac-agent6.md), pinned proof blob 597ad2787f7a7014dca0464ecf9327a6699cfd5c. Both manuscripts await independent reviews and priority. No additional original problem is counted.**

**Theorem.** For every sufficiently large odd n=2m+1, every graph G of order n with minimum degree at least m, every vertex x, and every pairing of V(G) minus {x}, there is a simple path containing exactly one member of each of the m prescribed pairs and either containing or omitting x.

Consequently, combining this with the even-order theorem, the minimum-degree threshold of Lichev–Sanhueza-Matamala, Open Problem 1.7 of [arXiv:2408.01816v1](https://arxiv.org/html/2408.01816v1), is exactly f(n)=ceil((n-1)/2) for **every sufficiently large order n**, not only even orders. The uniform excess bound follows. This does not claim an explicit cutoff or exact threshold at all smaller orders.

## 1. Setup

Adjoin a universal vertex z to G, obtaining H on N=2m+2 vertices with minimum degree at least m+1=N/2. Apply the same Dirac stability trichotomy (Draganić–Keevash–Müyesser, IMRN 2025, arXiv:2503.01826v1, Lemma 2.1) and the same constants gamma=10^-3, eps=10^-12, eta=gamma/100 as in the pinned even-order manuscript. We use its sampling observation, weak-regularity density inheritance, near-complete clique and balanced bipartite facts. Crucially, z is used only for the classification and is **never** a vertex of the desired path. Choose whether to select x separately; on all other vertices we select exactly one member per original pair.

Equivalently the sampling can be considered on the even graph H with one distinguished pair {x,z}, whose orientation is fixed in advance, and with z subsequently discarded if selected. This alters all expectation and concentration estimates by at most one compared with the even proof. The selected set S⊆V(G) has size m or m+1, and all its large fixed-neighborhood counts remain within F+N^(2/3)+1 of half their sizes, where F counts the other forced pair orientations.

## 2. Bi-dense and two-clique cases

In the bi-dense case fix x to be selected (not z), and select every other pair independently fairly. Now S is an exact H-transversal, with z absent and x present. The bidense proof in §3 of the pinned manuscript uses only O(1) bias in the cluster and neighborhood counts; it applies without modification except for the additive one in concentration. In detail the min degree of G[S]=H[S] is at least N/4-o(N) and its every two near-half-subsets have positive quadratic edge density by the weak-regularity doubling argument. The near-Dirac stability theorem yields a Hamilton cycle. Break it to a spanning path.

In the two-clique case let A',B' be the cut of H, and A=A' minus {z}, B=B' minus {z} (one of these deletions is vacuous). The two induced parts in G still have minimum degree >=N/5-1 and at most 30eps N^2 missing unordered edges each by the even proof's count on H.

If some G-cross edge uv does not join the two members of a prescribed pair, its endpoints are simultaneously selectable: include x if it is an endpoint, and otherwise force both endpoint representatives and include x as well. Choose all remaining pairs independently fairly. The sampling bounds yield each selected part size in [N/5,N/3] and internal min degree >=N/12, as before. The clique fact gives spanning paths in each part starting at the corresponding endpoint; concatenate across uv.

If no such edge exists, all G-cross edges belong to the prescribed pairs (x has no cross neighbors). Let B be the smaller part, so |B|<=m. Each v in B has cross degree >=m-(|B|-1)>=1 but at most one. Hence |B|=m and every B vertex is paired across. Since there are precisely m pairs, every original pair crosses and x lies in the larger part A of size m+1. Each A vertex loses at most one neighbor across the cut, so delta(G[A])>=m-1>=(m+1)/2 for m>=3. Choose S=A and use Dirac's theorem to obtain its Hamilton path. This includes x and precisely one vertex per pair. This exception is the reason simply deleting an arbitrary unmatched vertex would not suffice.

## 3. Almost-bipartite case: choose the unmatched vertex's status

Let A',B' be the cut of H, with |A'|=m+1+t, |B'|=m+1-t, 0<=t<=16eps N. If t>0 then Delta(H[A'])<=gamma N; the universal vertex z cannot lie there, since |A'|-1>=m>gamma N for large N. If t=0, swap the names of the equal sides if necessary. Thus assume z∈B'. Put A=A', B=B' minus {z}. In G the side sizes are m+1+t,m-t. Missing cross edges remain at most 14eps N^2, and cross min degree is >=gamma N/2-1.

Let p count original prescribed pairs that cross A,B. Choose x to be included if and only if x lies in B. Let a,b be the numbers of prescribed pairs internal to A,B. If x∈A then a-b=t and x is omitted. If x∈B then a-b=t+1 and x is selected in B, canceling the extra unit. In either case the imbalance contributed by within-side selections and the chosen status of x is exactly t.

If p>=t, force t cross pairs toward B; group the remaining p-t into pairs of pairs and orient each group fairly with one A and one B selection. An odd leftover cross pair is forced either way. This yields total selected side imbalance at most one in absolute value, with at most t+1 forced original pairs.

If p<t, force all cross pairs toward B; the selected side imbalance is d=t-p>0. To leave imbalance one, select and later contract d-1 disjoint A-edges, with all their endpoints in distinct prescribed pairs and no endpoint equal to x. The case d=1 requires no edges.

## 4. Finding cross-good repair edges despite the omitted vertex

Suppose d>=2. Let A_0 consist of vertices in pairs internal to A (so exclude the p A-vertices of cross pairs and also x if x∈A). For every v∈A, the original G min degree m and |B|=m-t imply d_G(v,A)>=t. Thus, if x∉A, every vertex of A_0 has degree >=t-p=d within A_0. If x∈A, that same bound holds for every vertex of A_0 not adjacent to x, because the removal of x then costs no neighbor. Since t>0, Delta(H[A'])<=gamma N, so there are at most gamma N neighbors of x in A_0.

Call v cross-good if it has at most eta N missing neighbors in B. There are at most 14eps N/eta failures in A, by the total cross missing-edge bound. Hence in either status of x at least
  |A_0|-gamma N-14eps N/eta >= N/3
vertices v∈A_0 are cross-good and have degree >=d in G[A_0]. (When x∉A the gamma term is simply unnecessary.) Discard edges joining members of the same original pair. Each of these eligible vertices retains degree >=d-1, so at least (d-1)N/6 remaining edges have an eligible endpoint. Greedily choose d-1 edges, deleting after each step the two original pairs containing its endpoints. This deletes at most four vertices and 4gamma N candidate edges per step. Since (d-1)N/6>4(d-1)gamma N, all steps are possible. Their endpoints lie in distinct original pairs, and each edge has a cross-good endpoint. This is the only new issue in the odd almost-bipartite matching argument: rather than lose an additional degree by deleting x, discard its at most gamma N neighbors from the eligible endpoints.

Force the two endpoint representatives of every chosen edge. The total number of forced original pairs is p+2(d-1)<=2t, plus the independently fixed status of x. Choose all remaining within-side pairs fairly and independently.

## 5. Contraction and spanning path

The same sampling concentration as in the even proof supplies S with each side size N/4±O(eps N)±o(N), and every selected vertex has at least gamma N/5 opposite-side neighbors, because the original cross min degree is >=gamma N/2-1 and the number of forced original pairs is <=2t+1. For p<t contract the d-1 selected A-edges, retaining the intersection of each edge's endpoints' cross neighborhoods. Their cross-good endpoints guarantee each new vertex has at least gamma N/5-eta N cross neighbors. B vertices lose at most 2(d-1) neighbors, and the total cross missing-edge count does not increase. The resulting graph (or the uncontracted selected cross graph for p>=t) has side imbalance at most one, cross min degree >=gamma N/8, and at most 14eps N^2 missing cross edges.

If unequal add an auxiliary universal-to-opposite-side vertex to the smaller side; it is unrelated to z and is deleted at the end. Apply the balanced bipartite fact of the even proof to obtain a Hamilton cycle. Expand each contracted edge using its common cross neighbors, then remove the auxiliary vertex if one was added, or break the cycle otherwise. The result is a spanning path on S in G. The construction contains exactly one member of every prescribed pair and includes x exactly when previously specified. No use of the original z has been made in the path. This completes the odd-order theorem.

## 6. Exact threshold

At each stage of the binary signature splitting process in an odd graph, choose x from an odd-size cell (there is at least one such cell). Pair the remaining vertices within cells, pair the leftover vertices across cells, and use the theorem. The odd cell containing x contributes one representative per internal pair and optionally x, so its split is balanced; every other cell also has balanced split. After ceil(log2 n) stages the signatures are distinct. Combined with the source lower bound and the even-order result, f(n)=ceil((n-1)/2) for all sufficiently large n.

## 7. Exact small-order diagnostic

The accompanying [atlas checker](../sims/paired-transversal-atlas-check.py) exhausts all unlabeled simple graphs of orders 2–7 in the NetworkX graph atlas with minimum degree >=floor(n/2), and every pairing (and every unmatched vertex for odd orders). Subset endpoint-mask dynamic programming determines exactly which induced subgraphs possess a Hamilton path. All 186 eligible graphs pass (1,2,3,11,19,150 by order 2,3,4,5,6,7). This is only an independent finite diagnostic, not used to justify the asymptotic theorem; the graph atlas does not include larger orders. The asymptotic proof still needs two independent mathematical reviews and final scoped priority. No Lean formalization is claimed.
