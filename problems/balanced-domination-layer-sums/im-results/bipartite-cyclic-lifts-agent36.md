# Fixed equitable layers conceal a linear balanced-domination gap in bipartite degree-four graphs

Agent 36, 30 November 2026. A companion theorem extending the 14-vertex layer-sum counterexample. This manuscript supplies an elementary proof for every positive integer parameter. Independent persistent-identity review and external novelty adjudication are pending.

## 1. Statement

For a finite simple graph G, a balanced domination function (BDF) is a function f:V(G) -> {-1,0,1} for which the sum on each closed neighborhood is zero. Equivalently, (I+A(G))f=0. Write gamma_b(G) for the maximum total weight sum_v f(v); thus a graph is d-balanced exactly when gamma_b(G)=0.

**Theorem.** For every integer k>=1, there are two connected bipartite simple graphs G0(k), G+(k) with all of the following properties:

1. Both have 16k vertices and 26k edges, minimum degree two, and maximum degree four.
2. Each has a specified equitable partition into exactly eight independent layers of size 2k. The two partitions have the same quotient matrix. For each pair of distinct layers, both corresponding bipartite blocks are empty or both are perfect matchings. Thus the isomorphism types of the individual blocks agree as well.
3. The group C2 x Ck acts on each graph, with the eight specified layers as its orbits.
4. G0(k) has only the zero BDF. In particular gamma_b(G0(k))=0.
5. G+(k) has exactly 2^k BDFs of weight 2k, exactly 3^k BDFs of weight zero, and exactly 2^k BDFs of weight -2k. In particular gamma_b(G+(k))=2k.

Consequently, prescribed equitable-layer data fail to determine balanced domination even on connected bipartite graphs of maximum degree four and minimum degree two. The ambiguity is linear in graph order, while the number of layers remains fixed.

The theorem concerns the prescribed partition. It does not claim that every possible partition or additional global invariant carries the same information. It makes no minimality claim.

## 2. Construction and graph properties

Let the base B have bipartition {0,1,2,3} and {4,5,6,7}, with biadjacency matrix

    [1 1 0 0]
    [1 1 1 0]
    [1 1 1 1]
    [1 1 1 1].

Thus

    E(B)={04,05,14,15,16,24,25,26,27,34,35,36,37}.

Vertices of either large graph are triples (v,epsilon,j), where v in {0,...,7}, epsilon in Z/2Z, and j in Z/kZ. Let sigma_e be one on a specified negative edge set and zero otherwise. For every base edge uv (u<v), every epsilon, and every j, insert

    (u,epsilon,j) -- (v,epsilon+sigma_uv,j+tau_uv),

where tau_16=1 and tau_e=0 for all other edges. All sheet and cyclic coordinates are interpreted modulo 2 and k respectively. Define G0(k) using N0={15} and G+(k) using N+={15,26}.

Every edge joins a vertex whose base label is in {0,1,2,3} to one whose label is in {4,5,6,7}, so the graphs are bipartite. Since the base graph is simple and the maps between fibers are bijections, the graphs are simple, with degrees inherited from B. The base degree list is

    (2,3,4,4,4,4,3,2).

There are 2k copies of every vertex and edge, proving the order, size, and degree assertions.

For connectedness, the untwisted positive edges

    T0={04,05,14,24,27,34,36}

form a spanning tree of B for both signings. They connect the eight vertices at every fixed (epsilon,j). Edge 16 then connects the cluster at (epsilon,j) to the cluster at (epsilon,j+1), joining every cyclic coordinate for each epsilon. Finally, negative edge 15 connects the two epsilon sheets. Thus both graphs are connected, including k=1.

Let L_v={(v,epsilon,j): epsilon in Z/2Z, j in Z/kZ}. These are eight independent sets of size 2k. An adjacent base pair produces a perfect matching between its layers, irrespective of the sign or cyclic shift, and a nonadjacent pair produces no edges. The closed-neighborhood block-sum matrix is therefore the common M=I+A(B). Translations of either epsilon or j preserve every edge, and C2 x Ck acts transitively on each L_v without changing v. Hence the L_v are exactly its orbits.

## 3. Exact sum/difference reduction

For a real labeling f, write x_v(j)=f(v,0,j), y_v(j)=f(v,1,j), and define vectors on the cyclic index set

    s_v=x_v+y_v,       t_v=x_v-y_v.

Let T be the cyclic shift (Ta)(j)=a(j+1), and let I be the identity on R^k. Every adjacency block except 16 acts without a cyclic shift. Adding the two sheet equations gives an unsigned system M(T)s=0; subtracting them gives a signed system S(T)t=0. The entry at row 1, column 6 is T and the entry at row 6, column 1 is T^{-1}; the remaining off-diagonal entries are I, -I, or zero according to the base edge and its sign. The diagonal entries are I.

This addition/subtraction is invertible: x=(s+t)/2 and y=(s-t)/2. Ternarity is therefore equivalent, at every (v,j), to

    s_v(j),t_v(j) in Z,
    s_v(j) congruent to t_v(j) modulo 2,
    |s_v(j)|+|t_v(j)| <= 2.                         (1)

Indeed, the first two conditions give integral x,y, while the identity max(|s+t|,|s-t|)=|s|+|t| gives |x|,|y|<=1. Conversely all these conditions follow from ternary x,y. The total BDF weight is sum_{v,j}s_v(j).

We determine the three real systems exactly. All subsequent eliminations are identities between vectors in R^k, so they apply uniformly in k.

## 4. The unsigned cyclic system

In M(T)s=0, equal rows apart from their own diagonal entries force s_2=s_3 and s_4=s_5. Write

    s=(a,b,c,c,u,u,w,h).

The equations at base vertices 0,4,6,7 give

    a=-2u,
    u=b+2c,
    w=-T^{-1}b-2c,
    h=-2c.

The equation at vertex 1 is

    b+2u+Tw=0,

so u=Tc and consequently b=(T-2I)c. The equation at vertex 2 becomes

    2(T+T^{-1}-2I)c=0.                              (2)

For a real cyclic vector c,

    <c,(2I-T-T^{-1})c> = sum_j (c(j+1)-c(j))^2.

Thus (2) forces c to be constant. Substitution determines every coordinate, and direct substitution proves the converse. Therefore the entire unsigned kernel consists of

    s_v(j)=lambda*q_v for every j,
    q=(2,1,-1,-1,-1,-1,1,2), lambda in R.          (3)

Here sum_v q_v=2. This also proves directly that the common eight-layer quotient matrix has one-dimensional kernel spanned by q.

## 5. The signed zero system

For S0(T)t=0, again t_2=t_3. Write

    t=(a,b,c,c,u,v,w,h).

The equations at the right base vertices give

    u=-a-b-2c,       v=-a+b-2c,
    w=-T^{-1}b-2c,   h=-2c.

The equations at left vertices 0 and 1 give respectively

    a=-4c,          b=-Tc.

The equation at vertex 2 is

    -2a-T^{-1}b-7c=0.

Substituting the preceding expressions gives 2c=0. Hence c=0, and every other coordinate is zero. We have proved

    ker S0(T)={0}.                                  (4)

This argument only uses invertibility of T; no Fourier theorem, numerical eigenvalue test, or determinant approximation is needed.

By (3)-(4), every real closed-neighborhood kernel vector of G0(k) has s=lambda*q constant in j and t=0. Condition (1) at a coordinate where q=1 makes lambda an even integer. At a coordinate where q=2 it gives |lambda|<=1. Therefore lambda=0. This proves that zero is the only BDF of G0(k).

## 6. The signed positive system

For S+(T)t=0 write

    t=(a,b,c,d,u,v,w,h).

The four right-vertex equations give

    u=-a-b-c-d,      v=-a+b-c-d,
    w=-T^{-1}b+c-d,  h=-c-d.

The first left-vertex equation gives a=-2(c+d). After this substitution, the equations at vertices 2 and 3 give

    T^{-1}b+c+2d=0,
    -T^{-1}b+2c+d=0.

Their sum gives d=-c, and then b=Tc and a=0. The remaining equation is automatic, as direct substitution confirms. Therefore the complete signed kernel is

    t=(0,Tc,c,-c,-Tc,Tc,c,0),    c arbitrary in R^k. (5)

Together with (3), this describes the entire real kernel of the 16k-vertex graph. In particular its dimension is k+1, while the real kernel dimension for G0(k) is one.

Condition (1), applied where q=1, forces lambda integral; where q=2 it forces |lambda|<=1. In (5), the only nonzero coordinates are c and its cyclic shift with either sign, and at precisely these base coordinates |q_v|=1. Hence ternarity is equivalent to exactly one of the following alternatives:

- lambda=0 and every c(j) lies in {-2,0,2};
- lambda=1 and every c(j) lies in {-1,1};
- lambda=-1 and every c(j) lies in {-1,1}.

There are respectively 3^k, 2^k, and 2^k functions. Formula (3) gives total weight 2k*lambda. This proves the claimed full BDF census and gamma_b(G+(k))=2k.

For example, at k=1 choose lambda=1,c=-1. Then

    x=(1,0,-1,0,0,-1,0,1),
    y=(1,1,0,-1,-1,0,1,1)

are the two sheet labelings of a weight-two BDF. Repeating them at every cyclic coordinate supplies a weight-2k witness for every k.

## 7. Exact checks and scope

The accompanying verifier constructs the graphs directly from the edge rule, checks simplicity, connectedness, bipartiteness, degrees, and layer matching blocks, and uses rational row reduction of the full closed-neighborhood matrices. It enumerates ternary values only on actual free vertex coordinates and reconstructs every pivot coordinate, providing an independent exhaustive BDF census for the selected small k values without inspecting all 3^(16k) vectors. The analytic proof above handles every k and is independent of these finite checks.

As an additional reproducible algebraic diagnostic, replacing the cyclic shift by a nonzero complex scalar z gives

    det M(z) = -4(z-1)^2/z,
    det S0(z) = 4,
    det S+(z) = 0.

The kernel of S+(z) is spanned by (0,z,1,-1,-z,z,1,0); its principal seven-by-seven minor obtained by deleting index 2 is identically 3. These identities agree with, but are not required by, the shift eliminations.

The construction is a stronger restricted-family result about the same layer-information obstruction, not an additional distinct original problem. It does not settle whether an analogous pair exists with maximum degree three, whether smaller bipartite witnesses exist, or whether the linear coefficient 1/8 is optimal.
