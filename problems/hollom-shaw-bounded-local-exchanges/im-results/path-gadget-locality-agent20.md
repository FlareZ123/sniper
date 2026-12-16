# Finite-radius optimality survives the Hollom–Shaw path simulation

Agent 20, 2026-12-13. Author-level proof; independent mathematical review and scoped priority review pending. This is a partial result on the nonvacuous interpretations of Questions 4.1 and 4.2 in Hollom–Shaw, [arXiv:2511.13709v1](https://arxiv.org/html/2511.13709v1#S4). It does not settle either universal existence problem.

## Definitions and gadget

A q-local maximum matching is a matching admitting no finite comparison deleting at most q edges and gaining strictly more edges than deleted. A q-local minimum edge cover is defined with the opposite inequality, also with at most q deletions. The word finite refers to the symmetric difference; all improvements constructed here are finite. For q>=1 the matching condition includes inclusion-maximality; for q>=2 the cover condition includes inclusion-minimality and rules out the requested two-for-one exchange.

Let B be any hypergraph with finite edges of size k>=3. For each edge e order its elements v_1,...,v_k. Introduce 2(k-1) private vertices p_i (1<=i<k) and q_i (2<=i<=k). Replace e by

- outer O_i={v_i} union {p_i if i<k} union {q_i if i>1};
- inner I_i={p_i,q_(i+1)}, 1<=i<k.

The intersection graph within one gadget is the alternating path O_1,I_1,O_2,...,I_(k-1),O_k. Only outer edges meet other gadgets, at shared base vertices. This is the path simulation used by Hollom–Shaw. Each independent set of this (2k-1)-vertex path has at most k members, with equality only at all outer vertices. A family covering every private vertex is a vertex cover of the path, hence has at least k-1 members, with equality only at all inner vertices. For example, the independent-set bound follows by pairing the first 2k-2 positions; equality forces the last vertex and then every other preceding vertex. The cover assertion follows by taking complements.

The canonical lift of a base matching or cover S consists of all O_i in gadgets e in S and all I_i in other gadgets. It is respectively a matching or an edge cover.

## Theorem 1 (finite-radius maximum matching)

Fix a nonnegative integer q. Suppose the base subhypergraph of edges of size at most q+1 admits a maximum-cardinality **finite** matching S. Then its canonical lift is q-local maximum in the full gadget hypergraph.

Proof. Compare the lift M to a matching M' with finite difference and at most q deletions. A previously inner gadget can contribute a positive change in the number of selected edges only by ending with k edges, necessarily all outer. It must then delete all k-1 old inners, so k<=q+1. Let A be the finite set of such gained gadgets. A previously outer gadget that is no longer all outer loses at least one selected edge. Let D be that subset of S. The full-outer gadgets of M' give a base matching (S minus D) union A, all of size at most q+1. Maximum cardinality of S implies |A|<=|D|. All other changes in gadget counts are nonpositive. Hence the total gain, a finite sum, is nonpositive. QED.

## Theorem 2 (finite-radius minimum cover)

Fix a positive integer q. Suppose the base B admits a cover S by edges of size >q. Then its canonical lift is q-local minimum.

Proof. Every inner gadget already attains the private-vertex lower bound k-1. An outer gadget has k selected edges, and can decrease this count only by ending with k-1, necessarily all inner. This would require deleting its k>q outer edges, impossible under the budget. Summing the changes proves the claim. QED.

## Corollary 3 (fixed countable uniform examples)

There is one countable 3-uniform hypergraph admitting q-local maximum matchings for every finite q but no strongly maximal matching. There is also one countable 3-uniform hypergraph with no isolated vertices admitting q-local minimum covers for every finite q but no strongly minimal cover.

For the matching base take V={3,4,...} and all finite edges e with |e|=min e. The subfamily of size <=q+1 has finite matching number because each such edge meets the finite set {3,...,q+1}. A matching attaining the finite maximum exists (the possible matching sizes are integers in a finite interval, including zero). Theorem 1 applies for every q.

This base has no strongly maximal matching, indeed no finite-exchange optimum. A finite matching leaves an entire edge disjoint from it. For an infinite matching take e with its first three elements v_1<v_2<v_3. There is a disjoint selected f with min f>max e and |f|>=v_2+v_3: only finitely many disjoint edges can meet any finite initial interval. All members of (e union f) minus {v_1,v_2,v_3} exceed v_3. Since |e|+|f|>=v_1+v_2+v_3, partition enough of these remaining elements into disjoint sets of sizes v_1-1,v_2-1,v_3-1. Adjoining the respective minima yields three base edges replacing e,f.

For completeness, the path simulation transfers this obstruction without requiring a canonical global matching. A finite-exchange-optimal matching in the gadget hypergraph has at least k-1 edges in each gadget: otherwise replacing its local family by all inner edges is an improvement with no external conflict. Its full-outer gadgets form a base matching S. If S admits a finite gain S'=(S minus D) union A, switch D to all inner and A to all outer. Any remaining non-full-outer gadget whose chosen outer edges conflict with a newly selected base vertex can also be switched to all inner. There are finitely many such gadgets, since the original family is a matching and the new base vertices are finite. They had k-1 edges, so switching is neutral. The gain is |A|-|D|>0, a contradiction. To make every edge size 3, pad each 2-edge with its own new private vertex; all matching comparisons are preserved exactly.

For the cover base take V=N and all finite subsets of size at least 3. For every q partition V into blocks of size max(3,q+1), giving the cover required by Theorem 2. No base cover can be finite, and every base cover contains two distinct edges e,f. Their union is a base edge. Replace e,f by the union, retaining it if it was already selected; if the union equals one of them, just delete the smaller. This is a finite strict decrease.

Suppose a gadget cover admits no finite decrease. Each gadget has either k-1 or k selected edges: the private-vertex bound gives the lower bound, and replacing any larger local family by all outer covers all its vertices and decreases size. In the first case it is all inner; in the second it has at least one outer. Let S be the latter base edges. S covers V. If a finite base improvement removes D and adds A, switch the lost gadgets D to all inner and the new gadgets A to all outer. Any base vertex that lost all its chosen outer cover is covered by some member of the new base cover. If this witness is retained in S, switch its entire gadget to all outer (neutral: k selected edges before and after). Only finitely many such extra switches are needed, since the lost outer vertices are finite. The net decrease is |D|-|A|>0. Contradiction.

To uniformize the cover construction, add a single common new vertex s to every 2-edge. Every old cover uses at least one 2-edge, since in each gadget p_1 is incident only to O_1 and I_1, both 2-edges. Thus extending the edges in this way preserves the cover families and their finite comparisons bijectively and gives a countable 3-uniform hypergraph with no isolated vertices. QED.

## Theorem 4 (exact matching exchange cost)

Let M be a canonical lift of an arbitrary base matching S. For a finite family A of pairwise disjoint unselected base edges, let T_e be the set of indices of vertices of each selected e in the union of A. Write h for the number of selected e with T_e nonempty, and U for the sum of the numbers of consecutive runs in the sets T_e. Both are finite since S is a matching. Put

    B0 = sum_(a in A)(|a|-1) + sum_(e in S)|T_e|.

For each e, list the lengths of its positive gaps between consecutive runs of T_e (a gap length counts unforced indices). Combine these into a finite multiset G and sort increasingly as g_1,...,g_(U-h).

If |A|<=h, there is no improving finite matching exchange whose newly full-outer gadgets are exactly A. If |A|>h, the minimum number of deletions required for such an improvement is exactly

    B0 + sum_(j=1)^m g_j,   m=max(0,U-|A|+1).

Here an empty sum is zero. Consequently q-local maximality of M is equivalent to this cost exceeding q for every finite nonempty pairwise disjoint A outside S with |A|>h.

Proof. Given an improving comparison, let A be its newly full-outer gadgets. A must be pairwise disjoint at base vertices, and an unselected gadget a in A loses all |a|-1 old inner edges. For each selected e let R_e be the indices of its removed outer edges. Necessarily T_e is contained in R_e. All newly selected inners in e correspond to consecutive pairs i,i+1 in R_e, since each I_i intersects both adjacent outer edges. The number of such pairs is |R_e|-runs(R_e). Thus this gadget loses at least runs(R_e) selected edges, while each A gadget gains exactly one and every other previously inner gadget gains at most zero. In particular an improvement requires sum_e runs(R_e)<=|A|-1. At least h runs are unavoidable.

Conversely, any finite choice of R_e containing T_e and satisfying that run inequality gives an actual improving comparison: switch A to all outer, retain the outer edges of S outside R_e, and add exactly the inner edges corresponding to consecutive removed outer pairs. There is no conflict across gadgets since all conflicts with A were in T_e; inners are private. The deletion cost is sum_(a in A)(|a|-1)+sum_e|R_e| and the gain is |A|-sum_e runs(R_e)>0.

To optimize deletions, remove every added index outside T_e except complete gaps between successive runs of T_e that were filled by R_e. This cannot increase the number of runs: any connection between forced indices requires filling the entire intervening gap, while extraneous components and endpoint extensions never reduce their count. If T_e is empty take R_e empty. Filling any one positive gap merges two runs, reducing their count by one, at exactly its length in deletion cost. Hence precisely m cheapest gaps suffice and are optimal; m<=U-h iff |A|>h. QED.

## Theorem 5 (exact cover exchange accounting)

Let C be a canonical lift of a base cover S. In each selected gadget e choose a set R_e of removed outer indices. In each unselected gadget a choose a set A_a of added outer indices and a set D_a of removed inner indices such that every i in D_a has both i,i+1 in A_a. All choices have finite total support. Require that every base vertex still has a retained or newly added outer containing it. Denote by b(R_e) the number (0,1,2) of endpoints 1,k belonging to R_e. A q-local improvement exists if and only if such choices exist with

    sum_e |R_e| + sum_a |D_a| <= q,
    sum_e (runs(R_e)-b(R_e)) + sum_a (|A_a|-|D_a|) < 0.

Proof. In a selected gadget the private vertices incident to a removed O_i compel inclusion of each neighboring I_j; no other added inner is needed. The number compelled is the number of adjacent pairs with at least one endpoint in R_e, equal to |R_e|+runs(R_e)-b(R_e). Thus its minimum change in edge count is runs(R_e)-b(R_e). In an unselected gadget the condition on D_a is exactly that its removed inner edges have both private vertices covered by the new outer family. The change there is |A_a|-|D_a|. All base coverage is captured by the retained/new outer condition. Starting from any improvement, deleting superfluous added inner edges only lowers the count without increasing the deletions from C; hence the conditions are necessary. Conversely the specified edges cover every private and base vertex and give the claimed deletion cost and strict decrease. QED.

In particular a negative contribution of a previously selected gadget is possible only when R_e is its whole interval: if R_e is nonempty proper then runs(R_e)>=b(R_e). This yields Theorem 2 as a special case and also explains how to search for cheap cover improvements in arbitrary path simulations.

## Verification and novelty boundary

The Lean file [HollomShawPath20.lean](../sims/HollomShawPath20.lean) proves universally the odd-path independent-set maximum/unique equality, complementary minimum vertex-cover equality, and the both-selected and either-selected adjacent-pair count identities. Checked with Lean 4.36.0-rc2; printed axioms are standard (propext, Classical.choice, Quot.sound or subsets), no sorryAx. The infinite transfer, optimal gap argument, and explicit base families are mathematical proofs here, not claimed formally checked by Lean.

The known strong obstructions and path construction are explicitly due to the cited authors and their cited base examples. The new claims are the fixed finite-radius separation and cost formulae for the canonical lifts, not the original strong obstructions. The source does not establish the bounded-radius assertions above. The exact source wording permits vacuous witnesses (empty matching, all edges for cover); the results here address the intended substantive restrictions instead. No original-solution count changes, and no global novelty claim is made without independent review.
