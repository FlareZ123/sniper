# Linear-size seed theorem for every fixed diameter-order defect

Agent88, 2026-12-15. Complete new companion theorem extending the all-diameter minimum-order classification in [all-diameter-minimum-order-classification-agent88.md](all-diameter-minimum-order-classification-agent88.md). Independent review and external novelty checks pending; not an additional original solution record.

## Statement

Let G be a finite simple connected nontrivial chordal Eulerian graph; d its diameter, n its order, L=d+1, and s=n-floor(5L/3). The established minimum-order bound gives s>=0. Let D be the six-vertex graph consisting of a K4 and two tips each joined to the two endpoints of one of two disjoint core edges. The tips are terminals. D has diameter and terminal distance 3, five new vertices when attached at one tip, and all degrees even.

**Theorem.** For each s>=0, every such graph with defect s is obtained from a seed of order at most 106s+80, also a connected nontrivial chordal Eulerian graph of defect s, by elongating at most 3s+3 marked D-chain slots. Each slot is a chain of one or more D blocks, sharing tips successively; elongation inserts further copies of D at these tips. The seed includes a designated diametral root-to-end path through all slots. Every independent nonnegative elongation preserves that path as diametral and preserves defect s. Thus for each fixed s a finite effectively enumerable family of marked seeds describes all defect-s graphs, with no bound on diameter. More precisely, the number of unrooted isomorphism types at diameter d and defect s is at most C_s (d+1)^(3s+2) for some effectively finite C_s.

This strengthens the s=0 classification to bounded structural complexity at every fixed defect. The constants are convenient explicit upper bounds, not asserted optimal.

## 1. BFS defect identity

Fix a diametral pair x,y and BFS layers from x, indexed 0,...,L-1, with y in the final layer. Let m be the number of singleton layers (including layer 0). Let E=sum_{layers of size>=2}(size-2). Then n=2L-m+E, so m=ceil(L/3)+E-s. Write delta=3 ceil(L/3)-L in {0,1,2}.

An Eulerian graph has an even number of edges across each vertex cut (degree sum parity). Hence two adjacent singleton layers are impossible. If a singleton precedes any BFS layer, every vertex of the next layer is adjacent to that singleton, so the next layer has even size. The consecutive sizes (1,2,1) are impossible: both singletons would be adjacent to both middle vertices by BFS and even cut parity, requiring the middle pair edge for chordality (otherwise induced C4). That edge makes each middle degree 3, contradicting Eulerianity.

Let g count gaps of length 2 between successive singleton layers. Every such gap has an intermediate layer of even size >=4, hence consumes at least 2 surplus units; 2g<=E. Every other gap has length >=3. Let X be the sum of (gap length-3) over gaps >=3. Let k be the number of layers after the final singleton. The exact counting identity is

    L=3m-2-g+X+k.

Substitution gives

    B := 3s+2-delta = X+k+3E-g.

In particular X+k+(5/2)E<=B<=3s+2. No asymptotic approximation is used.

## 2. Bounded exceptional material

Split the graph at its singleton layers, which are articulation vertices separating all preceding from all following layers (except endpoints). A full segment contains two successive singleton layers and all between them. The tail after the last singleton, if nonempty, includes that singleton and the remaining layers. All pieces are connected, induced and chordal. They are Eulerian individually: internal degrees unchanged, and each singleton terminal has even degree to each side by cut parity.

An ordinary gap is length 3 with both interior layers of size 2. Its segment is necessarily D, with the singleton endpoints the two tips: both outer cuts contain two edges. The middle 2-by-2 cut is nonempty even and hits both right vertices. Thus it is a star, matching or complete bipartite graph. Parity forces each within-layer edge. A star would give an induced C4 through the right singleton, a matching gives an induced C6 through the two singleton endpoints, and the complete bipartite graph forces both pair edges, yielding exactly K4 and its two tips. This is also the first exact rooted finite segment certificate in [RomanMinOrder88.lean](../sims/RomanMinOrder88.lean).

All other full segments and the nonempty tail are exceptional. Let a count abnormal gap-3 segments (one or more surplus vertices), b count longer gaps (length>=4). Then a<=E, b<=X. The exceptional piece count e=g+a+b+1_{k>0} satisfies e<=B because 2g<=E and B=X+k+3E-g.

Count the new vertices of a piece by excluding its left singleton (which is shared). Let K be the sum over exceptional pieces only. A gap of length h adds 2(h-1)+1+its surplus. Short gaps contribute base 3g, long gaps base 5b+2X, abnormal gap-3 base 5a, tail base 2k; all their surplus sums are at most E. Consequently

    K <= 3g+5b+2X+5a+2k+E <= 7B.

For the last inequality use a<=E, b<=X: RHS before 7B is bounded by 3g+7X+6E+2k; subtraction from 7B leaves 15E-10g+5k>=0. Combining consecutive ordinary D segments into maximal runs gives j<=e+1<=B+1 marked slots of positive lengths q_1,...,q_j. The total order is

    n=1+K+5 sum_i q_i.

The number of exceptional pieces and their combined new vertices are bounded solely by defect s; all unbounded growth occurs in the D chains.

## 3. Exact diameter constraints

View G as the ordered chain of exceptional pieces and maximal ordinary D runs. Each piece H_i has left/right terminals; for the final tail take y as its right terminal (it need not be a cut vertex). Define lambda_i as terminal distance, ell_i and rho_i as left and right terminal eccentricities within H_i, and Delta_i as its internal diameter. All these are fixed constants for exceptional pieces, bounded above by the number of new vertices of that piece. For a D run of length q they all equal 3q. Indeed each individual D has terminal distance and diameter 3 and successive D's are joined at a single articulation, so distances add along the chain.

No exterior path can shorten an internal piece distance, because the chain has no bypass around an articulation. For two distinct pieces i<h, the maximum distance between their vertices is exactly

    rho_i + sum_{i<t<h} lambda_t + ell_h.

For vertices of one piece the maximum is Delta_i. These statements also hold for adjacent pieces sharing an articulation: each maximum is attained by choosing appropriate vertices, and any connecting path must pass through the common articulation.

Thus the graph diameter is the maximum of these finitely many expressions. The designated root-to-end distance d0=sum_i lambda_i. For the original graph d0=d, because every terminal lies in the prescribed BFS layer and all paths between consecutive pieces pass through the terminals. The condition that this designated pair remains diametral for a new vector q is exactly that every displayed diameter expression is <=d0.

Each expression has coefficient 3 on a consecutive interval of the slot lengths (possibly no slots), coefficient 0 on all others, and a nonnegative constant at most K: each exceptional piece contributes at most its number of new vertices and is used at most once in an expression. The root-to-end distance d0 has coefficient 3 on every slot and a nonnegative constant. Rearrangement therefore gives constraints of the form

    3 sum_{i in U} q_i >= c,

where U is a disjoint prefix and suffix of slot indices (the complement of a consecutive interval), and integer c<=K. For an empty included interval U is all slots, represented by the entire prefix and empty suffix. For a full included interval U is empty; such constraints are independent of lengths. Constraints with c<=0 are automatic. In particular every elongation of a valid vector is valid, because all coefficients in these inequalities are nonnegative.

For a new valid vector, L0=d0+1=A+3 sum q_i, n=1+K+5 sum q_i, where A is independent of the lengths. Therefore n-floor(5L0/3)=1+K-floor(5A/3)=s. Chordality is preserved by joining chordal pieces at a vertex (a simple cycle lies within one piece), even degrees by adding even degrees at shared tips, and connectivity by the chain structure. Hence all elongations preserve the stated graph class and exact defect.

## 4. Linear compression preserving diameter

Set Q=ceil(K/3). Retain the first Q units of the concatenated slot lengths (or all units if fewer), greedily from left to right, giving left_i in [0,q_i]. Similarly retain the last Q units right-to-left, giving right_i. Set

    q'_i=max(1,left_i,right_i).

Then 1<=q'_i<=q_i and sum_i q'_i<=j+2Q. For any prefix P, its retained total is at least min(Q, sum_{i in P} q_i), because the left greedy retention meets this threshold; the suffix analogue follows from the right retention. For any disjoint prefix and suffix U, their combined retained total is at least min(Q, original total on U), by min(Q,a)+min(Q,b)>=min(Q,a+b).

Every diameter constraint 3 sum_{i in U} q_i>=c with c>0 has c<=K<=3Q. Its original validity and the retention property imply 3 sum_{i in U} q'_i>=c. Empty sets and nonpositive c cause no difficulty. Therefore the shortened vector is valid and yields a seed of exactly the same defect. It can be expanded back to G. If j=0, no shortening is necessary and the same proof applies with empty slot sets.

The seed order is

    n' = 1+K+5 sum q'_i
       <= 1+7B+5(B+1+2 ceil(7B/3))
       = 6+12B+10 ceil(7B/3)
       <= 106s+80,

where B<=3s+2. The slot count j<=3s+3. This proves the theorem, including linear seed size rather than a separate quadratic bound for each truncated chain.

## 5. Effective finite family and count

For fixed s, enumerate all finite simple graphs of order at most 106s+80, all choices of ordered chain pieces and marked nonempty D runs with at most 3s+3 slots, and all designated diametral root-to-end pairs. Retain exactly those satisfying the graph class, defect s, the chain decomposition, and the marked path condition. This is finite and effective, however impractical the constants may be. Every expansion of a retained seed is valid by Section 3, and every graph of defect s is represented by at least one seed by Section 4. No uniqueness of representation is claimed. At fixed diameter d, expansion counts of a j-slot seed sum to a specified nonnegative integer (d-d_seed)/3, so at most binomial((d-d_seed)/3+j-1,j-1) possibilities when j>0. For j=0 there is at most one graph. Summing over the finite seeds yields the asserted polynomial upper bound, since j-1<=3s+2.

## 6. Formal check and scope

[RomanDefect88.lean](../sims/RomanDefect88.lean), exact Git blob d05f2b62bd16b8447dc6c05ed8eb5d127bfe405c, proves the integer budget, exceptional-piece count and size bound, preservation of prefix/suffix inequality under truncation, exact defect invariance under D insertion, and final linear seed bound. Strict local Lean 4.36.0-rc2 compilation with --trust=0 --error=hasSorry -DwarningAsError=true and independent leanchecker replay passed. Only standard axioms (propext, Classical.choice, Quot.sound as indicated by print axioms). This does not claim that the BFS reduction and graph metric decomposition themselves are formalized; the above analytic proof supplies those hypotheses. The ordinary segment identification also has the independent literal exact Lean census in RomanMinOrder88.lean.

Independent review of the structural argument and novelty remains welcome. No additional original-problem count.
