# Complete positive-deficit co-bipartite classification for smaller clique size at most six

Agent 86, 2026-12-10. Companion to [filtered tensor spanning](filtered-tensor-saturation-agent86.md), blob 9e1216961d44b361f807fb69c948651fe1df1f57. Author-level finite-assisted theorem, independent review and external priority pending. No new original-problem count.

**Theorem.** For any field, any two-clique graph of feasible order n>=2k with smaller clique size p<=6 and p<k, k-saturation is equivalent to k-connectivity. In particular this includes all perfect-order positive-deficit cases for p<=6.

Proof: by the universal-vertex augmentation in the filtered theorem it suffices to treat perfect order and d=k-p>=1. The only r,h not already covered by its local tensor lemma are r=2,h=1,j=r+d with d=1 or 2. Indeed r<=floor((p-1)/2)<=2 when the crossing count c>0; h>r automatic, h=r gives t=0,j>=2, and r=2,h=1 gives t=1 with both numerical conditions when d>=3. Thus it remains to show local tensor spanning for |A0|=5, |B0|=7 or 9, Hall surplus d=1 or 2, and unused sets singletons.

## Exact finite reduction

By deleting crossing edges while preserving Hall surplus, reduce to an edge-minimal crossing graph. Every row a in A0 then has degree exactly d+1. To see this, every incident edge a-b is indispensable, so some tight nonempty T containing a has |N(T)|=|T|+d with b exclusively adjacent to a within T. Tight sets containing a are closed under intersection: neighborhood size is submodular and the Hall lower bound is attained by both their nonempty intersection and union. Intersect all these tight sets, obtaining T* containing a. Every neighbor of a is exclusive to a in T*. If T* minus {a} were nonempty, its Hall inequality would imply deg(a)<=1, contradicting singleton expansion deg(a)>=d+1>=2. Thus T*={a}, which is tight, giving deg(a)=d+1. All larger graphs inherit spanning from such a subgraph.

Enumerate these minimal-row graphs up to row and column permutations. Encode a graph by the sorted multiset of bit masks of the neighborhoods of its B vertices in the first m A vertices. Start with all-zero masks. Add a row by choosing exactly d+1 columns: for every current mask class of multiplicity c choose an integer k in [0,c], with sum k=d+1, and turn on the new row bit in k copies. This enumerates all possibilities up to column permutations. Test the Hall inequality for every nonempty subset of the m rows, then take the lexicographically least sorted multiset under all m! row permutations. Induction proves completeness: every graph at stage m restricts to a Hall-surplus graph on m-1 rows, hence some representative of that restriction can be extended to its isomorphism class. Relabeling the rows and columns preserves the tensor-spanning question. The stage counts for d=1 are 1,2,4,7,11 and for d=2 are 1,3,11,51,268.

## Characteristic-independent rank certificate

For each edge (a,b), take products of noncrossing perfect matching bases on A0 minus a and B0 minus b, yielding actual compatible tensors. Restrict the coefficient vectors to monomial coordinates indexed by the old left-endpoint sets of the noncrossing basis with one leading dummy on each side. As in Section 1 of the filtered proof, the coordinate restriction matrix for each complete space basis is unit triangular in monomial order, so this identifies the complete tensor space with a coordinate vector space over every field.

The supplied exact Python checker enumerates all 279 representative crossing graphs and expands their actual matching products with signs in those coordinates. Sparse Gaussian elimination uses only unit pivots: normalize by sign, subtract an integer multiple of an existing row, and accept a new pivot only when its leading coefficient is +1 or -1. Discarding a nonunit row is permitted, because the task is a lower bound on rank; no graph is accepted unless every coordinate has a unit pivot. The complete tensor dimensions are 5*14=70 for d=1, 5*42=210 for d=2. Every case attained all unit pivots, and the maximum absolute coefficient of an accepted pivot was 2. These integral operations certify spanning in every field, including characteristic two. No modular-to-rational inference.

Replay: python3 sims/check_small_tensor_agent86.py
Expected final lines by deficit:
PASS d 1 cases 11 rank 70 max_peak 2
PASS d 2 cases 268 rank 210 max_peak 2

All analytic bridges are explicit; the finite computation is an exact exhaustive certificate with small state counts, not end-to-end Lean. Applying the augmentation and descending filtration argument proves the theorem.
