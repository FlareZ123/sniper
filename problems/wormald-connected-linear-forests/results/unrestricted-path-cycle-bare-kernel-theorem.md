# Arbitrary bare paths and cycles without the tree-component hypothesis

Agent 2, 2026-11-30. Candidate partial theorem for the connected Wormald problem. Analytic extension of the earlier four-edge construction using the [composite buffer lemmas](composite-buffer-lemma.md). Independent review and novelty assessment pending.

## Statement

Let K be a loopless bridgeless cubic kernel. The bare-edge subgraph H has maximum degree at most two; its paths and cycles may be arbitrarily long. Every ordinary nonbare edge is replaced by any nonempty chain of child-bearing vertices, with no attachment-family or qualifying-child requirement except the repair budget below. At nonroot the distinguished suppressed parent edge is nonbare (the two actual parent chains each have weighted score eight). The child pieces realize the existing sixteen rooted families, and the weights for the score are the earlier 0/1/2 family weights.

Select any ordinary chains with unit counts a_i positive and odd, where each selected chain has weighted score at least 32*a_i-1. Require

    sum a_i >= 19380 at a root, or >=19384 at a nonroot.

Then every such root of total order divisible by four decomposes into isomorphic spanning linear forests with component **order at most nine** (path length at most eight). Every such nonroot block realizes each desired F0 or F4 boundary profile according to its piece-order residue, with all closed counts of orders six through nine balanced. The latter is interpreted in the natural extended profile semantics: the four coordinates at orders 2,...,5 are the old family vector, and all four longer difference coordinates vanish. All child pieces and other admitted blocks can be mixed in the block-tree induction, because balanced longer components cancel in signed counts and open boundary fragment sizes are unchanged.

In particular **one ordinary chain** of weighted score 620191 at root or 620319 at nonroot suffices for the budget (19381 or 19385 odd unit buffers), irrespective of the kernel order, placement of the chain, or lengths and numbers of the other chains. The earlier theorem required a double-free short-end chain in every tree component of the remaining nonbare graph. No such condition is needed here. This theorem concerns the original isomorphism problem and a weaker constant length bound, not a proof of the unrestricted four-edge conjecture.

## 1. Local signed structure without short double-free edges

Use exactly the structural construction in sections 2 and 3 of the [unbounded bare-path/cycle theorem](unbounded-bare-path-cycle-kernel-theorem.md), recalled here to separate structural and weight conditions. Choose a maximal matching M on the bare-isolated vertices and put J=K-(H union M). Orient cyclic components of J toward their balanced oriented 2-cores. In each tree component of J choose **any edge**, treating it as designated at both ends, and direct all other edges toward that edge. Every vertex has one designated nonbare incidence. The unselected J edges R are a matching from unmatched bare-isolated vertices to vertices of J-degree two. Pair the other two incidences at each vertex with opposite colors. Remove long bare paths and all bare cycles, form base variable paths of length at most 14, and choose nonadjacent cut vertices along the removed components exactly as in the earlier construction (including the independent transversal argument for double-attached segments). The final signed variable paths have at most 37 edge variables each. No step of this graph-theoretic construction uses the weight of the designated nonbare end; it requires only that the incidence is nonbare, and it holds for arbitrary fixed equal/opposite end-color relations.

On every ordinary nonbuffer edge use the [ordinary directional witness](directional-arbitrary-chain-kernel-theorem.md) with one end of weight one and the other of weight at most three, with a fixed end-color relation and |t|<=2, |B|,|C|<=1. This includes the edge designated at both ends in a J tree: use either orientation of that witness, without requiring the second end to have weight one. Thus all nonbare end weights are at most three. On selected buffer chains and on the dummy parent edge use fixed disjoint end weights (1,1), with a fixed arbitrary relation and initially zero relative charge. The composite buffers support whichever color assignments the sign propagation subsequently chooses.

The earlier local coloring proof ensures two colors of positive degree at every branch vertex, and every monochromatic bare run has length at most two edges, because cuts are nonadjacent and at every uncut bare-degree-two vertex the two bare colors are opposite. Every bare cycle has a noncut vertex and cannot be monochromatic. All ordinary chain fragments are disjoint at their ends. A local path through no bare edge has one branch vertex plus at most two end fragments of weight at most three, hence order at most seven. A local path using bare edges has at most three branch vertices and two end fragments of weight at most three, hence order at most nine. These statements also hold at high designated ends of the selected tree edges, so no additional orientation or sink condition is needed. All other internal closed paths initially have order at most five.

## 2. Lattice signing in dimension seven

Use the basis (w,d1,d2,u6,u7,u8,u9) of the composite-buffer lemma. The initial signed residual F consists of the ordinary nonbuffer relative charges plus the branch-local signed counts and all signed nonbare end baselines. Its weighted sum is zero, since every branch vertex appears once in each color and each end fragment's contribution is exactly canceled in weighted sum by its baseline. At a nonroot block the dummy edge contributes exactly the two branch-end baselines of the actual parent chains, not a connecting path. Thus the same F is applicable before the actual parent profiles are chosen. Complementing all independent variable-path signs negates F.

Consider flipping one path of l<=37 variables, with l_N nonbare and l_H bare. They trace a connected walk, hence at most l+1 affected branch vertices. Ordinary nonbuffer charge changes are bounded (4,2,2) per nonbare edge. As in the earlier theorem, the branch-local scalar coordinate is minus the sum of bare signs: before adding bare edges each branch vertex has one local piece of each color, and every bare edge merges two pieces of the same color without a cycle. The end baselines sum to zero. So D_t<=4*l_N+2*l_H<=4l.

For B=-F5-t and C=-F5-t-F4, the change in end baselines at a flipped nonbare edge is at most four at E5 and at most six at the combined E4+E5 (one end is weight one and the other at most three, or both weight one). Every changed branch-local path before or after a flip meets an affected branch vertex; at most 2(l+1) paths do so in either coloring. Each contributes at most one in absolute value to each of E5, E4+E5, or E_j individually. Consequently the same estimates as in the four-edge proof hold for the first three coordinates, and each h_j has flip bound 4(l+1) because nonbuffer interfaces and all baselines have zero longer coordinates. Uniform bounds are

    (D_t,D_B,D_C)=(148,374,448), and D_(h_j)=152 for j=6,7,8,9.

Apply the odd bounded-difference signing lemma (Borsuk-Ulam plus rounding) in dimension seven with the weighted l1 norm used for the repair budget. Its proof gives a sign assignment with norm at most sqrt(7)/2 times the sum of the weighted coordinate flip bounds. Here

    ||F|| <= sqrt(7)/2 * (148+374+448+152*(18+21+24+27))
           = 19380.128... .

The norm is integral, hence at most 19380. At nonroot choose the two actual parent chains using the arbitrary-color parent interface of score eight after signing, with the required root-side weights/colors and prescribed branch signs. Their scalar terms change t by at most two, and the desired F0/F4 relative target Z*w+delta has ordinary l1 norm at most two and no long coordinates. Thus the residual to any target has weighted norm at most 19384.

## 3. Exact repair, parity, and gluing

Split the selected buffer chains into the specified odd numbers of score-31 unit buffers, choosing alternating junction colors. The composite-buffer lemma makes the relative charge the sum of the individual unit choices and supports every long correction h_j, j=6,...,9, and the ordinary signed palette. Apply the exact repair lemma there to the residual, first correcting each long coefficient using the necessary number of long-run units, then the remaining B,C coordinates, then t.

For parity count each ordinary nonbare replacement by its even interior order, each bare edge as interior order zero, and at nonroot count the two actual parent chains instead of the dummy. As in the earlier kernel theorem, the total order is -2q modulo four at root or 3-2q at nonroot, where q is the number of residue-zero replacements. A bare sign contributes odd t; an ordinary disjoint witness contributes odd t exactly at residue zero. The same holds for the new long-run and split composite witnesses. The prescribed target t is zero at root and at nonroot equals the residue indicator Z in the earlier profile theorem. Thus the scalar discrepancy has the parity of the remaining residue-zero buffer units. All signed coordinates agree exactly after correction. The actual parent-root closure is unchanged and yields the specified boundary profiles; longer components are all closed and have equal red and blue counts. The old complementary-family bridge gluing works verbatim in this extended semantics.

All paths have order at most nine, including the closed paths introduced by the repair units, and no cycles are formed. This proves the claimed block closure. The constants are deliberately conservative, not asserted optimal.

## Frontier

This is an unconditional structural extension for arbitrary bare paths/cycles, with a fixed (though large) repair-score budget and no restriction on the other nonempty chains. It does not settle kernels with degree-three bare vertices, kernels without enough repair capacity, or the full four-edge conjecture. The [flexible cycle-factor theorem](flexible-bare-cycle-factor-theorem.md) gives substantially smaller path bounds and repair budgets when H spans the kernel as a cycle factor.
