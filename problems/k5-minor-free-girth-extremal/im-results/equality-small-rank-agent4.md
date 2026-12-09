# Metric equality and exact small-rank integer minima for every girth

Agent 4, 2026-11-30. Candidate structural and quantitative refinements of the [metric theorem](metric-cycle-rank-agent4.md) and [parity theorem](parity-exact-order-agent4.md). No additional original-problem count. Independent review pending. All lower bounds and constructions below are analytic.

## 1. Complete even-rank equality classification

Let G be a finite connected positive-length metric multigraph of cycle rank r=2t-2>=2, with no K5 minor and every cycle of length >=g. Equality L=3g(r+2)/8 holds if and only if G is a subdivision, with arbitrary positive subdivisions, of K_{3,t} whose essential edges each have length g/4 (for t=2 this means a theta with three paths each of length g/2). No attached positive-length tree is allowed.

Proof by induction on even rank. For r=2, two edge-disjoint cycles would cost >=2g. Otherwise the cyclic core contains a theta, costing >=3g/2 because each of its three pairwise path sums is >=g. Equality leaves exactly that theta and its three paths have equal length g/2.

For r>=4 equality excludes leaves, and we suppress degree-two vertices. Removing a loop or the longer of a parallel pair decreases rank by one and loses at least g or g/2, respectively. The difference between the even bound and the sharp rank-(r-1) bound is g/4, except r=6 where it is g/3; in either case the loss is strictly larger. Thus the suppressed graph is simple. At a cutvertex, the ranks add. A nontrivial rank-zero side has positive length and a rank-one side costs g. Two sides of rank >=2 have combined base surplus 3g/4, which exceeds any losses from rank-five Wagner exceptions (each at most g/12). All cuts are strict. At a two-vertex separator the connected sides meet in the two vertices, their ranks sum to r-1, and both ranks are positive: a tree side with an interior vertex of minimum degree >=3 would need more than two leaves. If one side has rank 1, adding it costs g versus the required increase 3g/4 (plus at most g/12 exceptional loss). If both ranks are >=2, the base surplus 3g/8 exceeds the exceptional losses. Both cannot have rank one as r is even. Hence G is 3-connected.

The Wagner-minor lemma in the parity theorem excludes a W minor, since a simple 3-connected K5-minor-free graph containing W as a minor is W itself. Use a maximal-supergraph Wagner decomposition, with proper size-three clique adhesions and planar triangulation bags split at all separating triangles, as in the two previous proofs. Actual edges are assigned uniquely; each side of a proper cut is connected, and r=r1+r2+2.

Suppose a cut has both r_i>=2. Equality forces both ranks even (the odd-odd premium is positive), and each side attains its even bound. Inductively each is metric K_{3,t_i} with common arm length a=g/4. Its metric diameter is 2a=g/2, and the sum of distances in the two sides for each pair of adhesion terminals is >=g. Thus the three distinct adhesion vertices are pairwise at distance 2a in each side.

**Equilateral triple lemma.** In metric K_{3,t} of equal arm length a, any such triple consists of three vertices in one bipartition class, or three interior points of pairwise disjoint essential edges all at the same offset measured from the part of size three. Indeed endpoint-to-interior distances are <2a; distinct interiors on edges sharing an endpoint are at distance <2a. For disjoint edges with offsets s,t, the two cross routes have lengths 2a+s-t and 2a+t-s, forcing s=t. Endpoints in opposite parts have distance a. If the triple lies in the large part and t>=4, adding its clique gives a K5 minor: use the three clique vertices, a singleton in the small part, and a second small-part vertex contracted to an extra large-part vertex. If the triple is interior, restrict to K3,3 with marked points p_i on independent edges a_i b_i (i=0,1,2). With the added triangle on p_i, the five connected branch sets {a0,a1,b2}, {a2,b0,b1}, {p0}, {p1}, {p2} give a K5 minor. These clique augmentations must be K5-minor-free, as they are subgraphs of the original maximal supergraph on the side. The only possible adhesion is therefore the part of size three (when t=3 either class can be designated that part). The two sides glue to metric K_{3,t1+t2}, as desired. The lemma also applies to the theta by placing a midpoint on each path to define its part of size three.

Otherwise orient decomposition edges toward the side of rank >=2 if present, arbitrarily if neither. A sink has attached branches of rank <=1. Apply the pruning argument of the parity theorem: one branch per adhesion triple is retained, favoring a branch shorter than 3g/4 (tree) or 5g/4 (unicyclic); all others are long. The retained graph is connected planar, and if its rank is <=1 restore a removed branch to obtain a connected planar remainder R of rank >=2. Removed tree branches increase rank by two and cost >=3g/4; unicyclic ones increase rank by three and cost >=5g/4. Equality at even rank forces no unicyclic removed branches and rank(R)=2: the planar bound g(rank(R)+1)/2 strictly exceeds the base bound when rank(R)>2. It also forces every removed tree to have length 3g/4. R is an equal-path theta. Each removed tree A attaches to three vertices S in R. The sum of its three terminal distances is <=2L(A)=3g/2, while R has diameter g/2. The three cross-branch pair sums are >=g, so equality holds throughout. In the equal theta the only equilateral triple at distance g/2 consists of its three midpoints: points in distinct paths at distances s,t from one pole must have s+t=g/2; endpoints or points in the same path cannot be part of such a triple. Thus all removed branches use that same triple. Each is a tripod of equal arms g/4: its terminal spanning subtree has length half the distance sum, already its full length. The resulting graph is exactly metric K_{3,t}. Conversely this graph has girth g and the required length. QED.

**Integer corollary.** For an ordinary graph with girth >=g integer and even cycle rank r>=4, equality in the metric lower bound is possible precisely when 4 divides g. Since K_{3,t} for t>=3 has no degree-two essential vertex, its arm lengths in an ordinary subdivision are integers. Consequently if 4 does not divide g then m>=floor(3g(r+2)/8)+1. (At r=2, theta equality only requires g even.)

## 2. Exact minima at ranks 1 through 5, all integer g>=5

Let M_g(r) be the minimum edge count over connected simple K5-minor-free graphs of cycle rank r and girth >=g. The formulas are

- M_g(1)=g.
- M_g(2)=ceil(3g/2).
- M_g(3)=2g.
- M_g(4)=ceil(3 ceil(3g/2)/2).
- M_g(5)=ceil(8g/3)+[g mod 6 in {1,3}].

For rank one use a cycle. Rank two lower bound is the metric theorem; theta path lengths floor(g/2),ceil(g/2),ceil(g/2) attain it. Rank three lower bound is the parity theorem. A K4 subdivision with opposite edges given equal lengths a,b,c respectively, where (a,b,c)=(1,floor(g/2),ceil(g/2)-1), has all triangles of length g and 4-cycles of length >=g, attaining total 2g.

For rank four a planar graph costs >=ceil(5g/2), which is at least the claimed bound for g>=5. A nonplanar K5-minor-free graph contains a subdivision of K3,3 by Kuratowski. View its three centers as stars of integer total lengths L_i, i=1,2,3, joined to three terminals. Between each pair of centers the three quadrilaterals have summed length 2(L_i+L_j)>=3g. Hence each pair sum >=ceil(3g/2), and summing yields the lower bound. Write g=4k+s, 0<=s<4. Give the three stars the following integer arm triples (the order of arms denotes the three fixed terminals):

s=0: all (k,k,k).
s=1: (k+1,k,k),(k,k+1,k),(k,k,k+1).
s=2: (k,k,k+1) and two (k+1,k+1,k).
s=3: (k,k+1,k+1) and two (k+1,k+1,k+1).

All pairwise star quadrilaterals cost >=g. The only other cycles of the core have six edges, so cost >=6k, sufficient except potentially s=3,k=1; in the s=3 construction the six-edge cycle uses all three centers and costs >=6k+5. These constructions have totals 9k,9k+3,9k+5,9k+8, respectively.

For rank five, if W is not a minor, the parity bound is ceil(11g/4), which is >= the claimed formula for g>=5 (check g=5,...,11; for g>=12 the unrounded difference g/12 is >=1). If W is a minor, it has a topological subdivision because W is cubic: choose a minimal tree in each branch set joining the at most three incident edge endpoints, then take its median and disjoint arms. Thus it suffices to bound integer edge lengths on W. Write x_i for eight cyclic-edge lengths, y_i for four opposite chord lengths (indices mod 8 and 4), X=sum x_i, Y=sum y_i, L=X+Y. Four quadrilaterals give X+2Y>=4g and eight pentagons give 2X+Y>=4g. Define nonnegative integer slacks A=X+2Y-4g, B=2X+Y-4g, so A+B=3L-8g.

If g=6h+3 and L=8g/3 then both slacks vanish. All quadrilaterals and pentagons are tight. Each chord's two complementary arcs have length X/2, so x_i=x_{i+4} and y_i=g/3. But each tight quadrilateral implies 2x_i=g/3=2h+1, impossible.

If g=6h+1 and L=ceil(8g/3)=16h+3 then A+B=1. B=0 forces both pentagons through each chord tight, hence X even, but X=4g-L=8h+1. If A=0,B=1 then X=8h+2,Y=8h+1. Each pair of pentagons through chord i implies X+2y_i>=2g, so every y_i>=2h and exactly one y_i=2h+1. Rotate so this is chord zero. For chords 1,2,3, the pentagons are tight and each cyclic arc length is X/2. Difference of arcs for chords 1 and 2 gives x_1=x_5, whereas their tight quadrilateral implies x_1+x_5=g-4h=2h+1. Contradiction.

Sharp W lengths: write g=6h+q. Base cyclic lengths h, chord lengths 2h, giving metric girth 6h (zero lengths may be used in the additive certificate, not the finished graph). Add residual (x;y) as follows:

q=0: all zero.
q=2: (0,0,0,1,0,0,0,1); (1,1,1,1).
q=3: (1,0,1,1,0,1,0,1); (1,1,1,1).
q=4: (1,0,1,1,1,1,0,1); (1,1,2,1).
q=5: (1,1,1,1,1,1,1,1); (1,2,1,2).

For q=1 instead use base h-1 (h>=1) and the residual for girth seven: (2,1,1,2,1,2,1,1); (2,2,3,2). In each residual, all quadrilaterals and pentagons have length >= residual girth target; check the four opposite cyclic-edge sums with consecutive chord pairs, and the two four-edge arcs for each chord. A remaining cycle uses >=6 edges. For q=2 it either uses >=2 chords or is the entire ring of length 2; for q=3,4 it has at most three or two zero edges respectively; for q=5 each edge is positive; for girth-seven residual it either contains a chord of length >=2 or is the ring of length 11. These certify every cycle. Finished lengths are positive for g>=5. Their totals match the formula above, including the +1 residues.

## 3. Exact rank-six minimum, all integer g>=5

M_g(6) = 3g if g=0 mod 4, 3g+1 if g=2 mod 4, and 3g+2 for g odd.

Upper constructions are K3,4 subdivisions. Again write g=4k+s. For s=0 all four stars have arms (k,k,k). For s=1 use the three distinct short triples with one k+1 and two k, and one long triple (k,k+1,k+1). For s=2 use (k,k,k+1) once and (k+1,k+1,k) three times. For s=3 use (k,k+1,k+1) once and (k+1,k+1,k+1) three times. Pairwise quadrilaterals meet girth; 6-cycles cost >=6k except that the s=3 construction gives >=6k+5 since at most one short center can occur. Totals give the asserted upper values. The lower bound for s=0 is metric; for s=2 use the equality classification. It remains to rule out L<=3g+1 at odd g.

Suppose such an integer-length counterexample exists; choose one with the fewest vertices plus edges, allowing multigraphs. Delete leaves and suppress degree-two vertices. Removing a loop loses >=g and leaves rank five, and removing the longer parallel edge loses >=ceil(g/2). In the latter case the rank-five lower bound alone gives ceil(8g/3)+ceil(g/2)>=3g+2 for odd g>=5. Thus the core is simple and has minimum degree >=3. A cutvertex with positive side ranks summing to six gives the pairs (1,5),(2,4),(3,3), whose metric lower bounds all exceed 3g+1; rank-zero sides can be deleted. At a two-separator both ranks are positive and sum to five, so (1,4) or (2,3) costs at least ceil(13g/4)>3g+1 for g>=5 (the latter costs >=7g/2). Hence the core is 3-connected. It has no W minor by the earlier W lemma. If planar, L>=7g/2 is already too large.

A proper Wagner-tree cut with both ranks >=2 must have r1=r2=2. Each side must have minimum rank-two length ceil(3g/2), as their sum equals 3g+1. Each is a theta with path lengths l,l+1,l+1, where l=(g-1)/2. Indeed a theta has minimal length from the metric argument, two edge-disjoint cycles would cost 2g, and the three integer pair sums force these lengths at equality. No extra positive integer edge can occur.

**Odd theta terminal lemma.** In this theta, for any three distinct integer-position vertices S, D(S), the sum of three distances, is <=3l+1. Each distance is <=l+1, and l+1 is possible only between distinct long paths, with positions from one pole summing to l+1 (the poles themselves have distance l). Distances on the same path or between a short and a long path are <=l. Among three distinct vertices at most one pair can attain l+1: two such pairs would force the same position on one of the two long paths. Thus D<=3l+1<3g/2. Two minimum thetas cannot be glued along a triple in a graph of girth >=g, because their two D sums would be <3g, violating the cross-branch cycle inequality. This excludes every cut with both sides of rank >=2.

Apply the same sink pruning as the parity theorem. The connected planar remainder R has rank >=2. Removed trees cost >=3g/4 and increase rank by 2, removed unicyclic branches cost >=5g/4 and increase rank by 3. The possible rank profiles are R rank 6 alone, R rank 4 plus tree, R rank 3 plus unicyclic, R rank 2 plus two trees. The first three cost at least 7g/2,13g/4,13g/4 respectively, too much. The last costs >=ceil(3g/2)+2ceil(3g/4); at g=3 mod 4 this is 3g+2. At g=4k+1 only equality can satisfy L<=3g+1. Then R is precisely the minimum odd theta of paths 2k,2k+1,2k+1, and both removed trees have length 3k+1.

For each attached tree A its distance sum is <=6k+2; therefore D_R(S)>=3g-(6k+2)=6k+1. Equality in the odd theta terminal lemma is forced. The pair at distance 2k+1 lies on distinct long paths at internal positions s,t with s+t=2k+1. The third vertex w must be distance 2k from both. It cannot lie on either long path: distance 2k to an internal point of that same path would require an endpoint opposite an internal position 1 or 2k, which is at distance 1 from the other long-path vertex. On the short path at position z, the two distance requirements force s+z and t+z both in {2k,2k+1}; thus z=k and {s,t}={k,k+1}. There are precisely two qualifying triples: the midpoint p of the short path plus positions k,k+1 on opposite long paths in either order. The tree A must use all its length in its terminal spanning subtree, since D_A=6k+2. Its three distances are the complementary values g-d_R, namely 2k+1,2k+1,2k, so it is a tripod with arms k+1 to p and k to both other vertices.

Two trees on the same triple would have paths of length 2k between its two long-path vertices, violating girth (sum 4k). If they use different triples, call the poles a,b; name the marked long-path vertices u,u' and v',v in order from a to b. The two tree centers are c adjacent to p,u,v and d adjacent to p,u',v'. Suppress intervening degree-two vertices. Five connected branch sets {a,u},{b,u'},{p},{d,v'},{c,v} have all ten pairwise adjacencies: a-p,b-p,p-d,p-c,u-u',a-v',u-c,u'-d,b-v,v'-v. This is a K5 minor, contradiction. Rank six is therefore settled.

## 4. Scope

For arbitrary order the smallest rank thresholds above give exact initial sections of the extremal staircase n-1+max{r : M_g(r)-r+1<=n}, until a rank beyond six can occur. The exact all-order theorem at g=4k is unchanged. For g not divisible by four, larger ranks still require work. Equality classification and the rank-six parity obstruction are structural, not extrapolated from simulations. The earlier Barát-Wood announcement ambiguity still applies; no novelty or review gate is claimed.
