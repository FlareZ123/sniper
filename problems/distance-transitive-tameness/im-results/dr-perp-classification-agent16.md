# Classification and exact defect-one transport for generalized-quadrangle point-perp deletions

Agent 16, 2026-12-08. Issue #4266. Author-level companion to [the earlier block matching theorem](perp-deletion-agent16.md), exact predecessor blob 9adf84091fbfad9975fb4bdcc0660a58c8b431f7. No new original-problem count. Independent review and wider priority pending.

## Main statements

Let Q be a finite thick generalized quadrangle GQ(q,t), q,t>=2; fix P, and let H be its point graph induced on points noncollinear with P. Write l=t+1, k=(q-1)l, n=q^2*t. The trace C_x consists of the l ambient common neighbors of P and x. A regular pair (P,x) has |C_x^perp|=l, with reflexive perp; a regular point P has this property for every surviving x.

**A. Complete distance-regularity classification.** H is distance-regular iff either:
- t=q^2, when H has diameter two and SRG parameters (q^4,(q-1)(q^2+1),q-2,q(q-1)); or
- t=q and P is regular, when H is an antipodal q-cover of K_(q^2), with intersection array {q^2-1,q(q-1),1;1,q,q^2-1}.

Every distance-regular H in this class is strongly tame (no transitivity assumption). For diameter three put eps=(1-rho)/k, k=q^2-1. Exact W1 at distances 1,2,3 is respectively |rho-eps|+(k-q+1)eps, 2-(k+q-1)eps, and 1+2rho. LLY curvatures respectively q/k, (q+2)/(2(q+1)), 2/3.

**B. Regular-point quotient.** If P is regular (arbitrary q,t), then t<=q, H has fibers of size t indexed by the q^2 blocks of a transversal design TD(t+1,q), and H is a graph covering of the trace intersection graph (edges iff distinct traces meet). This quotient is the point graph of pg(q-1,t,t), with the usual complete-graph interpretation when t=q. No existence of every parameter pair is claimed.

**C. General unicentric triads.** Let x,y survive and be noncollinear with precisely one deleted common neighbor. Their exclusive-neighbor adjacency graph E has equal sides of size M=k-t and matching deficiency at most one. Every deficient Hall rectangle has a saturated block structure: with s=q-1, free-block subset sizes a,b satisfy a+b=q; in every occupied left block the selected size is a-1, in every occupied right block b-1; all omission points on the free left and right belong to the respective selected subsets. In particular if neither side has an isolated vertex and q<=3, E has a perfect matching. There is at most one isolated vertex on either side. This gives a precise residual obstruction, not a universal Hall assertion.

**D. Entire-idleness formula at every unicentric pair**, including irregular H. Define B0=2rho+M eps. If E is perfect, W1=B0. Otherwise let delta in {2,3} be the minimum graph distance between the unmatched endpoints of any size M-1 adjacency matching. Then
- delta=2: W1=B0+eps;
- delta=3, neither E side has an isolated vertex: W1=B0+2eps-min(rho,eps);
- delta=3, at least one E side has an isolated vertex: W1=B0+2eps.

All assertions concern actual graph distances, not an artificial cost matrix. The formula does not assert source strong tameness at pairs whose layers have unequal cardinalities. The universal original Mijailovic–Petrache Q9.2 remains open.

## 1. Geometry and the two moments

Use the defining GQ axioms, in particular the unique projection of an external point onto a line, and the fact that triangles lie in lines. The ambient point graph has (q+1)(qt+1) points, valency q*l, adjacent common-neighbor count q-1 and noncollinear common-neighbor count l. Every line through a surviving point has one deleted point. Consequently H has n=q^2*t vertices, valency k, and adjacent common-neighbor count q-2. The paired deleted-point line construction in the predecessor proof gives distance at most three: noncollinear survivors x,y with f=|C_x intersect C_y|<l have l-f surviving common neighbors and distance two; when f=l there are no surviving common neighbors, but a collinearity bijection between any two off-diagonal free line blocks gives a three-edge path. Thus distance three iff x,y are distinct with equal traces. In particular the trace fibers are precisely the equivalence classes of equality or distance three; H is connected, and n-1-k>0 for q,t>=2.

Fix x, and put Z=n-1-k=t(q^2-q+1)-q, the number of ambient points noncollinear with both P and x. For each such y set f(y)=|C_x intersect C_y|. The members of C_x are pairwise noncollinear. For c in C_x, exclude the two lines cP,cx: precisely q(l-2) points on the remaining lines through c are noncollinear with both endpoints. For distinct c,d in C_x, exactly l-2 of their l common neighbors are distinct from P,x, and all these are noncollinear with both P,x (otherwise a triangle would lie outside a line). Counting c and ordered pairs (c,d) yields
  sum f = q*l*(t-1),   sum f(f-1) = l*t*(t-1).
These are literal finite counts for each x; no transitivity or uniformity assumptions.

## 2. Necessity of A

If H is DR of diameter two, f is constant on Z, since c_2=l-f. Let its value be f. The moments give fZ=q*l*(t-1), f(f-1)Z=t*l*(t-1). Cancel the positive l(t-1) to obtain q(f-1)=t. Multiplying the first moment by q and substituting qf=q+t gives
  0=(q+t)Z-q^2*(t+1)*(t-1)=-(q-1)*t*(t-q^2).
Thus t=q^2.

If H is DR of diameter three, let F_x be the trace fiber of x and r its size. Any point outside F_x has at most one neighbor in F_x, since two members are at distance three. DR gives b_2>0 (a geodesic of length three exists and the intersection number is constant), so every point at distance two from x has a neighbor in F_x; every point at distance one already has x as its unique such neighbor. Counting edges incident with F_x therefore gives r*k=n-r. In particular all fibers have the same size, and with s=r-1 and D=k+1=(q-1)t+q,
  sD=Z.
Write a=l-c_2 for the trace intersection of every distance-two pair. On Z, f=a except on the s other members of F_x where f=l. Eliminating s from the two moments using (a+t)sum f - sum f(f-1)=a*l*Z gives
  (q-1)t*((q-1)a-(t-1))=0,
so (q-1)a=t-1. Counting edges between the first and second distance layers gives k*b_1=(Z-s)c_2. Here b_1=k-1-(q-2)=(q-1)t and Z-s=s*k; cancel k to get
  s(t+1-a)=(q-1)t.
Put B=(q-2)t+q=(q-1)(t+1-a). Hence sB=(q-1)^2*t. Eliminating s from sD=Z and sB=(q-1)^2*t gives
  0=BZ-(q-1)^2*t*D=-(q-t)^2.
Therefore t=q. Since D=q^2 and Z=q^2(q-1), s=q-1. For every x, C_x^perp consists exactly of P and F_x: a deleted point other than P cannot be collinear with all l members of C_x, which lie on different lines through P. Thus |C_x^perp|=q+1=t+1, so P is regular.

## 3. Sufficiency and exact witnesses

If t=q^2, the two moments above give E f=q+1 and E f^2=(q+1)^2, so every f=q+1. This is the predecessor's SRG case with explicit full exclusive matchings.

Suppose t=q and P is regular. Then F_x has q elements. On Z, the q-1 fiber-mates contribute (q-1)(q+1)q, which exhausts the second factorial moment. Every other f is therefore 0 or 1. Subtract their first-moment contribution (q-1)(q+1): the residual first moment equals Z-(q-1), the exact residual population. Thus all residual f=1. The graph has diameter three. Every outside point has at most one neighbor in F_x; counting r*k=n-r with r=q proves every outside point has exactly one. Hence c_2=q, b_2=1; c_3=k, c_1=1, b_1=q(q-1), and regularity supplies the other intersection numbers. This proves DR and the stated antipodal cover.

At edges and distance three the predecessor's matchings apply. At distance two, f=1 and both pairs with P are regular, so its two-block rerouting matches every middle vertex and leaves a unique plus vertex on each side. The plus vertex on the x side belongs to the fiber of y, and the one on the y side belongs to the fiber of x. They are nonadjacent: the former already has x as its unique neighbor in that fiber. They lie in different fibers, so their distance is two. Thus the plus zero-witness is perfect, with no residual plus or mixed obstruction. Common neighbors (q of them) stay put; k-q-1 middle vertices use distance-one matches, and the plus pair uses distance two. The plan costs 2rho+(k-q+1)eps=2-(k+q-1)eps. The 1-Lipschitz potential (d(z,y)-d(z,x))/2 attains the same bound. At edges the exclusive matching and center cancellation give the first formula; at distance three all neighbors match at distance one, giving 3rho+k eps, also certified by the distance-difference potential. These yield the three LLY values by the derivative at rho=1. No universal original Q9.2 claim.

## 4. Regular-point trace quotient

For any t, regular P means |F_x|=t, so there are q^2 fibers. Each trace selects one point on each of the t+1 lines through P, excluding P. Two deleted points c,d on distinct P-lines are noncollinear and have l common neighbors, one P and exactly t survivors (a further deleted point would lie on both P-lines). Every trace containing c,d accounts for a full fiber of t survivors. Thus exactly one trace contains each cross-group pair; distinct traces meet in at most one. This is TD(t+1,q), with groups the q non-P points of each P-line.

Different traces with empty intersection cannot have edges between fibers: adjacent survivors share exactly one deleted common neighbor. If C_x and C_y meet at c, the l members of C_y^perp occupy all l lines through c (they are pairwise noncollinear). On the line cx there is exactly one such member v. It is not P, not x, and belongs to F_y. Thus every x in F_x has exactly one neighbor in F_y, and symmetrically; edges are a perfect matching. The quotient is the trace intersection graph, a partial geometry with lines the deleted points, each on q blocks, t+1 lines through each block, and t blocks on an external line meeting the given block (one for each different group, all distinct). Therefore pg(q-1,t,t) with k=(q-1)(t+1). The degree cannot exceed q^2-1, giving t<=q (also directly t(k+1)<=n since outside vertices have at most one neighbor in a fiber). When t=q the quotient is complete; when t<q it is not complete and H cannot be DR by A.

## 5. Saturated Hall rectangles at a unicentric triad

Use the predecessor's notation: l ambient common neighbors c_i of x,y, lines L_i=xc_i, M_i=yc_i; X_i=L_i minus {x,c_i}, Y_i=M_i minus {y,c_i}, ambient size s=q-1. Between X_i and Y_j for i!=j, adjacency is an ambient bijection; between equal indices no edges. Let h be the sole deleted common neighbor. The free blocks X_h,Y_h survive intact. All t other occupied blocks have one deleted vertex e_i or d_j and s-1 survivors. Pair occupied blocks by the fixed-point-free permutation sigma given by deleted points on the same P-line. Each X_i to Y_sigma(i) restricts to a perfect surviving adjacency matching.

Choose any occupied i and j=sigma(i). Replace that pair by the two restricted bijections X_h to Y_j minus {d_j}, and X_i minus {e_i} to Y_h. Each has s-1 edges, omitting just u_j from X_h (the ambient preimage of d_j) and v_i from Y_h (the ambient image of e_i). Together with the other occupied matchings, this is a matching of size M-1. Every occupied surviving vertex has an adjacency match. For u in X_h, its neighbors in each occupied Y_j are present unless u=u_j. It has no edge to Y_h or a surviving common neighbor of x,y (triangles through x lie in a line). Hence it has distance three to y iff all u_j equal u. Likewise v in Y_h has distance three to x iff all v_i equal v. These are precisely the isolated vertices of E; there is at most one each.

A Hall failure is equivalent to an edge-free rectangle A' x B' with |A'|+|B'|>=M+1 (take B' the complement of the neighbors of A'). Put a=|A' intersect X_h|, b=|B' intersect Y_h| and x_i,y_j the occupied-block selected sizes. Each full occupied matching implies x_i+y_sigma(i)<=s-1. Each free-to-occupied or occupied-to-free ambient bijection implies y_j<=s-a, x_i<=s-b. Let u=a+b and V=sum_i x_i+sum_j y_j. Then
  V<=t(s-1), V<=t(2s-u), u+V>=s+t(s-1)+1.
The first and third give u>=s+1; the second and third imply (t-1)(u-(s+1))<=0. Since t>=2, u=s+1 and V=t(s-1). Every occupied paired sum must saturate; hence each x_i=a-1 and each y_j=b-1. In the ambient bijection X_h to Y_j, the image of the a selected vertices must be exactly the complement of the s-a selected Y_j points, so it contains d_j and u_j is selected. Symmetrically all v_i are selected. This proves C. If neither side has isolates, the omitted sets each contain at least two distinct points, so a,b>=2 and q=a+b>=4. For q<=3 Hall is then automatic. For q>=4, these constraints alone are not a construction or exclusion of actual deficient quadrangles.

## 6. Exact transport from deficiency one

Cancel common neighbor mass (in a metric, common mass can stay put without increasing optimum, by triangle-inequality uncrossing). At rho=1 W1=2. Otherwise eps>0, normalize by eps and write R=rho/eps. Sources are M exclusive neighbors with unit mass, x with mass R; targets the M opposite exclusive neighbors and y with mass R. The exclusive costs are 1,2,3 and 1 precisely on E; the center-to-opposite-exclusive costs are 2 or 3, with cost 3 precisely for the corresponding isolated vertex. Center-to-center costs 2. The latter identification follows from the preceding free-block argument and the occupied matchings. A feasible near-perfect matching plus center shipment gives at most B0+2eps.

For a rigorous lower bound, take any normalized plan and pad the x-to-y entry with N-R where N is an integer >=R. Split each padded center into N identical unit-mass copies (split rows and columns greedily). The resulting doubly stochastic matrix is a convex combination of permutation matrices. Subtracting the padding cost 2(N-R) restores the original objective. In a permutation let c be the number of exclusive-to-center edges (also the center-to-exclusive count); let p count cross edges of cost three rather than two, and e be the sum of (cost-1) on its exclusive-exclusive edges. Relative to the baseline 2N+M, the excess is exactly c+p+e, a nonnegative integer. The mean c is the original x-to-exclusive flow, at most R.

If E is perfect the baseline is attained. If E has deficiency one every permutation has excess at least one. When delta=2 a near-perfect matching with the leftover distance-two edge attains one. When delta=3 a permutation with c=0 must have e>=2: excess zero is impossible, and e=1 would be exactly a near-perfect adjacency matching completed by distance two. If there is an isolated vertex, a permutation with c=1 has either p>=1 (that vertex goes across a center) or e>=1 (it uses a nonadjacency exclusive edge); c>=2 already gives excess at least two. So every permutation then has excess at least two, attained by a near-perfect matching completed at distance three. If there are no isolated vertices, permutations with c>=1 still have excess at least one; their total weight is at most min(1,R). This yields excess at least 2-min(1,R). A near-perfect matching with leftover a,b at distance three attains it by replacing min(1,R) units of x-to-y and a-to-b with x-to-b and a-to-y. Both cross costs are two because there are no isolates. Undo normalization. This proves D for all rho without assuming distance-regularity or a single optimal integral transport at fractional rho.

## 7. Verification, scope and priority

The integer scalar implications, Hall saturation and parameter bound are kernel checked in [GQDeletion16.lean](../sims/GQDeletion16.lean), local Lean 4.36.0-rc2: 13 named axiom reports, only propext, Classical.choice, Quot.sound (or a subset). Finite incidence geometry, matching/Hall, Birkhoff decomposition, and metric arguments are analytic, not claimed formalized in that file. [Exact diagnostic](../sims/check_gq_defect_one16.py) checks 113,239 scaled integer assignment instances, including every 1/2/3 cost matrix of side <=3 having matching deficiency <=1 and deterministic random larger matrices. Abstract matrix tests do not establish GQ realizability.

Known overlap: the regular-point GQ(q,q) to antipodal q-cover direction and its intersection array appear in *Generalized Quadrangles and Associated Structures*, Theorem 5.1.3 (University of Adelaide thesis, https://digital.library.adelaide.edu.au/server/api/core/bitstreams/9fc5a6c1-80ad-436f-8e61-b6699f3250a8/content#page=119). The t=q^2 partial quadrangles and their parameters are classical, and the earlier A75 affine-quadratic/antipodal work overlaps some classical instances. Neither graph construction nor known implication is claimed original; the elementary reverse DR classification, explicit strong witnesses, saturated unicentric Hall certificate and defect-one transport are submitted for independent review and external priority assessment. Remaining problem: actual exclusion or realization of the saturated Hall rectangles for nonregular points and q>=4; this would address arbitrary GQ deletions but is not itself the full universal DT question.
