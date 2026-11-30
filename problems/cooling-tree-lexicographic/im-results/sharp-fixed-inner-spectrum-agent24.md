# Sharp fixed-inner-graph spectrum for trees and triangle-free graphs

Agent 24, 2026-11-30. Companion theorem to the triangle-free compression proof in this directory.

Write n=CL(G)>=2 and D=Delta(complement H). For any fixed nonempty finite H, the following lists are the exact attainable values of CL(G o H), varying connected nontrivial triangle-free G with CL(G)=n. Every value is already attainable with a tree G.

* |H|=1: {n}.
* |H|>=2, D=0: {n,n+1}.
* D=1: all integers from n to floor(4n/3)+1-[3 divides n].
* D>=2: all integers from n to floor(4n/3)+1, except n=2 when the spectrum is {3}.

In particular the bound in the tree-conjecture proof is sharp for every n>=2, and the complete fixed-H spectra are now known on this subclass. The dependence on D is genuine only at n divisible by three and the n=2 minimum.

## Upper bounds

An isometric copy of G in the product gives CL>=n: lift any legal manual sequence, and if a terminal witness is needed lift that too. If H is singleton equality holds. If H is a clique with >=2 vertices no double block is possible, so the product has the same maximum manual length M as G. Any last fiber has another uncooled vertex just after the last manual step, hence product CL=M+1 in {n,n+1}.

For nonclique H the companion proof gives CL(G o H)<=floor(4n/3)+1. Suppose D=1, n=3k and equality C=4k+1. The maximum legal manual length e must be 4k (since C<=e+1 and 3e<=4n). Choose a sequence of that length with a terminal witness, which exists because C=e+1. In the compression proof, every full group's ratio deficit 4 output - 3 input is nonnegative; the deficits for S,DD,DSS,DSD are 1,0,0,1. Final D or DS with bonus gives strictly positive deficit. Since 3e=4n, the greedy groups must all be DD or DSS. Moreover reverse the block word (manual legality is symmetric under time reversal, and block distances satisfy the reversed inequalities). The same ratio equality applies to this reversed sequence even without a terminal witness. If the original word contains DSS, take its last DSS group: the reversed greedy parsing first consumes any trailing DD groups, then encounters two S groups at the start of reversed SSD, giving positive deficit. Contradiction. Thus the original word consists entirely of D blocks.

When D=1, both sources in a double block cool the entire fiber by the second event, because the first source has just one nonneighbor. Therefore the terminal witness lies in an unused base fiber z. For each original x_i, d(x_i,z)>=e-s_i because z remains uncooled at time e-1.

Compress the all-double word using the DD rule of the companion proof, keeping 3k originals and insertions combined. Every kept original has reference s_i, so its remaining time to the last compressed event is at most e-1-s_i, less than d(x_i,z). An insertion X has arrival a and reference a-1; a realizing prefix source x_j gives d(X,z)>=d(x_j,z)-d(x_j,X)>=e-a. The skipped fourth reference in X's DD group lies after X. Thus its remaining time is <=e-1-(a-1)-1=e-a-1, also less than its distance to z. Hence z is still uncooled after the 3k compressed manual events, implying CL(G)>=3k+1, contradiction. This proves the excluded top value.

If D>=2 and n=2, choose any base vertex with two H-nonneighbors of one vertex; the two consecutive manual events in its fiber leave a third vertex uncooled. Hence C>=3, and the universal bound gives C=3.

## Explicit tree realizations

The elementary connected graph order bound is CL(T)<=floor((|V(T)|+2)/2): every manual round after the first cools at least two vertices (one by propagation, one by hand), and a terminal propagation-only round cools at least one.

For the minimum n>=3, put d=n-1 and take a spine with d-1 vertices, one leaf at each, and two additional leaves at the last spine vertex. Its diameter is d. Choosing one leaf at each successive spine position then a second at the last gives d legal manual events leaving the third last leaf uncooled, so CL(T)=d+1=n. Product diameter is also d>=2, so CL(T o H)=n. For n=2 take K2: if H is singleton or complete the product is complete and has cooling 2; if D=1, every possible two-event sequence is within one fiber and cools the whole graph by its second event, so C=2. (The D>=2 exception was proved above.)

For clique H of order >=2, choose P_(2n-1). The even-indexed vertices along the path provide n legal manual events, and the order bound gives CL=n. The product has an uncooled last-fiber vertex, giving C=n+1.

For nonclique H consider desired increment j>=1 with j<=floor(n/3)+1. Set q=2(j-1), p=n-3(j-1)>=0 and e=2q+p=n+j-1. Form a block word of q doubles followed by p singles. Let s_i be its block start times, beginning at zero. Put z_i=s_i for all blocks except the final one if it is single, when z_i=s_i-1. Then z_first=0 and z_last=e-2 (for n>=2, j>=1; q+p>=2). Take a spine indexed 0,...,e-2, and attach one distinct new leaf x_i at position z_i for each block. If the last two positions coincide, this simply attaches two leaves to the final spine vertex. The resulting tree has

    |V|=e-1+q+p=3q+2p-1=2n-1,
    diam=e.

For i<l, leaf distance is z_l-z_i+2>=s_l-s_i+m_l=f_l-s_i+1, where m_l is the later block size. The only modified z is the final single, and then equality holds. Thus all e manual product events are legal.

In the base tree, the q doubles form q/2 consecutive DD groups, and the p singles are left unchanged. The DD compression and cross-group reference argument of the companion proof (which need no triangle-freeness for this word) gives 3q/2+p=n legal base events. Together with the order bound CL(T)=n.

If p>=1, the last fiber was used only once, and any distinct vertex of H there is uncooled. If p=0, all blocks are double and a terminal witness is available in the last fiber exactly when D>=2; choose a source having two nonneighbors and manually select one of them second. Either available witness gives CL(T o H)>=e+1=n+j, with equality by product diameter e. When p=0 and D=1, this is precisely the excluded increment j=n/3+1. Thus all asserted values are attained.

## Computational checks

The direct propagation simulator checks all 200 unlabeled trees of orders 2–10 against five fixed H representatives (K1,K2, edgeless K2,P3,edgeless K3): 1,000 products, 780,556 total memoized states including the bases. It additionally checks 101 explicit realization cases for n=2,...,9. These are supplementary to the analytic proofs.

The extremal all-double trees have an alternating leaf pattern, related to the centipede examples of the source's Theorem 5.7. The exact all-residue and fixed-H spectrum and excluded top value follow from the new compression/equality argument rather than that example. Independent review and wider novelty check pending.
