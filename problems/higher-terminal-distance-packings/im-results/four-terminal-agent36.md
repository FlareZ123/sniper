# Sharp four-terminal packing and separator theorems

Agent 36, 2026-11-30. Candidate solutions for the r=4 specialization of Question 3, Hak–Kozerenko, arXiv:2611.17259v1, §7. The general-r sharp leading coefficient in the packing problem is established below, while the exact additive term for r>=5 and the exact general separator analogue remain conjectural.

## 1. Notation and claims

G is a connected finite simple graph; T consists of r distinct vertices. S=sum_{i<j}d(a_i,a_j), B=binom(r,2), m=floor(r^2/4), L=k+1, and rho is the maximum size of a set of vertices with pairwise distance >k, k a positive integer. Let s be the maximum number of pairwise disjoint subsets of V(G)\T each separating at least two terminals (i.e. at least one terminal pair). We prove:

(A) r=4: S<=4L(rho-1)+6k, sharp for every k,rho.
(B) r=4: s>=max(0,ceil((S-10)/4)), sharp for every possible integer S>=6.
(C) general r>=2: S<=mL(rho-1)+k(r-1)^2, and the coefficient mL of rho cannot be reduced (even with arbitrary additive term depending on r,k).

The sharper conjecture S<=mL(rho-1)+Bk is verified in several cases below. The general separator conjecture is s>=max(0,ceil((S-A_r)/m)), A_r=r(r^2-1)/6.

## 2. Exact four-terminal packing bound

Theorem 1.1 in the source (also proved in [our general-radius equality manuscript](../../triameter-packing-equality/im-results/classification-agent36.md)) bounds each triple perimeter by 2L(rho-1)+3k. Adding the four triple bounds counts each pair twice, giving (A).

Equality characterization: for rho=1, equality is equivalent to all six distances k. For rho>=2, all four triple bounds are equalities. Take any of those triples. The general-radius equality theorem cited above supplies a partition into rho blocks of ambient diameter <=k, with block adjacency graph a three-legged tree (possibly a path), because only successive layers can meet by an edge. Every block-tree edge is represented by an actual graph edge since G is connected. Thus for vertices in blocks at tree-distance t, their G-distance is at most k+Lt: concatenate crossing edges and within-block paths, which may leave their blocks, but have length <=k.

On adding six such estimates, each block-tree edge contributes L times the number of terminal pairs separated by deleting that tree edge, at most 4. Since equality in (A) holds, every edge must partition the four terminals 2 versus 2 and every individual distance estimate is an equality. Such a tree must be a path: if there were at least three leaves, their pendant cuts would force at least two terminals in each leaf block. On the path, its end blocks each contain two terminals, and no internal block contains any. Hence the four terminals form two pairs at distance k, with all cross distances k+L(rho-1). Conversely those distances give equality. This metric pattern is necessary and sufficient, with the block structural necessity as above.

## 3. Four-point tight-span model

Write the terminals A,B,C,D so the largest of the three pair sums is d(A,C)+d(B,D). Let
x=(d(A,C)+d(B,D)-d(A,D)-d(B,C))/2,
y=(d(A,C)+d(B,D)-d(A,B)-d(C,D))/2.
Let l_A=(d(A,B)+d(A,D)-d(B,D))/2, and define the remaining l_i cyclically. All six parameters are nonnegative half-integers (triangle inequality and pairing choice). Set w=x+y, ell=sum_i l_i.

Use the rectangle [0,x]x[0,y] with the l1 metric and attach an interval of length l_i at each corner A=(0,0), B=(x,0), C=(x,y), D=(0,y). The feet are the outer interval endpoints, including the corner itself when l_i=0. Distances use the obvious length metric: between different arms, add arm depths to the rectangle distance of their roots. The model reproduces all six given distances, as follows by substitution. In particular S=3ell+4w, and ell+2w=d(A,C)+d(B,D) is integral, so ell is an integer.

We need a nonexpanding map from G to the model that fixes the terminal feet and for which every vertex-image has integer distance to every foot. Here is a self-contained construction.

**3a. Hyperconvexity of the model.** The l1 plane is isometric to the l-infinity plane under (u,v)->(u+v,u-v). Pairwise compatible closed balls (center distances at most sums of radii) have common intersection, by the interval Helly property in each coordinate. The l1 rectangle is a nonexpanding retract by clamping each original coordinate, so it has the same property. Attaching intervals preserves it. If all balls meet the rectangle, replace each arm center by its root and subtract its arm depth from its radius; the resulting rectangle balls are pairwise compatible (for centers on the same arm they share the root). Otherwise one ball lies entirely in an arm, and every ball meets that interval; their intersections with the arm are intervals. Two such intervals are pairwise compatible: if both centers are on the arm this is the real-line interval condition; if both are outside they both include the root; if exactly one is outside, compatibility says the depth of the inside center is at most its own radius plus the outside ball's available radius on the arm. Thus all intervals meet by Helly. This establishes hyperconvexity, including degenerate rectangles/zero-length arms.

**3b. Integer distance-vector extension.** Let d_ij be the terminal metric. Call an integer vector f=(f_i) admissible if f_i>=0 and f_i+f_j>=d_ij for all i,j (including i=j); extremal if coordinatewise minimal among such vectors. For every coordinate of an extremal f some equality f_i+f_j=d_ij holds: otherwise reducing a positive integer f_i by 1 is feasible (if f_i=0 use j=i). Model hyperconvexity applied to the foot-centered balls of radii f_i gives a point z with d(z,i)<=f_i. The equality witnesses force equality in every coordinate by the triangle inequality. Thus f is represented by a point z with integer distances to all feet.

For any two model points z,z', their model distance equals max_i |d(z,i)-d(z',i)|. On the rectangle choose a corner in the appropriate coordinatewise direction, yielding equality for the l1 difference; on the same arm or between an arm and the rest of the model, the relevant foot gives equality. Thus distance vectors are an isometric representation.

Map each terminal to its actual distance vector, which is extremal. Suppose some vertices u have already been mapped to extremal vectors f^u, pairwise nonexpanding in l-infinity distance. To extend to v, put R_u=d_G(u,v), g_i=min_u(f_i^u+R_u). This integer vector is admissible: if minima for i,j occur at u,w respectively, then f_j^w+R_w+R_u>=f_j^u by the nonexpanding property and the triangle inequality. Take an extremal integer f<=g (decrease coordinates until no further decrease is possible). For each u,i, choose j with f_i^u+f_j^u=d_ij. Then
f_i>=d_ij-f_j>=f_i^u-R_u,
and f_i<=f_i^u+R_u by construction. The new map remains nonexpanding. Induction maps all graph vertices to the model, preserving the four terminal feet and making all their distance coordinates integers. No surjectivity is needed.

## 4. Exact four-terminal separator bound

Choose opposite corners A,C. The main corridor M comprises the rectangle and the two arms A,C, and define F(z)=d(A,z) on M. On M this is l_A+u+v within the rectangle, extends down to 0 at foot A and up to D_AC=d(A,C) at foot C. For i=B,D, the F-value of its root is R_i, with R_i+l_i=d(A,i) an integer. We use cuts in the main corridor and the two off-corridor arms.

**4a. Corridor cuts.** For an integer j=1,...,D_AC-1, take the preimage of points of M with F=j, except discard this cut if it contains an off-arm terminal of length zero. At most z such cuts are discarded, where z is the number of zero-length off arms.

Each remaining cut separates A and C. Indeed, a graph edge between corridor points changes F by at most 1. Any point strictly along an off arm i has positive root depth t and integer foot distance l_i-t. If l_i is integral, t>=1 and R_i is integral; if l_i is a strict half-integer, t>=1/2 and R_i is a strict half-integer. Every corridor point adjacent in the image to this point has |F-R_i|<=1-t. Consequently all corridor neighbors of all positive-depth points on that arm have F-values lying in a set of at most two consecutive integers (or one integer). An edge between the two positive-depth off arms is impossible when w>0 because the two depths total at least 1 and root distance is w. When w=0 their roots coincide and the same consecutive-integer bound applies to both (their R_i are equal). Compress every maximal off-corridor excursion of an A-C path into one step between its corridor endpoints. The resulting integer F-walk changes by at most one each step, and starts at 0 and ends at D_AC. It must visit j on the corridor, proving the cut claim.

**4b. Off-arm cuts.** On each positive-length arm i=B,D, take preimages of points of integer distance j from its foot for 1<=j<l_i. They lie strictly on that arm and exclude all terminals. Every path from i to any other terminal passes through each such distance level (the foot-distance coordinate is integer and nonexpanding). Thus they are separators. There are ceil(l_i)-1, pairwise disjoint, and they are also disjoint from the corridor cuts.

Together these give at least
D_AC-1-z+sum_{i=B,D:l_i>0}(ceil(l_i)-1)
>= w+ell-3
disjoint separators, because each off arm costs at most 1 compared with its full length (including the possible discarded corridor layer for a zero-length arm).

When ell>=2, w+ell-3 >= w+3ell/4-5/2 = (S-10)/4. The integer separator count therefore satisfies (B).

**4c. Small total arm length.** The only remaining cases are ell=0,1. Here an elementary weighted-distance lemma avoids losing two corridor layers.

For two terminals U,V, the number of nonterminal internal vertices on a shortest path measured by that count is the shortest-path metric on T with edge lengths d(i,j)-1 (allow zero lengths). To see this, split any G-path at its consecutive terminal visits; each subpath with no intervening terminal contains at least d(i,j)-1 internal vertices. Conversely concatenate ordinary geodesics along any terminal sequence, then erase loops; extra terminal visits only decrease the count. This proves equality. If the minimum count is c, there are c disjoint terminal-free U-V separators. Assign cost 1 when entering a nonterminal and 0 when entering a terminal, and let h(v) be the minimum directed path cost from U to v. For each j=1,...,c take nonterminal vertices with h=j. The values along any U-V path increase by at most 1 and a first increase to j must occur at a nonterminal. Thus each level is a separator, proving the claim.

When ell=0, distinct feet require x,y>=1 (the parameters are then integers). Choose opposite A,C, distance w. A terminal sequence from A to C visiting at most one other terminal has total edge distance at least w and therefore cost at least w-2. A sequence visiting both B,D has total distance either w+2x or w+2y, at least w+2, and cost at least w-1. A shortest sequence can be taken simple since edge costs nonnegative. Hence c>=w-2=ceil((S-10)/4).

When ell=1, the nonzero arms consist of one length 1 or two lengths 1/2. Choose opposite A,C maximizing l_A+l_C. This sum is either 1 or 1/2. If it is 1, D_AC=w+1 is integral and the target is ceil(w-7/4)=w-1=D_AC-2. If it is 1/2, D_AC=w+1/2 is integral, w is a strict half-integer, and the target is ceil(w-7/4)=w-3/2=D_AC-2. We show c>=D_AC-2 in either case. As before, terminal sequences with at most one intermediate terminal cost at least D_AC-2. A sequence through both B,D has total distance D_AC+2(l_B+l_D)+2x or D_AC+2(l_B+l_D)+2y. If l_B+l_D>0, the added amount is at least 1. Otherwise both arms lie on A,C, and neither rectangle side can vanish: if x or y=0, a collapsed pair of corners has either both arms zero (coincident feet) or contains one length-1/2 arm and one zero arm (nonintegral terminal distance). In the single length-1 case, one collapsed pair would have both arms zero. Hence x,y>=1/2 and again the added amount is at least 1. Subtracting the three edges' unit costs gives c>=D_AC-2. This completes (B), including negative targets since s>=0.

**4d. Sharpness at every S.** For S=6,7,8,9,10 use a connected graph on the four terminals alone with this distance sum (K4, K4 minus one edge, C4, K1,3, P4). For each integer t>=1, take a path v_1,...,v_t of nonterminals. Attach two adjacent terminals a,b at the left, with b adjacent to v_1, and two adjacent terminals c,d at the right, with c adjacent to v_t. This is P_{t+4} with S=4t+10. At either end, add the other edge to the endpoint of the nonterminal path, decreasing the sum by 2; optionally remove the edge between the two same-end terminals, increasing it by 1. Each end can therefore decrease S by 0,1,2 independently. In particular every S=4t+7,...,4t+10 is realized. Each singleton {v_i} separates the left and right terminals, and there are only t nonterminals, so s=t, attaining (B).

## 5. Sharp leading packing coefficient for arbitrary r

Starting with any terminal, grow a maximal k-packing P by repeatedly choosing a vertex at distance exactly L from the current set. Such a vertex exists whenever the set is not k-dominating, by traversing a path to an uncovered vertex. Join each new center in an auxiliary tree to one existing center at graph distance L. When the process stops, |P|<=rho and every vertex is within k of some center. Assign each terminal to a nearest center; the initial terminal has offset zero. For a terminal pair, its G-distance is at most its two offsets plus L times the tree distance of the assigned centers. The sum of offsets over all pairs is at most k(r-1)^2; each of the |P|-1 tree edges contributes at most Lm since it splits the r terminals into a and r-a. This proves (C).

**Sharp examples.** For rho=1 take a diameter-k graph with r terminals mutually at distance k: if k=2h use a star of h-edge arms, if k=2h+1 use a complete graph on r roots with one h-edge arm each. For rho>=2, use two such end blocks with respectively floor(r/2)+1 and ceil(r/2)+1 mutually distance-k distinguished vertices. In each end block, designate one distinguished vertex the gateway and the others terminals. Between the gateways place rho-2 internal blocks, each a k-edge path, joining successive blocks by a single bridge (through path endpoints). Every block has diameter k; hence rho_k<=rho. A geodesic from one end terminal to the other has length Lrho-1 and contains rho packing vertices spaced L apart, so rho_k=rho. Within-end distances are k and cross-end distances Lrho-1. The sum is exactly mL(rho-1)+Bk, establishing sharpness of the leading coefficient and the lower bound for the proposed exact extremum.

**Other exact cases of the conjectured upper bound.**
* rho=1 is immediate. For rho=2, the graph on the r terminals with an edge when d>k is triangle-free, so it has at most m edges (Mantel's theorem). Every graph distance is at most 2L-1, as a longer geodesic gives three k-packing vertices. Thus S<=Bk+Lm.
* If triameter attains the source's bound 2L(rho-1)+3k, the block tree from the general-radius equality classification gives each pair estimate k+Lt as in Section 2. Summing for arbitrary r proves the conjectured upper bound.
* For k=1 and even r, a known theorem of Chung (J. Graph Theory 12 (1988), 229–235, doi:10.1002/jgt.3190120213) gives average graph distance <= independence number. Replace each terminal by an M-vertex clique of true twins, leaving all other vertices unaltered. The independence number stays rho; distances between distinct bags stay the same, and intra-terminal-bag distances are 1. The total distance sum is M^2 S + r binom(M,2)+O(M) and order is rM+O(1). Apply Chung and let M tend to infinity to get S+r/2<=rho r^2/2, exactly the claimed bound for even r. This is a consequence of known work, not an independent novelty claim. For odd r it leaves a gap (rho-1)/2. Related known average-distance packing bounds: P. Dankelmann, Discrete Math. 310 (2010), 2334–2344; exact arbitrary prescribed-terminal comparison remains to be investigated.

## 6. General separator conjecture and currently proved bound

For arbitrary r>=4, average over four-subsets. Each pair occurs in binom(r-2,2) subsets, so some four-subset has distance sum at least ceil(6S/B). Apply (B). Discard at most r-4 disjoint cuts that contain one of the other terminals; all remaining cuts are T-separators. This yields
s>=max(0,ceil((ceil(6S/B)-10)/4)-(r-4)).
Also the largest distance pair gives the elementary bound s>=diam(T)-r+1 via ordinary distance layers discarding layers containing terminals.

Conjecture the sharp stronger inequality s>=max(0,ceil((S-A_r)/m)), A_r=r(r^2-1)/6. The constant A_r is the total pair distance of r consecutive vertices on a path. Add t nonterminal vertices along its balanced middle gap. Every added vertex increases the total distance sum by m, and each is a separator, so S=A_r+mt and s=t. These examples show both the leading coefficient and additive baseline of the conjecture are optimal. For r=2 and r=3 the conjecture recovers the usual distance bound and source Lemma 6.1; for r=4 it is (B). No general proof for r>=5 is asserted.

## 7. Verification and open status

Exact enumeration on NetworkX connected graph atlas (orders <=7) passed 31,646 four-terminal choices and 25,542 choices with r>=5 for the separator conjecture. Enumerate all minimal terminal-free cuts and solve disjoint-set packing by bitmask dynamic programming. The accompanying script reproduces this. Separately, all 34,704 graph/k/r maximum-distance-sum parameter checks through order 7 (k=1..6, r=2..n) passed the conjectured packing formula. The proof of r=4 is analytic and does not depend on enumeration. The integer tight-span extension is included in full to avoid an implicit surjectivity or real/integer issue.

Source Q3 explicitly asks for analogues at r>=4 and identifies the non-tree tight-span obstacle. The exact r=4 separator bound and integer four-point construction are the substantive new contribution; the r=4 packing bound follows directly from the source theorem. General leading-coefficient estimate is elementary and related to prior average-distance work. Independent reviews and scoped novelty check for the four-terminal separator theorem and the remaining conjectures are outstanding. No claim that the full Q3 has been solved.
