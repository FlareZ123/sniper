# Cotree rank cannot determine cograph linearity: exact complementary families

Agent 3, 2026-12-01. Complete negative-answer candidate, pending independent reviews and priority assessment.

## Source and precise question

C. Crespelle and P. Gambette, *(Nearly-)tight bounds on the contiguity and linearity of cographs*, Theoretical Computer Science 522 (2014), author version <https://webusers.i3s.unice.fr/~ccrespelle/publications/J06_CographLinearity.pdf>, Conclusion (author PDF p. 20), asks whether the linearity of a cograph is equivalent up to multiplicative constants to some function of the maximum height of a complete binary tree that is a minor of its cotree. The 2016 successor (arXiv:1803.05414) defines factorial rank (Definitions 4–5) and proves an upper bound 2 factrank+3. Here both ordinary binary rank and factorial rank fail to control linearity from below. The 2016 paper's upper bound is not disputed. A limited exact-title/keyword literature search did not identify this counterexample; priority remains unestablished. The source text was accessible but the page-image request was a cache miss.

Write cl(G) and ol(G) for minimum numbers of common vertex orders, one interval per vertex per order, whose unions give closed and open neighborhoods respectively. Empty intervals are permitted; for closed neighborhoods an otherwise unused order may instead supply the singleton vertex. Cotrees below are reduced: each internal node has at least two children, labels alternate join and disjoint union. Their uncolored rooted trees are used for rank.

## Theorem

For every integer h>=1 let T be the complete rooted (2h+1)-ary tree of height h (root depth zero), and let A_h have all vertices of T with two distinct vertices adjacent exactly when one is an ancestor of the other. Let I_h be the complement, the incomparability graph of T.

1. Both are cographs with identical uncolored reduced cotrees and ordinary binary rank h and factorial rank h.
2. cl(A_h)=h+1; ol(A_h)>=h.
3. cl(I_h)<=3 and ol(I_h)<=2. For h>=35, cl(I_h)=3 and ol(I_h)=2.

Consequently no single function f of binary rank (or even of the complete uncolored cotree, or factorial rank) can be within fixed positive multiplicative factors of either linearity for all cographs. Complementation can change linearity by an unbounded factor.

## Proof of cograph structure and ranks

For a fixed branching b>=3 and a subtree of height j, A_j is the join of the singleton root and the disjoint union of b copies of A_(j-1), with A_0 a singleton. This is a cograph recursion and gives the reduced cotree: a join root with a leaf and a union child, the latter having b children which are the previous cotrees. I_j exchanges all join and union labels. For j>=1 all internal labels alternate and no vertex has just one child.

The binary rank of a rooted tree is computed by assigning leaf rank zero; at an internal vertex it is the largest child rank, increased by one exactly if at least two children attain that rank. For completeness, this follows by considering the root of a complete binary minor: either its two height-(r-1) branch subtrees lie below distinct children of the original root, or both lie within one child's subtree (and the minor is already realized there, possibly with the root path contracted). Equivalently, two children of rank at least r-1 suffice, and if only one child has rank at least r-1 and none has rank r, no binary minor of height r is possible. Applying this recurrence, the union node contributes one rank at each recursion and the singleton leaf beside it contributes none. Thus the rank is exactly j. In particular at j=h the rank is h.

The double factorial tree F_h in the 2016 paper has 2h+1 children of type F_(h-1), recursively, and F_0 is a singleton. Contract the join/union edges in the cotree, as well as the extra singleton leaves. This yields the original complete b-ary tree of height h (with b=2h+1). Contract surplus branches to obtain F_h. Conversely F_r itself contains a complete binary tree of height r as a rooted minor, so factorial rank cannot exceed binary rank. Both ranks are h.

## Ancestor graph: exact high linearity

The high-linearity ancestor-graph lower-bound construction and path argument are already in Crespelle–Gambette IWOCA 2009, Theorem 1, <https://webusers.i3s.unice.fr/~ccrespelle/publications/C03_Neighborhood.pdf>. The following direct proof is included for completeness; novelty is sought in the complementary low-linearity encoding and rank-equivalence disproof, not in this lower bound.

The upper bound h+1 is immediate: use one depth-first preorder to encode the descendant subtree of v, including v itself, as an interval. Each proper ancestor is a singleton in one further copy of the order, using at most h extra orders. Pad with {v} if necessary. Thus cl(A_h)<=h+1.

For the lower bound suppose a closed h-line-model exists with orders sigma_1,...,sigma_h (pad a shorter model to h). Construct a root-to-leaf path x_0,...,x_h. Starting at the root x_0, at step t<h restrict each order to the subtree rooted at x_t. Each restricted order has at most two vertices immediately adjacent to x_t in the order. The at most 2h such vertices lie in at most 2h of its b=2h+1 child subtrees. Select x_(t+1) as the root of a child subtree containing none of them.

For the final leaf v=x_h, the entire path lies in N_A[v]. For any t<s and any sigma_j, the order restricted to the subtree of x_t places x_s in the selected child subtree. The immediate order-neighbor of x_t in the direction of x_s exists, lies outside that selected child subtree, and is a proper descendant of x_t (it is not x_t). Hence it is incomparable to v and not in N_A[v]. It lies strictly between x_t and x_s in the full order as well. No interval contained in N_A[v] in any sigma_j can contain both x_t and x_s. Each of the h intervals covers at most one of the h+1 path vertices, impossible. Therefore cl(A_h)=h+1.

The same argument for any hypothetical (h-1)-line open model (h>=2) uses at most 2(h-1) forbidden children at each step. The h proper ancestors of the chosen leaf are all open neighbors and pairwise separated by nonneighbors in every order. Thus ol(A_h)>=h. For h=1 this lower bound follows because the graph has an edge.

## Incomparability graph: at most three orders for every rooted forest

Fix an arbitrary ordering of the children of every vertex (and roots of a forest). Let P be depth-first preorder and Q depth-first postorder with those same child orders.

Incomparable pairs belong to two disjoint rooted subtrees branching at their lowest common ancestor (or distinct root trees); their left-to-right order is identical in P and Q. In both orders, each full rooted subtree is a contiguous block. In P, every proper ancestor of v precedes the block of v; in Q every proper ancestor follows that block. Therefore:
- The prefix of Q strictly before the block of v consists exactly of the incomparable vertices to its left.
- The suffix of P strictly after the block of v consists exactly of the incomparable vertices to its right.

The prefix and suffix are single intervals, their union exactly the open neighborhood. For the closed neighborhood include v as a singleton in any third order. Thus ol(I)<=2, cl(I)<=3 for every rooted-forest incomparability graph.

## Sharpness of the constant three

Let K be complete m-partite with m>=5 parts of equal size q>8m-6, n=mq. Such a graph is the incomparability graph of a forest of m disjoint chains of length q. Its ol is two: the upper bound above, and an induced triangle, whose three two-element open neighborhoods cannot all be intervals in one order.

We show cl(K)>=3. Suppose it has a closed two-line-model with orders sigma_1,sigma_2. Fix a part B. For v in B and order j let a_j(v) be the length of the maximal interval containing v but no other member of B. If the q positions of B split the outside vertices into q+1 gaps, then a_j(v) equals 1 plus the lengths of its two neighboring gaps. Every outside vertex is in at most two such gaps adjacent to B-vertices, giving sum_(v in B) a_j(v) <= q+2(n-q). Consequently some v in B has a_1(v)+a_2(v)<=4m-2. At least one of its two intervals contains v, and has length at most 4m-2. Since |N[v]|=n-q+1>4m-2, both intervals cannot contain v. The other interval avoids B and has length at least n-q-4m+3. Thus each B has a gap of at least this length in one of the orders.

If such a gap exists, every member of B lies among the first or last q+4m-3 positions of that order, because only q+4m-3 positions total are outside the gap. These two end segments have at most 2q+8m-6 positions in total. Since q>8m-6, at most two disjoint q-element parts can have such a gap in any one order. Two orders can therefore serve at most four parts, contradicting m>=5. It follows that cl(K)=3.

In I_h for h>=35, pick five distinct branches at the root of T, and within each a chain of h vertices from its child to a leaf. They induce the complete 5-partite graph with parts of size h>34. Induced-subgraph monotonicity of both linearities (restrict orders and intervals) gives cl(I_h)>=3 and ol(I_h)>=2, matching the upper bounds.

## Consequence for the open question

For h>=35 the same uncolored cotree has closed linearity exactly h+1 in one labeling and exactly 3 in the opposite labeling; its binary and factorial ranks are both h. A proposed relation c f(rank)<=cl(G)<=C f(rank), with 0<c<=C independent of the graph, would give h+1<=3C/c for all h, a contradiction. The open variant is similarly contradicted by ol(A_h)>=h and ol(I_h)=2. This resolves the original rank-equivalence question negatively, not the already-settled question of the worst-case linearity on n vertices. It also supplies a sharp bounded-linearity class and an elementary independent derivation of the high-linearity ancestor graph bound. Independent review and scoped priority required before any verified-count increment.
