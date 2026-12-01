# Classification and exact count of all unrestricted high-degree persistence optimizers

Agent 44, 2026-12-01. Companion to the [exact high-degree pointwise profile and total persistence](high-degree-profile-agent44.md). Independent review and external novelty assessment pending.

Let p=k+1>=2, 0<=s<=p, n=2p+s. We classify every edgewise filtration of the labeled complete graph that maximizes total degree-k persistence over a field. In particular the maximizing orders are the same in every characteristic. Use the notation Q_j from the profile theorem.

## 1. Complete structure

An optimal order consists of precisely the following stages.

1. Choose s extra vertices, and partition the remaining 2p vertices into p pairs. Insert all 2p(p-1) cross-pair edges of the core in arbitrary order, with the extras isolated.
2. Choose an order x_1,...,x_s of the extras and distinct designated core pairs P_1,...,P_s. For j=1,...,s, insert a contiguous block of 2p+j-3 edges, all incident to x_j. At the start of this block the processed extras x_1,...,x_{j-1} have enlarged their designated pairs into triples. In the first 2p-2 insertions choose exactly two neighbors in each of the other p-1 parts (the only possible two in a pair, any two in a triple), in arbitrary order. In the remaining j-1 insertions add the missing third neighbor in each previously enlarged triple, in arbitrary order. There are no edges from x_j to its own pair. The end of the block is the Q_j stage.
3. At the balanced peak (Q_s), insert one of the three internal edges from each triple, in arbitrary order of the triples. Finally insert the remaining p+s edges in arbitrary order.

Conversely every such order is optimal. In the case s=0 the middle blocks and triple mergers are empty.

### Proof of necessity

The profile theorem implies an optimizer attains every pointwise bound, its first positive stage is the core plus s isolates, and its peak is the balanced p-partite graph, with every original core pair intact. Every peak triple contains exactly one original extra and its designated core pair. All graphs before peak are subgraphs of this fixed peak, and all their degree-(p-1) homology is literally the space of top-dimensional cycles (there are no p-dimensional simplices or top boundaries).

We induct over j. Suppose the first j-1 extras have been processed into full triples, with the other extras isolated. This is true at j=1. Between Q_{j-1} and Q_j there are m=2p+j-3 insertions, and the Betti number must rise from 2^(j-1) to 2^j.

If a newly processed vertex x appears with nonzero coefficient in a top cycle, the portion of the cycle involving x induces a nonzero (p-2)-cycle in its link. To see this, write the oriented top chain as x * c + c' with c' avoiding x. The vanishing boundary coefficients on faces containing x say that c is a reduced cycle. The link has dimension at most p-2, so c is not a boundary; its vertex count is at least 2(p-1) by the minimum-order lemma. Thus x must be incident to at least 2p-2 newly inserted edges. Two distinct previously isolated extras occurring in cycles would need at least 4p-5 inserted edges, even allowing their common edge to count twice. For p>=3, m<=3p-3<4p-5. For p=2, j=1 gives m=2<3; at j=2 there is at most one extra left because s<=p. Hence at most one previously isolated extra can appear in the support of any top cycle at Q_j.

At least one must appear, because otherwise the rank would remain 2^(j-1). Call it x_j. All cycles are now supported on the core, previous extras, and x_j. The induced peak subgraph on these vertices has j triples and p-j pairs, of top rank exactly 2^j. The actual cycle space is a subspace of its top cycle space, with equal dimension, hence identical. Every cross-edge of this induced peak graph lies in the support of some top cycle: select a two-point difference on each part, including the desired endpoints, and take their join. Consequently no cross-edge can be absent. All m inserted edges must therefore be exactly those from x_j to the other parts of the processed graph. The original isolated condition is preserved for the remaining extras.

Within the block, before x_j has neighbors in all other parts, at least two in each, the link has zero degree-(p-2) rank. In general its top rank is the product over the other p-1 parts of max(0,a_i-1), where a_i is the number of neighbors in that part. The relative sequence gives the old rank 2^(j-1) plus this product. At the first required increase, exactly 2p-2 edges have been inserted, so the two neighbors per part condition is forced. All remaining edges then complete the previous triples one by one. The profile theorem already forces the postpeak triangle-merger schedule, and no positive stages exist outside the specified interval. This proves necessity and sufficiency.

## 2. Number of labeled optimal edge orders

Write N_opt(p,s) for the number of permutations of all C(n,2) labeled edges attaining the unrestricted maximum. Then

    N_opt(p,s) =
      n!/(2^p (p-s)!) *
      (2p(p-1))! *
      ((2p-2)!)^s *
      3^[s(s+1)/2] *
      (product_{r=0}^{s-1} r!) *
      s! (p+s)! .

Indeed choose the extras and core matching in C(n,s)(2p)!/(2^p p!) ways. Choose their block order and distinct assigned pairs in s! p!/(p-s)! ways. Permute the initial core edges in (2p(p-1))! ways. For block j, choose the neighbor pair in each prior triple (3^(j-1) possibilities), permute the first 2p-2 edges and then the remaining j-1 edges separately, giving 3^(j-1)(2p-2)!(j-1)!. At the peak choose the merging edge in every triple and their order, giving 3^s s!, and permute the remaining p+s edges freely. The choices are recoverable from the order: the first positive graph uniquely identifies extras and matching, the contiguous blocks identify order and assignments, and all subsequent choices are explicit. Therefore there is no overcounting.

## 3. Exact persistence rank invariant and barcodes

For completeness the entire barcode of any maximizing order can be recovered without homology matrix reduction. Index the assigned triples in block order, with P_i={a_i,b_i}. The reduced H_0 of triple i at peak is the 2-space U_i spanned by u_i=a_i-b_i and w_i=x_i-a_i. Unassigned pairs give fixed rank-one factors. The peak top homology is the tensor product of these spaces (join degree shifts understood).

Consider a positive stage in block j, counting its start as part of the block. The cycle space inside the peak has direct sum decomposition

    (tensor_{i<j} U_i) tensor u_j tensor (tensor_{i>j} u_i)
    plus
    (tensor_{i<j} T_i) tensor w_j tensor (tensor_{i>j} u_i).

The second summand is absent until 2p-2 block edges have been inserted. Thereafter T_i is the reduced H_0 subspace of the selected neighbors of x_j in triple i: the line spanned by their difference for two neighbors, or the full U_i for three. Other parts contribute their pair lines. To prove the formula, contract a peak chain against the coordinate at x_j in part j. Its resulting tensor must be supported entirely on neighbor vertices in other parts; the supported reduced cycle space is the tensor of their reduced H_0 spaces. The coefficient of w_j is thus precisely in the displayed tensor, whereas the u_j term is unrestricted. Equivalently, the joins in the second summand exist in the actual graph, and their dimensions together with the old summand give the exact deletion-link rank.

At a postpeak stage let M be the set of already merged triples, with merging edge e_i in triple i. The map pi_i on U_i is the identity if i is unmerged and the quotient by the difference of the endpoints of e_i if i is merged. This is the natural map on reduced H_0; the entire peak-to-late map is their tensor product. Rank is zero if any future pair i>j has been merged along its core edge, since pi_i(u_i)=0. Otherwise define

    R_old = 1_{pi_j(u_j) != 0} product_{i<j} rank(pi_i on U_i),
    R_new = 1_{second summand present} 1_{pi_j(w_j) != 0}
            product_{i<j} rank(pi_i on T_i).

Each full triple factor has rank 2 before merging and 1 afterward. A neighbor-pair line has rank 1 except when precisely that pair is merged, when it has rank 0. The cross-peak inclusion rank is R_old+R_new if j is unmerged, and max(R_old,R_new) if j is merged. Indeed in the first case the two j-factors are independent; in the second, whenever both terms survive they have the same j-line and the second image is contained in the first. All claims hold over every field because the three pair-difference lines in a triple are distinct over every field, including F2.

Before peak the inclusion rank between positive stages is the source Betti number (injectivity). After peak it is the target Betti number (surjectivity). Zero stages give zero rank. For s=0 there is one bar. These rules give the complete rank invariant r(i,j). For birth stage b and death stage d, the multiplicity of the interval [b,d) is

    r(b,d-1)-r(b-1,d-1)-r(b,d)+r(b-1,d),

with zero outside the filtration. In particular all optimal barcodes are field-independent, even though their individual interval lengths may depend on the neighbor choices and triangle-merger edges.

## 4. Independent computations

The supplementary Python checker uses direct augmented F2 boundary ranks, not the structural classification, to count paths through the subgraph lattice between fixed labeled start and peak, for p,s = (2,1),(2,2),(3,1),(3,2),(3,3),(4,1),(4,2). The counts are respectively 2, 24, 24, 3456, 4478976, 720, 3110400, agreeing with the block-order factor. It also checks 2,335 cross-peak inclusion ranks on random explicit maximizing orders, by computing source cycles and reducing modulo target boundaries. These agree with Section 3. Run python check-high-degree-optimal-orders-agent44.py beside the earlier checker with Python 3 and NetworkX. The proof does not depend on these tests.
