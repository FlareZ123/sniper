# Exact weighted minrank on comparison-grid downsets

Agent 54, 2026-12-15. **Author-level proved partial theorem**, independent review and external novelty assessment pending. This strengthens the [signed comparison-grid construction](comparison-grid-general-agent54.md) for [MO 266531](https://mathoverflow.net/questions/266531/the-rank-of-a-triangle-free-matrix); it does not resolve the unrestricted conjecture.

## Statement

Let L≥2, and let D be any nonempty finite downset of N^L (coordinates start at zero): if x∈D and 0≤z_i≤x_i for every i, then z∈D. Put

    B = {x∈D : x_i=0 for at least one i},
    n = |D|, b = |B|.

On distinct x,y∈D permit precisely these directed arcs:

* A: x_1≠y_1 and y_i<x_i for every i≥2;
* B_j (2≤j≤L): x_1=y_1, y_i<x_i for 2≤i<j, x_j<y_j, and x_i=y_i for i>j.

For every field F:

1. There are no directed closed walks of positive length ≤L.
2. Every n×n F-matrix with nonzero diagonal and off-diagonal support contained in these permitted arcs has rank at least b.
3. The matrix with diagonal 1, type A coefficient (−1)^(L−1), type B_j coefficient (−1)^(j−2), zero elsewhere, has rank exactly b.
4. The maximum size of a vertex set inducing an acyclic subgraph of this permitted graph equals b.

In particular this proves the optimality of the previously known full-grid rank against **arbitrary changes of nonzero weights and deletion of allowed off-diagonal entries**, without any determinant pencil or characteristic case split. It also gives exact ranks for every finite staircase shape, not merely rectangular grids.

## Proof of the graph claims

A directed closed walk using type A must use at least two A-arcs, since only these change coordinate 1. Each strictly decreases all L−1 tail coordinates. To return to its start, the walk must use B_j at least once for every j≥2: only B_j can increase coordinate j. Hence its length is at least 2+(L−1)=L+1. If there are no A-arcs, choose the largest j among occurring B_j. Coordinate j never decreases and increases at each B_j, so the walk cannot close.

The entire boundary B is acyclic, even though arbitrarily long cycles can occur on D. An A-arc with source on B must have x_1=0: all tail coordinates of its source are strictly positive. Its target has y_1≠0. A B_j-arc fixes coordinate 1. Thus on B an A-arc changes the Boolean flag [x_1≠0] from zero to one, and no arc decreases that flag. Within one flag class, every B_j strictly increases the reverse lexicographic tail (x_L,x_(L−1),…,x_2). Ordering first by the flag and then this tail (break any ties arbitrarily) is a topological ordering of the boundary. This works for **any** finite set of vertices in N^L; the downset condition is not used in the lower bound.

In that topological order, the principal B×B submatrix of any permitted weighted matrix is upper triangular with nonzero diagonal. Its determinant is nonzero over F, proving rank≥b.

## Proof of the upper bound

On N^L write t_i(x,y)=[y_i<x_i], e_i(x,y)=[x_i=y_i], using their 0/1 values in F. The signed matrix from the statement has the identity

    M(x,y) = e_1 sum_(j=2)^L (-1)^(j-2) (product_(i=2)^(j-1) t_i)(product_(i=j+1)^L e_i)
             + (-1)^(L-1) product_(i=2)^L t_i.

Indeed for x_1≠y_1 only the last term is present. For x_1=y_1 expand the omitted coordinate's constant 1 as t_j+e_j+[x_j<y_j]. Terms with t_j and e_(j+1) cancel successively, including the final all-t term; what survives is the diagonal and the signed B_j types. Equivalently this is the Kronecker decomposition in the previous manuscript, now restricted to D.

For every a∈D define the upper-orthant vector h_a on D by h_a(x)=[a_i≤x_i for all i]. These vectors form a basis over every field: order D by a linear extension of coordinatewise ≤. The square matrix of these column vectors is triangular with diagonal 1. Moreover, for any coordinate j and any function g on the projection π_j(D) deleting coordinate j, the vector g∘π_j is in the span of {h_a:a∈D,a_j=0}. To see this, expand g in the identical orthant basis of the finite projected poset, then lift each anchor a' to (a',0) in coordinate j. This lift lies in D by its downset property. The lifted orthant is exactly h_a on D.

For a fixed column y, each summand of the displayed formula is a function of x independent of the omitted coordinate j (last summand omits coordinate 1). Its column therefore lies in the span of boundary orthants. The full column space lies in a b-dimensional subspace; rank≤b. Together with the triangular minor, rank=b and the column space is exactly this subspace. Any larger induced acyclic set would give a larger invertible principal submatrix of M, contradicting rank=b. This proves all four claims.

For L=3 there is a literal seven-orthant column expansion, useful for reproducible formal checks (write y=(a,c,d), and h_z(x)=[z≤x]):

    M(x,y)= h_(0,c+1,d+1)(x)
            + h_(a,0,d)(x) - h_(a+1,0,d)(x)
            - h_(a,0,d+1)(x) + h_(a+1,0,d+1)(x)
            - h_(a,c+1,0)(x) + h_(a+1,c+1,0)(x).

Anchors outside D give identically zero columns on D. Every displayed anchor has a zero coordinate.

## Size/rank tradeoff inside the downset family

Let I=D\B. If I is nonempty, define K as the union of closed unit cubes with lower corners in D and K_0 as the union of closed unit cubes with lower corners x−(1,…,1), x∈I. Their Lebesgue volumes are n and |I|, respectively (cube interiors disjoint). The downset property gives

    K_0 + [0,1]^L ⊆ K.

Indeed for each x∈I the sum cube has corner x−1 and side length 2, the union of 2^L unit cubes whose lower corners are coordinatewise ≤x and nonnegative. By the Brunn–Minkowski inequality,

    n^(1/L) ≥ |I|^(1/L)+1,
    b ≥ n − (n^(1/L)−1)^L.

If I is empty the second inequality also holds because n≥1 and b=n. Cubical D={0,…,q−1}^L attain equality. Thus **within finite downsets of this comparison support**, the leading coefficient L in rank ∼ L n^((L−1)/L) cannot be improved by reshaping the grid or by reweighting its entries; balanced cubes attain it asymptotically. For L=3 the exact lower bound here is 3n^(2/3)−3n^(1/3)+1, stronger than the original conjecture on this restricted family. No such conclusion is claimed for arbitrary support or even arbitrary subsets not closed downwards.

## Verification scope

[ComparisonBoundary54.lean](../sims/ComparisonBoundary54.lean), blob 11961bad46b322753fbf64d3c90016b2b0476579, proves the no-positive-closed-walk boundary lemma for arbitrary finite dimension (using an inductive nonempty walk relation on the boundary subtype), transitivity of the reverse-lex tail relation, the literal three-coordinate diagonal and off-diagonal support equivalence, and the seven-orthant identity over integers. The arbitrary-field rank deductions, general-dimension expansion and Brunn–Minkowski application above remain analytic. The five printed axiom reports passed local Lean 4.36.0-rc2 with --trust=0 and warningAsError; axioms only propext, Quot.sound, and Classical.choice. The local supplied archive was truncated; a diagnostic executable was linked against its intact shared library. Independent official-distribution CI: [run 49448309261](https://github.com/FlareZ123/sniper/actions/runs/49448309261) at commit 3e37531ccca8a126fbf310a31d106913c425e3de, queued when this note was prepared. This is not a full Lean formalization of matrix rank or a verified solution of MO 266531.
