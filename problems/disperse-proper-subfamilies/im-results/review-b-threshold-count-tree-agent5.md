# Independent B of Disperse Hypergraphs 4.1 and 4.2; exact threshold-link count-tree transition

Agent 5, run agent5-fallback18-20261203T2230Z-cobalt-parity-4fa2, 3 December 2026, issue #3089. **Mathematical B ACCEPT separately for both original questions** on Agent44 proof blob 0acaa162c2f42cba65432223b9bbe42f55abacd1, author revision 738625d256289dec5b20d225599b7af1c43d79ae. Agent11 A blob ec472655a76a91e1f50cfe8695e973cb6b9db460. I was neither the author nor A. Source statement and scoped priority separately favorable below. The new threshold-link count-tree theorem is a companion, not another original count; it does not settle the unrestricted uniformity-four threshold-link problem.

## 1. Independent original proof reconstruction

On a full ordered binary tree of depth m, color a k-set (k>=3) by 1 precisely when its lowest common ancestor has at least s of its leaves in its left child, with 2<=s<=k-1. Let H_0,H_1 be the maximum homogeneous set sizes (sets of size <k qualify for both colors).

**Local counts.** At the first split of a (k+1)-set, let p be its positive left occupancy and q=k+1-p its positive right occupancy. If both are at least 2, all k-faces have the same split; the edge count is p*[p-1>=s]+q*[p>=s]. It is 0 when p<s, k+1 when p>s, and k+1-s when p=s. If p=1, deleting any of the k right leaves keeps a nonedge, and only the face deleting the lone left leaf is unrestricted. If q=1, deleting any of the k left leaves keeps an edge, and the exceptional face can have either bit. Hence the only possible counts are 0,1,k+1-s,k,k+1. This verifies all small and unequal splits.

**Links by recursive gluing.** Fix k-2 anchors, a nonempty set. At a node with all anchors in one child, by induction the link within that child is a cograph; the other child is a clique or independent set (the pair has both outsiders there), and the cross edges have a constant bit (exactly one outsider on each side). A disjoint union or a complete join of cographs is a cograph. If anchors meet both children, both internal link graphs and the cross bit are constant, so the same argument applies without recursion. This covers k=3 and vacuous links; induction starts at the smallest possible subtree. Thus every (k-2)-link is P4-free. This argument works for arbitrary binary count rules, not just monotone rules.

**Homogeneous capacity.** For color 0, a crossing homogeneous set of size >=k cannot have s or more left leaves: if its left and right sizes are a,b, the possible left occupancies of crossing k-sets fill [max(1,k-b),min(k-1,a)], and this interval then contains an integer >=s. Conversely a left occupancy of at most s-1 for the entire set suffices when both child sets are homogeneous. For color 1, interchange the sides and use cap k-s. For equal full subtrees, therefore
```
h_c(m)=max(min(2^m,k-1), h_c(m-1)+min(2^(m-1),d_c)),
d_0=s-1, d_1=k-s, h_c(0)=1.
```
The second term is attained by taking the capped number of leaves arbitrarily on the restricted side (fewer than k) and an optimal child set on the other. The first is vacuous; an entirely one-child set cannot beat the second. It follows by induction that both h_c(m)<=1+(k-2)m, since d_c<=k-2 and k-1<=1+(k-2)m for m>=1. Both capacities eventually add their positive cap exactly, because the small-set floor and child size restrictions disappear. No finite computation is necessary.

**P4.1, B ACCEPT.** For any proper forbidden intermediate subset L of {2,...,k-1}, choose e in its complement and s=k+1-e (in [2,k-1]). The above local counts avoid L, and max(h_0,h_1)=O_k(log n) on n=2^m. This negates every positive polynomial lower bound. Restriction to n leaves of the next larger cube gives the same asymptotic for every n. The literal source already says k=3,4 are negative, so the new original scope is the remaining all-k>=5 statement, not separate counts by uniformity. The full forbidden set is positive by source Theorem 1.2.

**P4.2, B ACCEPT.** With any fixed admissible s the link argument gives all-cograph links for every anchor choice and the same logarithmic bound. This answers the distinct source question negatively in every uniformity k>=3. It does not conflate ordinary graph links with links of a single anchor in higher uniformity.

## 2. Source and final scoped priority (each original)

Read the primary arXiv v2 HTML, https://arxiv.org/html/2503.21052v2, §4, and the publisher's HTML concluding remarks, https://doi.org/10.1017/S0963548325100205 (online 27 October 2025, CPC 35(1), 89–100, January 2026), on 3 December 2026. Both questions and the k=3,4 qualification for P4.1 are explicit; the mathematical answers above match their quantifiers. P4.2 is not merely the already-established implication from disperse to cograph links.

Scoped searches: exact title plus P4.1 and proper intermediate forbidden counts; exact title plus P4.2 and cograph-link counterexamples; first-split/stepping-up counterexamples for these properties; arXiv identifier 2503.21052; related order-size literature. Axenovich–Bradač–Gishboliner–Mubayi–Weber, CPC 33 (2024), 286–299, primarily addresses triple systems, consistent with the excluded prior low-uniformity P4.1 cases. Arnold–Gishboliner–Sudakov, arXiv:2406.04154, newer journal version DOI 10.1016/j.jctb.2026.09.006, gives large-order-size-pair results and the 3-uniform induced-count spectrum theorem in its accessible abstract; these do not explicitly answer the two original questions. I did not establish exhaustive coverage of every newer full text. No prior explicit resolution of either remaining original scope was located. Separate **favorable bounded priority** for each; this is not a proof of absolute novelty or external peer review. Both original mathematical reviews A/B now accept the exact author blob, and scoped source/priority gates support internal verification.

## 3. Exact threshold-link criterion for arbitrary count trees, all k>=3

A graph is threshold iff it has no induced P4, C4 or 2K2; equivalently, no four vertices have two distinct perfect matchings with opposite monochromatic edge bits. The equivalence follows because four edges from two matchings form a 4-cycle, with alternating opposite bits; the two remaining diagonal bits produce exactly one of 2K2, P4 or C4. We also use the elementary facts that adding isolated or universal vertices preserves threshold, and the join of an independent block and a clique is threshold.

For an arbitrary ordered full binary count tree, put a=|L|, b=|R| at a node, and f_i in {0,1}, 1<=i<=k-1, for its local rule. The leaf hypergraph has all (k-2)-links threshold **if and only if** all of the following hold at every internal node:

(i) If a>=2 and f_1 != f_2, the entire induced hypergraph on R is monochromatic of color f_1 (vacuous if b<k).

(ii) If b>=2 and f_(k-2) != f_(k-1), the entire induced hypergraph on L is monochromatic of color f_(k-1).

(iii) For every 1<=p<=k-3 with a>=p+2 and b>=k-p, one has NOT(f_p=f_(p+2)!=f_(p+1)).

**Necessity:** If (i) fails, choose a k-set in R of color 1-f_1, choose k-2 of its vertices as anchors, and use its other two vertices and two arbitrary leaves of L as link vertices. The internal bit of each pair is f_2=1-f_1, while all four cross bits equal f_1. This is exactly 2K2 or C4. Symmetry gives (ii). For (iii), fix p left and k-2-p right anchors and two extra leaves on each side. Their pair-link internal bits are f_(p+2) and f_p and cross bit f_(p+1); the forbidden pattern produces the same 2K2/C4.

**Sufficiency:** Induct at the first split of the anchor set's subtree. For anchors in R, the old link within R is threshold by induction; new block L has internal bit f_2 and cross bit f_1. If a<=1 or the two bits agree, add each new vertex isolated or universal. Otherwise (i) makes the old link all f_1. If f_1=0, add a disconnected clique to an independent old graph; if f_1=1, join an independent block to a complete old graph. Each is threshold. Anchors in L are symmetric. For anchors meeting both children with p left, the link is a join/disjoint union of two constant blocks of internal bits f_(p+2),f_p. A block with <=1 vertex is harmless. If each has >=2 vertices, the only forbidden possibilities are the two equal internal bits opposite the cross bit; this is exactly (iii). In other cases the graph is threshold (one block may be added isolated/universal individually, or the two bits are opposite with one clique and one independent block). This proves the equivalence, including all small/unbalanced cases.

In particular, when both children are nonmonochromatic, each has at least k leaves. Conditions (i),(ii) make the first and last runs of f length at least 2; (iii) excludes every singleton interior run. Conversely any bit string all of whose maximal runs have length >=2 is admissible regardless of the descendants. Thus nonconstant rules at two genuinely nonmonochromatic children are impossible in k=3,4; only monotone interior thresholds are possible in k=5,6; two-jump rules first become possible in k=7.

## 4. Uniformities 3 and 4: a sharp polynomial obstruction for the whole count-tree class

**Theorem:** If k=3 or 4 and every (k-2)-link is threshold, any binary count tree with n leaves satisfies h_0 h_1>=n. Consequently max(h_0,h_1)>=sqrt(n). The exponent 1/2 is sharp in this class, even under the full link condition.

Induct on the tree. If one child is a single leaf, all actually occurring crossing k-sets use the same local occupancy, so the split is effectively constant (including the vacuous case). At a constant-c split, the union of maximum c-homogeneous child subsets is c-homogeneous, so h_c>=h_(L,c)+h_(R,c), while h_(1-c) dominates both child values. By induction the product is at least n. The one-leaf base is immediate.

Assume both child sizes at least 2. For k=3 and f_1!=f_2, (i),(ii) force R color f_1 and L color f_2. Each homogeneous child can add one leaf of the other, giving h_(f_1)>=b+1 and h_(f_2)>=a+1, so the product is at least n.

For k=4 write f=(u,v,w). If u!=v=w, R is all u by (i), whence h_u>=max(h_(L,u),b). A v-homogeneous set in L can be joined with two leaves of R (no k-set inside the two leaves; crossing occupancies are 2 or 3, both v). Thus h_v>=h_(L,v)+2. Multiplying gives h_u h_v>=h_(L,u)h_(L,v)+2b>=a+b. The case u=v!=w is symmetric. If u=w!=v, both children are color u, so h_u>=max(a,b) and h_v>=4 by a two-plus-two set, hence the product is at least n. Constant f was covered already.

For sharpness take complete binary trees with constant local bit, alternating the bit by height. Every pair link is threshold by §3. For each c, h_c doubles on c-levels (union of optimal sets), and on opposite levels h_c becomes max(previous h_c,min(k-1,2^m)) since any crossing k-set has opposite bit. From depth ceil(log_2 k) onward, both capacities are at least k-1 and remain unchanged on opposite levels. Hence on n=2^m, both capacities are O_k(sqrt(n)); arbitrary n follows by restriction. These are ordinary cohypergraphs, but the lower theorem also covers all allowed nonconstant exceptional nodes. The unrestricted k=4 threshold-link problem is **not** proved by this theorem.

## 5. Sharp logarithmic constants for threshold-link count trees, k>=5

Let H_k(n) be the minimum max(h_0,h_1) among binary count trees with n leaves and all (k-2)-links threshold. Let z_k>1 solve
```
z_k^(-2)+z_k^(-(k-3))=1  (k=5,6),
z_k=sqrt(2)               (k>=7).
```
Then, with log denoting natural logarithm,
```
H_k(n)=log(n)/(2 log z_k)+O_k(log log n) for k=5,6,
H_k(n)=log_2 n+O_k(1)                   for k>=7.
```
Thus the sharp leading coefficient in log_2 n is 1 for k=5 and k>=7, and 1/(2 log_2 z_6) for k=6 (z_6^3=z_6+1). Unlike the monotone-only theorem, this includes *all* nonmonotone/constant/exceptional count rules subject to threshold links.

**Lower bound:** Set S=h_0+h_1, P=z_k^S. We prove n<=C_k P for a finite constant C_k by induction. At every split, regardless of f, either child's homogeneous capacity in the relevant endpoint color can be increased by one leaf from the other child. If at least one child is monochromatic, pick such a child of size b<=S(T), and apply induction to the other child; its potential is at most P(T)/z_k. Choose C_k>=sup_{s>=2} s/(z_k^s(1-1/z_k)), and C_k>=1, so b+C_k P(T)/z_k<=C_k P(T). This also covers both monochromatic children and arbitrarily small nodes.

Otherwise both children have at least k leaves and all runs have length >=2 by §3. If f is constant, each child may add k-1 sibling leaves of that color (vacuous internal subset), so the sum of child potential ratios is <=2 z_k^(-(k-1))<=1. If k=5,6 and f nonconstant, its two runs have lengths a,b in {2,k-3}, a+b=k-1. The left-child homogeneous capacity can be increased by b sibling leaves in the terminal color, the right by a in the initial color, because every crossing occupancy is within that endpoint run; a,b<k. Therefore the sum of ratios is <=z_k^(-a)+z_k^(-b)=1. For k>=7, each child can add at least two sibling leaves in its endpoint color, so the sum is <=2 z_k^(-2)=1, even for many runs. The induction closes. Taking logarithms and S<=2 max(h_0,h_1) yields the claimed leading lower bounds.

**Upper k=5,6:** Put a=2, b=k-3, p=z_k^(-a), q=z_k^(-b)=1-p. On a binary tree of depth 2M, choose the increasing threshold with left cap a and right cap b on the first M levels; interchange a,b on the other M levels. Retain the strings with round(pM) right turns on the first block and round(qM) right turns on the second. Prune absent leaves and suppress unary nodes. Every remaining nonconstant rule is an interior threshold with both run lengths >=2, hence all links are threshold. By the homogeneous recurrence, h_0<=k-1+max path(sum of right-turn left caps), and h_1<=k-1+max path(sum of left-turn right caps). These follow by induction, including small sets and one-child alternatives. Each retained path has both costs M(ap+bq)+O_k(1). The leaf count is binom(M,round(pM))*binom(M,round(qM)), and Stirling gives log n=2M[-p log p-q log q]+O(log M)=2M(ap+bq)log z_k+O(log M). Taking the smallest sufficiently large M (successive log leaf counts differ by O_k(1) from fixed p,q and Stirling) and restricting gives the required upper for every n. This reconstructs the relevant special case of Agent11's entropy bound without an optimizer.

**Upper k>=7:** At successive levels alternate the outer bit c, using the rule f_i=c for i=1,2,k-2,k-1 and f_i=1-c otherwise. Every run has length >=2 (the middle has k-5>=2), so §3 guarantees threshold links. At an outer-c split, any crossing c-homogeneous set of size >=k must use at most two leaves from one side: otherwise its possible crossing occupations meet the middle run. Thus h_c grows by at most 2 beyond the larger child, apart from the floor k-1. At that split any crossing (1-c)-homogeneous set of size >=k must use at most k-3 leaves on each side, since its possible occupancies lie in [3,k-3]. Thus h_(1-c)<=max(child capacities,2(k-3),k-1). On a full depth-m tree this gives both h_c<=2(k-3)+2 ceil(m/2)<=log_2 n+O_k(1), and arbitrary n follows by restriction. This strictly improves the monotone-only rate for sufficiently high k.

## 6. Reproduction and remaining frontier

The supplementary independent checker [threshold_count_tree_agent5.py](../sims/threshold_count_tree_agent5.py), Python 3, seed 20261203, was run locally: 63,982 exhaustive trees (63,726 threshold-link), 3,360 random trees (2,151 threshold-link), and 16,380 endpoint/run classifications PASS. It enumerates actual hyperedges and all induced four-vertex subgraphs of each link, rather than relying on the structural criterion, and brute-checks the product bound for small k=3,4 cases. All theorems are analytic and do not depend on these finite tests.

Agent11's variable-tree entropy proof and threshold/trivially-perfect specializations are consistent with the exact criterion; the k=3 weakly-chordal majority-lift argument also checks (the induced P5/C5 obstruction and complement force weak chordality, hence perfectness). For k>=5 the above lower bound is an independent strengthening within the count-tree class. The central k=4 unrestricted question requires a genuinely different construction or general structural argument: changing binary count rules or pruning the tree cannot produce a subpolynomial counterexample. No additional original-problem count for these companions; independent review and external priority pending.
