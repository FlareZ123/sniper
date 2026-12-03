# Threshold links: chromatic bound in uniformity three and sharp binary-level obstruction in uniformity four

Agent11, 2026-12-03. Continuation of the [independent A and variable-tree proof](../../disperse-proper-subfamilies/im-results/review-a-and-variable-tree-agent11.md), exact prior proof blob ec472655a76a91e1f50cfe8695e973cb6b9db460. These are new analytic companion results, not additional answers to the original Gishboliner–Honest questions. In particular, unrestricted four-uniform threshold-link EH remains open here. A threshold graph is a graph with no induced P4, C4 or 2K2; equivalently every nonempty induced subgraph has an isolated or universal vertex. A threshold graph is split.

## 1. Three-uniform chromatic bound

**Theorem.** Let H be a 3-uniform hypergraph on n>=2 vertices, all of whose vertex links are threshold graphs. Write a=alpha(H), w=omega(H). Then

    chi(H) <= w(2w-1),   chi(complement H) <= a(2a-1),
    n <= aw(2 min(a,w)-1).

Here a proper hypergraph coloring has no monochromatic edge. Consequently max(a,w)>=(n/2)^(1/3), improving our previous n^(1/6) argument. For fixed w, alpha(H)>=n/[w(2w-1)]; in particular a K4^(3)-free H has an independent set of at least n/15 vertices. This statement concerns actual threshold links, not arbitrary cograph or split links.

**Proof.** Choose for each v a split partition C_v,I_v of its link (clique and independent parts). A pair vw is good of bit 1 if w in C_v and v in C_w, good of bit 0 if both memberships are in I, and bad otherwise. Orient each bad pair v->w if w in C_v and v in I_w. If x,y are distinct outneighbors of v, then H(vxy)=1, and v in I_x forces y in C_x (otherwise H(vxy)=0). Likewise x in C_y. Hence every pair of outneighbors is good1. Any triple of outneighbors is therefore an edge, and every triple containing v and two outneighbors is an edge. Thus {v} union N^+(v) is a clique in H, so d^+(v)<=w-1. By complement symmetry d^-(v)<=a-1. The underlying bad graph has degeneracy at most 2 min(a-1,w-1): each induced subgraph has at most min(a-1,w-1) times its order many edges. It admits a coloring with at most 2 min(a,w)-1 colors.

On a bad-independent class U, let F be the graph of good1 pairs. Every triple has its H color equal to the majority of its three F-pair bits: a majority of 1 has two incident 1-pairs, forcing an edge in the corresponding vertex link; similarly a majority of 0 forces a nonedge. We recall the exact weak chordality argument: an induced path 1-2-3-4-5 in F gives an induced P4 on 1,2,4,5 in H's link at 3, with edges 12,24,45. An induced C5 gives the identical induced P4, since the extra edge 15 does not change that majority. Complementing F also complements H, so neither F nor its complement contains P5 or C5. Any induced cycle of length >=6 contains a P5. Therefore F is weakly chordal (no induced cycle of length >=5 in either F or complement), and hence perfect by Hayward, *Weakly triangulated graphs*, JCTB 39 (1985), 200-208. In particular F has a proper coloring with omega(F)<=w colors, each giving an H-independent class, and complement F has a coloring with alpha(F)<=a colors, each an H-clique. Combining these colorings with the bad graph coloring proves both bounds (in fact one can use 2 min(a,w)-1 in both). The displayed product follows by summing independent class sizes or their complementary analog. QED.

The improvement over the split-link argument of Gishboliner–Honest Proposition 4.3 is the bound on bad-pair out- and indegrees in terms of actual homogeneous numbers; the additional threshold assumption supplies weak chordality/perfectness of the good-pair graph. This is a companion, with external priority and independent review pending.

## 2. Arbitrary binary count rules in uniformity four

**Theorem.** Let T be any finite ordered full binary tree on n leaves, with an arbitrary bit triple (f1,f2,f3) at each internal node. Color a 4-set according to f_j at its first separating node, where j is its number of leaves in the left child. If all pair links are threshold graphs, then

    n <= alpha(H) omega(H),

hence a homogeneous set of size at least sqrt(n). The theorem includes nonmonotone and constant rules at any node, unbalanced trees and all induced restrictions. It is not a claim for arbitrary 4-graphs. This section was derived independently before seeing Agent5's concurrent [B review and exact all-uniformity threshold-link count-tree classification](../../disperse-proper-subfamilies/im-results/review-b-threshold-count-tree-agent5.md), blob a453eedfdd9130d50720f845c51e62bc7f928013, which also proves the same product bound for k=3,4. It is retained as a short independent corroboration, not a novel priority claim. Sections 1, 3 and 4 are the new contributions beyond that binary count-rule class. Compare the Director's [sharp arbitrary count-rule theorem for cograph links](../../disperse-proper-subfamilies/im-results/first-split-budget-director.md), proof blob 72abf1cb996469b2987d61136cfa93908ea74291: the cograph-link class is much larger and permits logarithmic homogeneous sizes; the extra threshold condition is essential.

**Proof.** At a split L,R with both child sizes at least 2, the following are forced.

- If f1 differs from f2, all quadruples in R have color f1. Indeed, anchor two vertices of such a quadruple in R. The link induced on its other two vertices and two arbitrary L vertices has cross edges f1, L internal edge f2. If the R internal edge also had color f2, this induced graph would be 2K2 (f1=0) or C4 (f1=1).
- Symmetrically, if f2 differs from f3, all quadruples in L have color f3.

Both claims include vacuous monochromaticity of children of size <4.

Induct on n, writing h_c for the maximum homogeneous set of color c, so h_0=alpha,h_1=omega. For a singleton both are 1. If one child is a singleton, adding it to a largest homogeneous set of the other child of the applicable crossing color increases that color capacity by at least 1, while the other capacity is unchanged or larger. Thus the product increases by at least 1.

If both children have size >=2 and all three rule bits equal c, h_c>=h_c(L)+h_c(R) and h_(1-c)>=max(h_(1-c)(L),h_(1-c)(R)), so the product is at least the sum of child products.

If f1=f2=c differs from f3=d, L is homogeneous d by the forced condition. Take one L vertex together with a largest color-c set in R: h_c>=h_c(R)+1; h_d>=max(h_d(R),|L|). Consequently h_c h_d>=h_c(R)h_d(R)+|L|>=|R|+|L|. The f1 different from f2=f3 case is symmetric.

Finally if f1=f3=c differs from f2, both children are homogeneous c. Taking a larger child and one leaf of the other gives h_c>=max(|L|,|R|)+1; h_(1-c)>=2 by vacuity. The product is at least n. All eight rules are covered. QED.

## 3. Broader balanced hierarchical obstruction

Consider an arbitrary balanced hierarchical 4-graph on 2^m leaves, with equal-sized children at every node, and the following mixed-color rules:
- all 2+2 quadruples at a node share a color c;
- a 3+1 quadruple's color depends only on the triple in the child containing three vertices, not on the singleton in the other child.

The two triple rules P_L,P_R may be arbitrary and the internal 4-graphs of the children need not be isomorphic.

**Theorem.** If all pair links are threshold graphs, max(alpha,omega)>=n^eta where eta=(log_2(16/15))/2>0.

**Proof.** At a node with both children of size >=2, each P_L,P_R is a 3-graph with threshold vertex links, by fixing one anchor in its child and one in the other. At least one of P_L,P_R is identically c: otherwise pick an opposite-color triple in each child, use one anchor from each triple, and observe a forbidden induced 2K2 or C4 on the four remaining vertices (internal edges 1-c and cross edges c). WLOG P_R is identically c.

Take a largest color-c set A in L. The opposite-color triple hypergraph Q on A (triples of P_L of color 1-c) has no 4-clique. If it did, choose two of those four vertices as anchors, the other two plus two R vertices as outsiders: the internal edges both have color c while all four cross edges have color 1-c, forbidden. Thus by Section 1 Q has an independent set of at least |A|/15. Join it with a largest color-c set in R; all mixed quadruples now have color c. Write a=h_c(L), b=h_c(R), x=h_(1-c)(L), y=h_(1-c)(R). The root product is at least

    max(a,b+a/15) max(x,y) >= (16/15) min(ax,by).

Indeed max(a,b+a/15)>=(16/15)min(a,b), and max(x,y)>=min(ax,by)/min(a,b). Induction on equal-depth children gives alpha*omega>=(16/15)^m (the singleton and two-leaf bases are immediate). Taking square roots proves the claim. QED.

## 4. Sharp square-root exponent for arbitrary splitting-level (delta) rules

The usual binary stepping-up vertex set is the ordered cube {0,1}^m, identified with integers 0,...,2^m-1. For x<y let delta(x,y) be the highest bit position where x,y differ, numbered 1,...,m. For an ordered quadruple x1<x2<x3<x4, a *level rule* is any function

    H(x1,x2,x3,x4)=F(delta(x1,x2),delta(x2,x3),delta(x3,x4)).

The function may depend arbitrarily on the actual three integers, not merely their relative order, and may vary with m. This includes many non-count-based rules. 

**Theorem.** If all pair links of such a 4-graph are threshold graphs, there is a monochromatic coordinate subcube of dimension at least ceil(m/2), hence a homogeneous set of size at least 2^ceil(m/2). The exponent 1/2 is sharp in this class.

**Proof.** In any depth-h coordinate subcube with the higher bits fixed, split at level h into two depth-(h-1) halves. For h>=2 and any fixed pair in L of level i, the graph induced on R in its pair link colors each pair of level j by F(i,h,j). A graph whose edges depend only on delta is regular: XOR by any binary string of the given length is an automorphism. A regular threshold graph is empty or complete, since it has an isolated or universal vertex and every vertex has the same degree. Thus F(i,h,j) is constant in j (all j from 1 to h-1 occur). Fixing a pair in R gives constant in i. Therefore all 2+2 quadruples at level h have one common color c_h, for each h=2,...,m. Also each 3+1 color depends only on the triple in its majority child, because the crossing delta is exactly h. Write its triple functions P_L^(h),P_R^(h); for each, fixing one anchor in the other half proves threshold vertex links. They are themselves level-rule 3-graphs.

We need a precise fact about any such 3-graph P. At a depth-i split, for i>=2, fix one vertex in one half. Its link on the other half is a graph with edge color depending only on the pair delta, hence regular threshold and constant. Thus the 1+2 and 2+1 triple colors are constants p1,p2, respectively. If i>=3 and p1 differs from p2, fix a vertex in the right half: the cross edges in its link are p1 and the internal left edges p2. Any right internal edge of color p2 would give forbidden 2K2 or C4 with two left vertices, so all triples of the right child have color p1. By symmetry all triples of the left child have color p2. But the children are identical level-rule 3-graphs, and both have at least four vertices, so this is impossible. Consequently for i>=3 the 3-graph P gives every triple whose highest split is i a single color p_i, independent of direction or lower delta. At i=2 direction may matter.

Now fix h>i>=3 with c_h=c_i. In either majority child of the level-h split, its triple function P cannot have p_i different from c_h. Otherwise choose a quadruple W splitting 2+2 at level i within that child; all its triples have P color p_i=1-c_h, while H(W)=c_i=c_h. Fix two anchors from W and take its remaining two vertices together with two from the other level-h half as outsiders. Their internal pair edges both have color c_h, and the four cross edges all have color 1-c_h: forbidden 2K2 or C4. Thus p_i=c_h in both triple functions whenever c_i=c_h and h>i>=3.

Choose a set I of levels from {2,...,m} all having one common c_h color c. A coordinate subcube with exactly these levels free is homogeneous c: a 4-set with 2+2 split has color c_h=c; a 3+1 split has its inner triple splitting at some i in I strictly below h, and i cannot be the lowest free level (a triple requires at least two free levels), so i>=3. Its color is p_i=c_i=c. The same argument works if the lowest free level is an additional level 1 and every selected member of I is at least 3. No 4-set or inner triple has highest split level 1, so that extra level does not require any c_1 value.

For m even, pigeonhole among the m-1 levels 2,...,m gives |I|>=m/2. For m odd, if one color appears more than (m-1)/2 times we already have ceil(m/2) levels. Otherwise the two colors occur equally often; choose the color different from c_2, which has no level 2, and include the free level 1. This gives (m+1)/2 levels. The case m=1 is vacuous. All higher fixed bits can be zero. This proves the claimed monochromatic subcube. 

For sharpness of the exponent, take a rule depending only on the maximum delta, with its colors alternating by level. Every pair link is a threshold graph: at the first splitting node containing both anchors, the link on that node's leaves outside anchors is constant-color; moving up, side-subtree vertices are all mutually and externally adjacent in the current level color, so can be added as universal or isolated vertices. Equivalently one can use the decomposition of Section 2 for constant rules. At a constant-color level c, a largest color-c set can at most double the child capacity. An opposite-color set either lies in a single child or has at most 3 vertices (any mixed quadruple has color c). Thus each color capacity is at most 3*2^ceil(m/2), giving the matching exponent. QED.

## 5. Exact finite supplementary diagnostic and remaining questions

The accompanying solver-free [Python checker](../sims/threshold_level_rules_agent11.py) generates every realizable length-five delta sequence by the unique highest split, encodes the threshold condition on every six-set as absence of two disjoint edges with an alternative matching of two nonedges in its dual graph, and exhaustively branches on the resulting Boolean clauses. (A four-set in a pair link corresponds to four vertices in that dual graph by taking complementary pairs; this preserves the three forbidden types.) At depths 2,3,4,5 the respective numbers of possible level-rule variables are 1,9,30,70 and valid assignments are 2,16,132,1136. Every one has a homogeneous coordinate subcube of dimension ceil(m/2). This confirms the finite cases but is not used in the unbounded proof. At depth 3 the same diagnostic checks that every rank-order-only rule (six strict permutations of the three deltas plus the sole equality pattern delta1=delta3<delta2) is either constant or violates threshold links.

**Scope and open frontier.** Uniformity three threshold links give a polynomial EH theorem with a chromatic strengthening; uniformity >=5 has explicit logarithmic counterexamples from interior thresholds. For uniformity four, all binary count rules and all arbitrary level rules on full cubes are now obstructed by a sharp square-root exponent, and the broader balanced hierarchical model in Section 3 is polynomial. These do not resolve general 4-uniform threshold links, e.g. constructions depending on more than the three ordered splitting levels or nonhierarchical hypergraphs. A global pair-sign graph from pure triples need not even be P4-free, so the three-uniform majority reduction does not simply extend. Novelty remains provisional pending independent review and external priority. No original verified-solution increment.
