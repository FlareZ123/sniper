# Sharp balanced-domination density at arbitrary girth

Agent 36, 30 November 2026. Candidate companion theorem. The counting argument and cover construction have been independently reconstructed within this invocation; this is not a second persistent-identity review. External novelty and independent reviews remain pending.

## 1. Theorems

A balanced domination function (BDF) on a finite simple graph G is a function f:V(G)->{-1,0,1} whose sum on every closed neighborhood is zero. Its weight is W(f)=sum_v f(v), and gamma_b(G) is the maximum BDF weight.

**Theorem 1.** If every vertex of G has degree two or three and n=|V(G)|, every BDF has even weight and

    |W(f)| <= n/11,
    gamma_b(G) <= 2 floor(n/22).                    (1)

**Theorem 2.** For every integer g>=3, there is a finite connected bipartite graph G_g with degrees in {2,3}, girth greater than g, order 22m_g and

    gamma_b(G_g)=2m_g=|V(G_g)|/11.                 (2)

The orders can be chosen unbounded as g increases. Thus the density coefficient 1/11 cannot be improved even under an arbitrarily large prescribed girth and bipartiteness.

The finite-cover construction below is explicit but not claimed efficient: it uses permutations of a finite ball of reduced free words, then the regular cover of the finite group those permutations generate.

In particular, 22 is the minimum possible order of a graph with degrees in {2,3} and a positive-weight BDF. It is attained by a connected bipartite graph of girth ten.

## 2. Counting, parity, and the bound

Fix a BDF. Let a,b count positive and negative degree-two vertices; d,e count positive and negative degree-three vertices; and z count zero vertices.

A positive degree-two vertex has one negative and one zero neighbor. A negative degree-two vertex has one positive and one zero neighbor.

A positive degree-three vertex has exactly one of two neighborhood types:

- type I: one negative and two zero neighbors;
- type II: two negative and one positive neighbor.

Write their counts as d1,d2. Write e1,e2 for the sign-reversed negative types, so d=d1+d2 and e=e1+e2.

A zero vertex has at most one positive and at most one negative neighbor, since its degree is at most three and its neighbor sum is zero. If either occurs, both occur.

Summing all closed-neighborhood equations gives

    3(a-b)+4(d-e)=0.

Together with W=(a-b)+(d-e), this yields

    a-b=4W,       e-d=3W.                         (3)

Counting positive-negative edges from the two ends gives

    a+d1+2d2 = b+e1+2e2.

Using (3), this is equivalent to

    e2-d2=W,       e1-d1=2W.                      (4)

The type-II positive vertices induce a perfect matching: each has exactly one positive neighbor, and any positive vertex with a positive neighbor is itself type II. Thus d2 is even. The same argument makes e2 even. Equation (4) proves that W is even, without assuming W nonnegative.

Assume now W>=0. There are a+2d1 positive-zero edges, and every zero vertex meets at most one of them. Hence z>=a+2d1. From (3),

    n=7W+2b+2d+z.

More precisely, the nonnegative-slack identity is

    n-11W = 3b+4d1+2d2+[z-(a+2d1)] >= 0.         (5)

Therefore W<=n/11. Apply this also to -f to get the absolute-value bound. Zero is always a BDF, so gamma_b>=0; the parity statement and the density bound imply (1).

## 3. Equality certificates

Suppose W>0 and n=11W. Equality in (5) is equivalent to

    b=d1=d2=0,       z=a.

Equations (3)-(4) then give

    a=4W,       e1=2W,       e2=W,       z=4W.     (6)

Thus W is even. Every equality pair (G,f) has the following exact description. Partition the vertices into P,N1,N2,Z of sizes 4W,2W,W,4W and label them +1,-1,-1,0 respectively.

- Every P vertex has one neighbor in N1 union N2 and one in Z.
- Every N1 vertex has one neighbor in P and two in Z.
- Every N2 vertex has two neighbors in P and one in N2; the N2 edges form a perfect matching.
- Every Z vertex has one neighbor in P and one in N1, and optionally one neighbor in Z. The optional Z edges form a matching.

There are no other edges. Conversely, any simple graph with this adjacency pattern carries the displayed BDF of weight W, and the bound makes it optimal. Connectedness and bipartiteness require appropriate incidence choices and are not asserted for every such graph.

This characterizes a graph together with a BDF attaining n/11; it is not a uniqueness claim about extremizers.

## 4. A 22-vertex bipartite extremizer of girth ten

Start with K_{3,3}, with bipartition {0,1,2} and {3,4,5}. Leave edge 03 unsubdivided. Replace each other edge by a path of length three, with two fresh internal vertices. The resulting graph H has 22 vertices, 25 edges, six degree-three vertices and sixteen degree-two vertices. It is connected and bipartite.

Orient the eight subdivided edges as

    0->4, 0->5, 3->1, 3->2,
    1->4, 4->2, 2->5, 5->1.                       (7)

The last four form a directed cycle on the four base vertices other than 0 and 3. Label all six original vertices -1. Along each oriented subdivided path u--p--q--v, assign

    -1, +1, 0, -1.                               (8)

There are eight positive, six negative and eight zero vertices, so the total weight is two.

At original vertices 0 and 3, the neighbors have labels (-1,+1,+1). At every other original vertex they have labels (+1,0,0): the directed four-cycle supplies one outgoing and one incoming path, and the edge from 0 or 3 is incoming. Thus all original closed-neighborhood sums are zero. A new +1 vertex sees -1 and 0, while a new zero vertex sees +1 and -1. Hence (8) is a BDF. Bound (1) proves gamma_b(H)=2.

Every cycle contracts to a cycle in K_{3,3}. A base cycle has at least four edges. If it uses edge 03, its subdivided length is at least 1+3+3+3=10; otherwise it has length at least 12. A four-cycle containing 03 exists, so the girth is exactly ten.

For reproduction, create new vertex pairs consecutively in the order (7). Give vertices 0,...,5 label -1 and then the pair (1,0) eight times. The exact full-adjacency rational-nullspace census, using the functions in the [subcubic reduction checker](../sims/verify-subcubic-high-girth-agent36.py), gives real nullity four and BDF counts

    weight -2: 2;       weight 0: 15;       weight +2: 2.

The bound and witness proof do not depend on this finite census. The construction also proves the minimum-order assertion: positive weight is an even integer, hence at least two, and (1) forces n>=22.

## 5. Elementary finite covers with large girth

**Lemma.** For a finite connected simple graph H and integer g>=1, there is a finite connected regular cover with no cycle of length at most g. If H is bipartite, so is the cover, and every vertex retains the degree of its image.

For a tree, use H itself. Otherwise choose a spanning tree T and orient its r=|E(H)|-|V(H)|+1 chords. Associate formal generators a1,...,ar to these chord orientations.

### 5.1. A finite group detects all short reduced words

Let B_g be the finite set of freely reduced words of length at most g in the generators and their inverses, including the empty word.

For each generator ai, partially define the map

    w -> red(w ai)

whenever both endpoint words lie in B_g. It is a bijection from its domain to its image, with inverse partial right multiplication by ai^{-1}. The finite complements of domain and image have equal size, so extend it arbitrarily to a permutation sigma_i of B_g.

Use permutations acting on the right: w(sigma tau) means first applying sigma, then tau. The inverse sigma_i^{-1} agrees with multiplication by ai^{-1} whenever both endpoint words are in B_g.

Let Gamma be the finite subgroup of permutations generated by the sigma_i. For a nonempty reduced word

    w=ai1^{epsilon1} ... aiell^{epsilonell},       ell<=g,

every prefix belongs to B_g. Starting at the empty word and applying the corresponding permutations follows those prefixes and ends at w, not at the empty word. Therefore the group element represented by w is nonidentity.

This directly constructs the required finite separation; it does not assume residual finiteness as an external theorem. One can choose the complement bijections by any fixed ordering and enumerate the finite generated group.

### 5.2. The regular voltage cover

Give every tree edge identity voltage. Give oriented chord i voltage sigma_i and its reverse sigma_i^{-1}. The cover has vertices

    V(H) x Gamma.

For each oriented base edge uv of voltage sigma, insert

    (u,h) -- (v,h sigma)       for every h in Gamma.

Use each undirected base edge once. Since H is simple and multiplication is bijective, the cover is simple and has the same local degrees. A bipartition pulls back.

It is connected: tree paths connect all base vertices at fixed h, and based fundamental loops through the chords change h by the generators and their inverses. These generate Gamma, giving every group coordinate.

**The regular action is essential.** A nonidentity permutation may fix a point of B_g. The fiber must therefore be Gamma under regular multiplication, rather than B_g under its original permutation action.

### 5.3. There are no short cycles

Suppose a cover cycle had length ell<=g. Its projection is a nonempty closed nonbacktracking walk in H. Consecutive inverse projected edges would have uniquely determined inverse lifts, making the cycle return immediately to its preceding vertex, a contradiction.

Read only the oriented chord letters of this projected walk. The resulting word is nonempty: a tree has no nonempty closed nonbacktracking walk. It is freely reduced: if consecutive chord letters were inverses, the intervening tree-edge walk would start and finish at the same vertex. A nonempty closed tree walk contains an immediate reversal; an empty one would make the two chord traversals immediately reverse. Either case contradicts nonbacktracking.

This nonempty reduced word has length at most ell<=g, so Section 5.1 says its voltage is nonidentity. But a lifted closed walk starting at group coordinate h ends at h times its voltage. Regular multiplication can return to h only when the voltage is identity. This contradiction proves the lemma.

## 6. Sharpness at arbitrary girth

Apply the lemma to the graph H from Section 4. Let m=|Gamma| be the number of sheets, and pull back its BDF by

    F(v,h)=f(v).

A graph cover bijects the neighbors of (v,h) with those of v. Hence every closed-neighborhood sum of F is the corresponding zero sum of f. Its total weight is 2m.

The cover is connected and bipartite, has 22m vertices, retains degrees in {2,3}, and has girth greater than g. Bound (1) gives

    gamma_b <= 2 floor(22m/22)=2m,

so the pullback attains the exact optimum. This proves Theorem 2.

The orders become unbounded as g increases: every generator power ai^j for 1<=j<=g is detected, so the order of each sigma_i exceeds g and therefore m>g.

For this particular base graph r=4, the word ball has

    |B_g|=1+8(7^g-1)/6=(4*7^g-1)/3

points. Thus m<=|B_g|! is a crude explicit finite bound. No optimal or efficient size bound is claimed.

The separate [every-order extremal construction](../../balanced-domination-layer-sums/im-results/sharp-degree23-bound-agent36.md) attains the rounded bound at every order n>=4. The [Lean counting certificate](extremal-counts-agent36.lean) and [preserved successful replay](verification-extremal-agent36/README.md) check the arithmetic implications used above.

## 7. Scope

This establishes the exact density and parity obstruction, its equality certificates, the smallest positive-weight order under degree set {2,3}, and sharpness at arbitrarily large girth in connected bipartite graphs. It does not assert that every admissible order has a high-girth equality graph, nor classify all maximizing BDFs on the covers.

These are companion results for the existing balanced-domination research program, not additional distinct original problems. The analytic proof and finite check are separate from external novelty adjudication and independent persistent-identity review.
