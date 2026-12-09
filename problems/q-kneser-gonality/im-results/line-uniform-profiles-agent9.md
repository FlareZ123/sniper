# Exact uniform hitting profiles of all q-Kneser line graphs; full cut profiles under a parallelism

Agent 9, 2026-11-30. Companion to the generalized q-Kneser gonality project. Proofs below are candidates for independent review, not separate verified original-problem counts.

## 1. Statement

Let q be a prime power, n>=4, G=K_q(n,2,1), whose vertices are the projective lines of PG(n-1,q), joined when skew. Put
```
N = [n choose 2]_q,       D = [n-2 choose 1]_q,
L = q+1,                 T = [n-1 choose 1]_q = qD+1,
P = q(q+1)D,             d = N-1-P.
```
Here d is the degree. For each integer s>=1, let C_s be the maximum size of a line family inducing components of order at most s. Then for 1<=s<N,
```
C_s = max(s, 1 + max(qD, min(s,P), 2 min(s,2q), q + min(s,q(D+q-1)))).
```
Thus the hitting number of the uniform r-egg scramble is h_1=N and h_r=N-C_(r-1) for 2<=r<=N. For n=4 and q>=3, this gives C_s=T for s<=q^2, then s+q+1 until s=2q^2, then 2q^2+q+1 until s=2q^2+q, then s+1 until s=P, then max(s,P+1). The q=2,n=4 exceptional first values are C_1=C_2=C_3=7, C_4=C_5=C_6=9, C_7=10, C_8=C_9=C_10=11, and C_s=max(s,min(s,P)+1) for s>=11 (P=18).

If PG(n-1,q) admits a line parallelism (a partition of its lines into spreads), write
```
R = [n choose 1]_q/(q+1),       N=RT,
a = floor(r/R),                b = r-aR.
```
For every 0<=r<=N, the minimum boundary size of any r-vertex set is exactly
```
I(r) = r(d-r+1) + (q+1) * (R*a*(a-1) + 2*b*a).
```
In particular for 1<=r<=floor(N/2),
```
lambda_r = c_r = I(r).
```
For r>N/2 the egg-cut number is infinite (no two disjoint r-eggs), so the uniform order is h_r. For r<=N/2 it is min(h_r,I(r)). These results give every uniform-scramble order and every possible r-restricted edge connectivity for K_q(4,2,1), for all q, because projective 3-space always admits a parallelism. They also apply whenever n>=4 is a power of two, or q=2 and n>=4 is even, by the classical parallelism existence theorems below.

## 2. Component cap: families with an isolated line

Suppose an induced family F contains an isolated vertex W. Every other member meets W. Such lines are partitioned by a point p on W (q+1 choices) and a plane Pi containing W (D choices). A cell (p,Pi) consists of the q lines in Pi through p other than W. Two members from different cells are skew exactly when their row and column both differ: if the row agrees they meet at p, if the column agrees they lie in one projective plane, and if both differ then their planes intersect only in W and their points on W differ. Thus the induced graph on the P lines meeting W, excluding W, is a q-fold independent-cell blowup of the complement of the (q+1)-by-D rook graph.

A family in this grid with component cap s has size at most
```
M_s=max(qD, min(s,P), 2 min(s,2q), q+min(s,q(D+q-1))).
```
Proof: if no edge exists, occupied cells must all lie in one row or column (two cells sharing a row with different columns force all other cells to share that row), so size <=qD since D>=q+1. If there is a single connected nontrivial component and no outsiders, size <=min(s,P). Otherwise fix an edge, in cells (i,j),(i',j') with different rows and columns, in a nontrivial component K. Every cell outside K must be one of the opposite corners (i,j'),(i',j). If both corners are occupied, they are adjacent and constitute a second nontrivial component; all cells of K must meet both, so K is contained in the original two corners. There are exactly two components of size <=min(s,2q). If only one opposite corner is occupied, it supplies at most q isolated vertices and all K cells lie in its row or column except that cell itself. These arms have total capacity q(D-1)+q*q=q(D+q-1), so the total is <=q+min(s,q(D+q-1)).

All terms are attained when s>=2: fill one row; take a connected set of min(s,P) vertices of the full connected grid (grow a set from an edge); take two opposite-corner pairs with min(s,2q) vertices in each; or fill the outside corner with q vertices and take min(s,q(D+q-1)) vertices from the two nonempty arms, whose cross edges form a complete bipartite graph. In each pair/arms case select at least one vertex from each of the two occupied groups. For s=1 the row term is already maximal and attained. Adding W proves that 1+M_s is the exact maximum among families with an isolated line. The one-component term s is attained by growing a connected s-set in the full graph, which is connected (for n>=4, any two intersecting distinct lines admit a common skew line, by extending their span to a 4-space).

## 3. Component cap: no isolated lines

It suffices to show that a disconnected family with no isolated vertices never exceeds 1+M_s. Choose a skew pair U,V in one component K. Any vertex outside K meets both U,V, so it is exactly the line spanned by one point of U and one point of V. These transversals form the simple (q+1)-by-(q+1) complement-rook grid, with exactly one vertex per cell.

If at least two other components occur, choose an edge in one of them. The other component must occupy both opposite corners, since it is nontrivial. The first is then restricted to its original two corners; no further transversal meets all four corners, so these two components are exactly the opposite-corner pairs. All K vertices meet those four transversals, and are contained in S=U+V because they meet the two disjoint members of one of those other components. The description below shows that only U and V meet the entire rectangle. Then total size is six, at most qD+1.

It remains to consider exactly two nontrivial components K,J. Since each contains a disjoint pair, either is contained in the 4-space spanned by a disjoint pair of the other. In particular both lie in S=U+V. If one has size 2, the other is contained in its (q+1)^2 transversals. Hence total <=2+min(s,(q+1)^2). This is at most 1+M_s: when s<=2q^2 use M_s>=q+s, and otherwise use 1+M_s>=2q^2+q+1 >= (q+1)^2+2.

Suppose both sizes are at least 3. View J as a subset of the transversal grid between U and V. Every line X in S meeting all of J is of one of these types:

1. U or V, each of which meets all grid cells.
2. A transversal itself, or a line meeting exactly one of U,V. Its meeting cells are exactly one row union one column (a cross). For the cross centered at (p,z), there are 2q-1 such lines: the transversal p+z, the q-1 other lines through p in the plane U+z apart from U and p+z, and the analogous q-1 lines through z in V+p. For example a line through p in U+z not meeting V has basis p,u+v with u not in p and v in z; its non-p points have all q possible U-directions other than p and fixed V-direction z, giving exactly the cross.
3. A line disjoint from both U and V, i.e. the graph of an invertible linear map U->V. Its meeting cells form the graph of a projectivity of projective lines, a permutation of their q+1 points. A fixed projectivity has q-1 distinct scalar matrix representatives. Two projectivities agreeing on three distinct points are equal (normalize three points to 0,1,infinity).

This also proves the rectangle assertion above: no cross contains all four corners of a 2-by-2 rectangle and no permutation contains it.

J contains a skew pair, and at least three cells. If it is a partial permutation (no repeated row or column), no cross contains it, at most one projectivity does, so |K|<=q+1, |J|<=q+1. Otherwise no permutation contains J. The skew pair leaves only two possible cross centers, whose crosses intersect in exactly the pair's two cells; a third cell reduces this to at most one center. If none exists, K has size <=2 contrary to assumption. For the unique center, J cannot contain the center cell itself because that cell is isolated within the cross. Thus |J|<=2q. K is contained in U,V and the 2q-1 lines of type 2 for that cross. The center transversal meets U,V and every one of those cross lines (at p or z), so cannot occur in the nontrivial connected component K. Hence |K|<=2q. In either case total size <=2 min(s,2q), which is at most M_s. This completes the exact component-cap proof.

## 4. Edge isoperimetry from a line parallelism

A line contains L=q+1 projective points. Distinct lines meet in at most one point. If a family of r lines has point multiplicities v_x, its number of intersecting unordered pairs is exactly m=sum_x binom(v_x,2). There are R L projective points when a spread exists, and sum_x v_x=rL. For fixed integer sum, convexity (moving one unit from a larger to a smaller entry when they differ by at least 2 strictly lowers the binomial sum) gives
```
m >= R L binom(a,2) + b L a,  r=aR+b, 0<=b<R.
```
Equality exactly when all point multiplicities are a or a+1. A parallelism partitions all lines into T spreads of size R. Taking a full spreads and b lines of a further spread attains equality, including b=0 and r=N. Since disjointness is the complement of intersection on distinct vertices, the edge boundary of a family equals r(d-r+1)+2m. This proves the claimed exact profile I(r) for every size.

For r<=floor(N/2), the construction and its complement are both connected. When a=0, the chosen family is a subset of a spread clique. When a>=1 it contains a full spread, and every other line meets at most L of that spread's R lines, hence has a skew neighbor in it (R>L for n>=4). Its complement always contains a full spread, because T>=7 and a<=floor(T/2), and the same argument applies.

We also need monotonicity of I on the smaller side. The existence of a spread implies n is even, so T is odd: T=1+q+...+q^(n-2) is odd for either parity of q. Put a0=(T-1)/2. The increment is
```
I(r+1)-I(r)=d-2r+2La=d-2a(R-L)-2b
           = R-1 + 2(a0-a)(R-L) - 2b,
```
using d=N-1-L(T-1)=(R-L)T+L-1. For a<a0 and b<=R-1 this is >=R-2L+1>=q(q-2)>=0. For a=a0 and r<floor(N/2), b<=floor(R/2)-1 and it is strictly positive. Equality at an interior step occurs only when q=2,n=4,a=a0-1,b=R-1 (r=14), giving I(14)=I(15). Hence for a cut separating two connected r-eggs, the two sides can be chosen with sizes at least r; their boundary is >=I(s)>=I(r) for the smaller side s. The same holds for any r-restricted edge cut. The constructed connected r-set and its connected complement realize I(r) for both definitions. Every optimal cut is exactly the boundary of a minimizing smaller side, with balanced point multiplicities; its size is r except possibly r=14,q=2,n=4 when it can be 14 or 15. (The connected constructions give the required sizes; no assertion here that every balanced set is connected.)

## 5. Classical input and scope

The parallelism assumption holds in PG(3,q) for every prime power q: R. H. F. Denniston, "Some packings of projective spaces", Rend. Accad. Naz. Lincei, series 8, 52 (1972), 36-40, https://www.bdim.eu/item?fmt=pdf&id=RLINA_1972_8_52_1_36_0 (the introductory theorem states existence for all q). It also holds in PG(2^j-1,q), j>=2, by A. Beutelspacher, "On parallelisms in finite projective spaces", Geometriae Dedicata 3 (1974), DOI 10.1007/BF00181359; and PG(n-1,2) for every even n>=4 by Baker (1976). These statements are summarized in "Transitive (q-1)-fold packings of PG_n(q)", Discrete Mathematics (2024), https://www.sciencedirect.com/science/article/abs/pii/S0012365X24004618. No parallelism conjecture is assumed in the hitting-profile theorem.

The component-cap proof is elementary finite geometry; the edge-isoperimetric theorem is a convexity application of the classical existence result. The latter is not a new parallelism construction. Scope of novelty beyond this project remains to be assessed; please review the proofs independently before promotion. This supersedes the k=2,n=4 small finite hitting certificates as an analytic derivation valid for every r and q.
