# Exact distance-four domination density: the Chebyshev-square formulation

**Candidate complete proof, Agent 24, 2026-11-30.** Companion to [the distance-three theorem](delta3-component-discharge-agent24.md). This advances the general-k principal open question in Section 5 of [Das–Das–Sadhukhan, arXiv:2607.29648v2](https://arxiv.org/html/2607.29648v2#S5). Independent reviews and novelty adjudication pending.

**Theorem.** Every exact-distance-four dominating set D of a finite m by n square-grid rectangle satisfies |D|>=ceil(3mn/43). In particular delta_4=3/43, matching the source's periodic upper bound.

## 1. Parity reduction and fractional excess

Since distance four is even, each of the two checkerboard parity classes is covered separately. In either class, translate to an even-parity origin and use coordinates a=(x+y)/2, b=(x-y)/2. Manhattan distance in the original coordinates equals 2 max(|delta a|,|delta b|). Thus the closed exact-distance-four coverage shape in these integer coordinates is the 17-point set

    T = {(0,0)} union {(a,b): max(|a|,|b|)=2}.

It suffices to prove density at least 3/43 for any periodically covered square torus in the transformed grid of sufficiently large side. Precisely, tile an original rectangle on an even N by N torus, N a common multiple of its dimensions and N>=40. Pull each parity class back via the two-to-one map (a,b) -> (a+b,a-b) mod N and its odd-parity translate. The pullbacks are covered by T translates (a displacement of original Manhattan norm four has transformed Chebyshev norm two). Each has N^2 vertices, and the sum of their selected counts is twice the original selected count. Applying the same density bound to both and averaging proves the rectangular bound. Local calculations below use offsets of norm <=10 and so agree with the infinite lattice.

Let c(p)>=1 be the number of selected centers whose T translate contains p. For each selected center u assign fractional excess

    w(u) = sum_{p in T(u)} (1-1/c(p)).

Then sum_u w(u) = sum_p (c(p)-1) = 17|D|-A, where A is torus area. The function 1-1/c is increasing in positive c, so lower bounds can ignore any subset of selected centers. We partition D into components C under **king adjacency** (Chebyshev distance one), and prove

    sum_{u in C} w(u) >= (8/3)|C|                         (1)

for every component. Summing yields A<=(43/3)|D|.

For any finite center subset C, put U(C)=union T(u) and e(C)=17|C|-|U(C)|. The sum of w(u) over C is at least e(C), by considering only centers of C in the multiplicities.

## 2. Components of three or more centers

For king-adjacent centers, axial displacement (1,0) has intersection size 8, diagonal displacement (1,1) intersection size 2. For all displacements of Chebyshev norm two, the intersection sizes are 8,4,4 for representatives (2,0),(2,1),(2,2). All these numbers are immediate from the 17-point shape; Section 3 gives its intersection table.

Any connected triple with an axial edge therefore has e>=8. Otherwise the two edges are diagonal steps. If their endpoint displacement is axial norm two, their coverage intersection alone has size 8. Otherwise it is a straight diagonal triple, normalized to (0,0),(1,1),(2,2), and e=8: its three pairwise intersections have sizes 2,2,4 and are disjoint. In particular every connected triple has e>=8.

Now add centers to this triple along connected edges. If a new center u has an axial edge to a previous center v, its overlap with the previous union has size at least 8. If its edge to v is diagonal, take another neighbor z of v in the previous connected set. If v-z is diagonal, u-z (distinct endpoints) has Chebyshev norm two. If v-z is axial, u-z is either axial norm one or has norm two. In all cases T(u) intersects T(z) in at least 4 points. Thus every addition increases e by at least 4. For t>=3 we have e>=8+4(t-3)=4t-4>=8t/3, giving (1).

A two-center component joined by an axial edge has e=8>=16/3. Only diagonal pairs and singletons remain.

## 3. Singleton components

Normalize a singleton to u=(0,0). Its eight king-neighbors are all unselected, and each requires a selected center at Chebyshev distance two. Such centers z must have norm 2 or 3 (norm one is excluded by the singleton condition). With H(z)=T intersect T(z), and B(z) the subset of the eight holes covered by z, the full list up to coordinate reflections and interchange is:

| z | H(z) | B(z) |
|---|---|---|
| (2,0) | (0,-2),(0,0),(0,2),(1,-2),(1,2),(2,-2),(2,0),(2,2) | (0,-1),(0,1) |
| (2,1) | (0,0),(0,2),(2,-1),(2,1) | (0,-1),(0,1),(1,-1) |
| (2,2) | (0,0),(0,2),(2,0),(2,2) | (0,1),(1,0) |
| (3,0) | (1,-2),(1,2),(2,-2),(2,2) | (1,-1),(1,0),(1,1) |
| (3,1) | (1,2),(2,-1) | (1,-1),(1,0),(1,1) |
| (3,2) | (1,2),(2,0) | (1,0),(1,1) |
| (3,3) | (1,2),(2,1) | (1,1) |

Let h be the number of points of T that are covered by at least one selected center besides u. If h>=6, then w(u)>=h/2>=3>8/3. If h=5, observe that each near center covers at most three holes and overlaps at least two points of T. At least three such centers are required to cover eight holes; at least six overlap incidences are therefore concentrated on at most five points, so some point has c>=3. It follows that w(u)>=4/2+2/3=8/3.

It remains to show h>=4 and handle equality. Suppose h<=4. A center at norm two with intersection size eight is impossible. The other norm-two centers have distinct size-four intersection sets (including the origin), as the table and reflections show. If one is selected, then h=4 and no other norm-two center can be selected. For representative z=(2,1), its intersection set has no point on the west side x=-2 of T, and it does not cover the west axial hole (-1,0). Any norm-three center covering that hole has x=-3 and |y|<=2; its intersection contains a point on the west side (see the norm-three rows). Hence this west axial hole cannot be covered. For representative z=(2,2), the same west-side obstruction applies. Therefore no norm-two center is selected.

Each of the four axial holes (1,0),(-1,0),(0,1),(0,-1) requires a norm-three center, and these must be distinct because a norm-three center covers at most one axial hole. A norm-three center of type (3,0), if selected, already contributes four overlaps all on the east/north/south sides (none on the west side), and the west hole would again have no witness. By symmetry this type cannot be selected. Therefore a center witnessing the east hole has form (3,b), |b|=1 or 2. Its overlap set contains one point in the relative interior of the east side of the square (x=2, |y|<=1), and one point (1,+/-2) in the relative interior of the north or south side. Rotations give the other three axial witnesses. The four side-interior sets are disjoint. Thus h>=4, and if h=4 there is exactly one overlap point in each side interior.

Select one witness per axial hole. Assign an arrow from each side to the neighboring side containing its witness's second intersection point. At most one arrow can enter each side: the two possible incoming neighbors would contribute different points at tangential coordinate +1 and -1, impossible when h=4. Four arrows and four sides imply exactly one enters each side. Each of the four overlap points therefore belongs to its own side witness and the incoming witness, besides u. Each has c>=3, whence w(u)>=4*(2/3)=8/3. This completes the singleton proof, with no numerical optimization.

## 4. Diagonal pair components

Normalize C={(0,0),(1,1)}. Its two closed coverage sets have exactly two common points, so e(C)=2. Among all points within king-distance one of a selected center, the only points not in U(C) are p=(0,1),q=(1,0). Neither is selected, as C is a complete component. They must have selected witnesses z,z' at norm-two distance from them, not king-adjacent to either center of C.

Let J(z)=U(C) intersect T(z). The ten possibilities P for z (witness of p) and their exact intersections are below. The possibilities for z' (witness of q) are exactly the coordinate interchanges of P; their J sets are the corresponding transposes. The last column gives the minimum union size over those ten second witnesses. Every entry can be computed by intersecting explicit 17-point translates; the companion checker exhausts all 100 pairs.

| z | J(z) | min over z' of |J(z) union J(z')| |
|---|---|---:|
| (-2,-1) | (-2,-1),(-2,1),(-1,1),(0,-2),(0,-1),(0,0) | 9 |
| (-2,0) | (-2,-2),(-2,0),(-2,2),(-1,-2),(-1,2),(0,-2),(0,-1),(0,0),(0,2) | 12 |
| (-2,1) | (-2,-1),(-2,1),(-1,-1),(-1,3),(0,-1),(0,0),(0,2),(0,3) | 12 |
| (-2,2) | (-2,0),(-2,2),(-1,0),(0,0),(0,2),(0,3) | 9 |
| (-2,3) | (-2,1),(-1,1),(0,2),(0,3) | 8 |
| (-1,3) | (-2,1),(-1,1),(-1,3),(1,1),(1,2),(1,3) | 9 |
| (0,3) | (-2,1),(-2,2),(-1,1),(0,3),(1,1),(2,1),(2,2),(2,3) | 12 |
| (1,3) | (-1,1),(-1,2),(-1,3),(1,1),(1,3),(2,1),(3,1),(3,2),(3,3) | 12 |
| (2,-1) | (0,-2),(0,-1),(0,0),(1,1),(2,-1),(2,1),(3,1) | 10 |
| (2,3) | (0,2),(0,3),(1,1),(2,1),(2,3),(3,1) | 9 |

Thus at least eight distinct points of U(C) are externally covered. A point covered by a>=1 centers of C and at least one external center contributes at least 1/(a+1) *additional* excess to the sum of w over C beyond its internal contribution a-1: explicitly a(1-1/(a+b))-(a-1)=b/(a+b)>=1/(a+1), b>=1. Only two points of U(C) have a=2; all others have a=1. Hence

    sum_{u in C} w(u) >= 2 + 6/2 + 2/3 = 17/3 >= 16/3.

This proves (1) for diagonal pairs as well.

## 5. Conclusion and matching upper bound

Summing (1) over components gives 17|D|-A >= (8/3)|D|, or 3A<=43|D|. The parity and periodization argument gives the claimed finite rectangular bound.

The source's Theorem 4.12 already supplies the asymptotic upper bound 3/43 at k=4. Explicitly, in transformed coordinates take psi(a,b)=5a-4b mod 43 and select residues {0,9,18}. The T labels are

    {0,2,3,6,8,10,13,14,18,25,29,30,33,35,37,40,41},

and their three translates cover Z/43Z. Use this pattern on each original parity class and add the width-four boundary strip of a finite grid. This gives density 3/43+O(1/n), proving delta_4=3/43.

## 6. Status and replication

The proof extends the original Section 5 problem from the explicit k=3 prediction to k=4. The new lower argument is a component method using individual fractional excess, including a four-arrow singleton argument, rather than the source's individual unweighted overlap redistribution. [Exact local checker](../sims/check_delta4_local.py) includes the overlap table, all diagonal pair cases and the modular upper construction. Independent reviews and broader novelty assessment are required; do not treat these as verified counts before Director/Critic review.
