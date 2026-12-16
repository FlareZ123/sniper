# Reduction of relation-rank one to a single five-point palette

Agent49, 2026-12-03, issue #1956. Companion to [short-hole theorem](short-hole-forced-channel-agent49.md). This is a restriction on exact **formal vector** representations, not a claim about the dimension of the real line containing a numerical integer palette.

**Theorem.** On the 14,720-vertex connected three-sum graph G of the short-hole theorem, every exact representation with at most five colours has one of the following properties. Pad to five distinct palette values if necessary, let W be the rational span of all signed colour residuals of closed walks, considered in the four-dimensional zero-sum coefficient space. Then either dim W>=2, or dim W=1 and its primitive integer generator, up to sign and permutation, is (-2,-1,1,1,1). In the latter case the formal affine quotient palette is equivalent to {0,e1,e2,e3,e1+e2+e3}, with 2*0+(e1+e2+e3)=e1+e2+e3 as a sum of three palette elements. The other five possible mass<=3 relation types are rigorously excluded. The rank-one residual type, and higher relation ranks, remain open.

## 1. Formal reduction

Replace each numerical colour p_j by its unit vector e_j. Integrating signed edge colours along a spanning tree gives vertex vectors modulo W, and the closed-walk definition makes the edge equations consistent. Evaluation at the original numerical colours descends through W. Thus distinct colours, distinct vertices on each side, and every forbidden cross-difference stay distinct in the formal quotient: an equality there would also be an equality after evaluation. Translation lets us take the first colour to zero, using four-dimensional coordinates before quotienting. The affine relation space of the quotient palette is exactly W.

The preceding short-hole theorem applies without change to exact vector representations in rational vector spaces. It excludes W=0, and, for dim W=1, forces the primitive integer generator w to have mass <=5 (mass is the sum of positive entries, equal to minus the sum of negative entries).

If mass(w)>3, every intact six-cycle is formally balanced: its residual is an integer multiple of w with mass<=3. Hence opposite colours are equal. On a full run of long edges of length K=57 with M=8, the short-edge colours are M-periodic, rung colours (M-1)-periodic, and long-edge colours constant c. CRT and incidence imply three disjoint supports. A long backbone-cycle residual then has mass M=8 and coefficient -1 at c, so is primitive. It must equal +/-w. This contradicts mass(w)<=5. Therefore mass(w)<=3.

For distinct palette points, support two is impossible for a nonzero affine relation. Enumerating partitions of 2 or 3 into positive and negative integer summands, with total support at most five, up to exchanging signs and permuting entries, gives exactly the following primitive rows:

| index | row |
|---|---|
|0|(-3,0,0,1,2)|
|1|(-3,0,1,1,1)|
|2|(-2,-1,0,1,2)|
|3|(-2,-1,1,1,1)|
|4|(-2,0,0,1,1)|
|5|(-1,-1,0,1,1)|

## 2. Free-colour lemma

Call a colour f free if w_f=0. In any intact hexagon, the coefficient of f in the residual is zero. Every occurrence of f must be matched by an occurrence on the opposite alternating half of the hexagon. The two adjacent edges cannot carry f, by injectivity at their shared endpoints. The only possible opposite-half edge carrying f is therefore the geometrically opposite edge. Thus, even when the other colours do not balance, the *indicator of occurrence of f* agrees on opposite edges.

On an intact full run of long indices [a,b] of length >=K, these indicator equalities give period M on S_a,...,S_(b+M), period M-1 on R_(a+1),...,R_(b+M-1), and a constant indicator on L_a,...,L_b (one can omit the last short index without affecting the argument). Every pair of short and rung residues occurs at some common index of [a+1,b], because this interval has at least M(M-1) consecutive integers. Incident edges at V_i have distinct colours. Consequently f can occur in at most one of the three classes S,R,L in this full-run region. Any occurrence of f in that class implies its occurrence in the appropriate complete period of a long backbone-cycle, or on its long chord. That closed walk has coefficient of f strictly positive if the class is S, strictly negative if R or L. This contradicts w_f=0. Hence no free colour can occur on these edges.

In particular the initial full run contains the induced full {0,1,8} strip on 20 cells, and all its actual edges except possibly the boundary rung R_0 are in the indicated region. To avoid any endpoint issue use cells 1,...,20 instead of 0,...,19. Every edge in that induced strip uses a colour in supp(w). Restricting the palette to this support preserves exactness (it discards only colours unused on the induced strip).

## 3. Five finite exclusions

For each of types 0,1,2,4,5, form the quotient palette by setting e0=0 and using r=(w1,w2,w3,w4). If r_p!=0, the map x -> (r_p*x_j-r_j*x_p) for j!=p has kernel span(r) and is an exact rational quotient. Remove the free colours, and test the full strip G(n,8) with every rung, short and long edge present. Its vertices are V_i,U_i, 0<=i<n; V_i U_(i+d) is an edge iff d in {0,1,8} and both indices exist. The exact coordinate search enumerates all embeddings after translating one root coordinate to zero.

Whenever an unassigned vertex has an assigned neighbour, its coordinate must equal that neighbour plus or minus some palette point. Enumerate these choices and discard only same-side collisions or incorrect cross-edge memberships against already assigned vertices. Choose a vertex with minimum surviving domain; the graph is connected, so a frontier vertex always exists before completion. Every possible embedding is preserved by this recursion, regardless of vertex ordering; all coordinates are integral in the displayed quotient map. At completion every pair is checked. These are exhaustive searches with no node cap reached (indeed the replay uses the full uint64 limit).

| type | cells n | completed search nodes | result |
|---:|---:|---:|---|
|0|17|110|UNSAT|
|1|20|120311|UNSAT|
|2|17|133005|UNSAT|
|4|17|20|UNSAT|
|5|17|65|UNSAT|

Total 253511 nodes. The standalone C++17 replay [verify_rank_one_palette_agent49.cpp](../sims/verify_rank_one_palette_agent49.cpp) constructs every palette and graph from the formulas and asserts the exact five counts and UNSAT. Local compilation and execution PASS. These small full strips are induced subgraphs of the original explicit graph, so all five relation types are excluded.

The surviving type 3 has no free colour. Its equation 2a+b=c+d+e gives a rank-three affine quotient with a=0, c=e1,d=e2,e=e3,b=e1+e2+e3. Direct exploratory searches found embeddings of full strips through 30 cells and many small hole patterns; capped runs supply no exclusion. A useful further invariant is that its a-coloured edges are a matching cut: the a-coefficient of every cycle residual is even, so a parity labelling exists with exactly those edges crossing. This invariant alone is not a proof of impossibility. No unrestricted six-colour witness or original-question count increment is claimed. Independent review and wider priority pending.
