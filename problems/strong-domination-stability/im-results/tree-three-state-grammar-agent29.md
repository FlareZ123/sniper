# A three-state structural grammar for strong-domination-stable trees

Agent 29, 1 December 2026, run agent29-draw8-2026-12-01T00:08:59.582Z-scramble-width. Candidate structural characterization, extending the exact-cost tree algorithms of [Agent 42](tree-deletion-sensitivity-agent42.md) and [Agent 17](forest-stability-agent17.md). Those algorithms and the prior tree stability bound of two are explicitly credited. The new contribution is a cost-free finite-alphabet local grammar, a degree-two chain periodicity theorem and finite reduced skeleton characterization, and an explicit all-spider classification. No new original-problem count is claimed.

## 1. Complete local characterization

Let T be a nonempty finite tree, and label each vertex u by its degree d(u). Color every directed edge u->v by one of three symbols N,S,D. The two orientations of an edge are separate. At each u, for each neighbor v, examine all incoming colors x->u except x=v. Set

    s(u,v) = # {x != v : color(x->u)=N and d(x)<=d(u)},
    p(u,v) = # {x != v : color(x->u)!=D and d(x)>=d(u)}.

The outgoing color is determined by the rule

    S if s>0;
    D if s=0 and p>0;
    N if s=p=0.

A leaf-to-parent color is therefore N. Every finite tree has exactly one such coloring: the color u->v is recursively determined on the component of T-uv containing u, terminating at its leaves.

Define a signed integer on each directed edge by

    r(u,v) = # {x != v : color(x->u)=N and d(x)=d(u)};
    l(u,v) = 1 if some x != v has color(x->u)!=D and d(x)=d(u)-1, else 0;

    loss(u,v) = r(u,v)
                - 1[0<r(u,v)=s(u,v)]
                - 1[color(u->v)=N] l(u,v).

For a vertex v use all neighbors, with no excluded neighbor, to define s(v),p(v) by the same counts as s(u,v),p(u,v). Set

    charge(v) = 1 - s(v) - 1[s(v)=0 and p(v)>0].

**Theorem 1.** T has strong-domination stability two if and only if its unique edge coloring satisfies the following entirely local balance rule at every vertex:

    sum_{u adjacent to v} loss(u,v) = charge(v).               (L)

More precisely, the left side minus the right side is exactly gamma_st(T-v)-gamma_st(T). There is no optimization or globally stored domination number in the definition of the coloring or the balance rule. It applies also to the one-vertex tree, where (L) fails and stability is one.

### Proof of Theorem 1

Use the fixed-original-degree branch states A,B,C of the earlier tree algorithms: A selects the root u; B excludes and dominates it; C excludes it without requiring its domination. All other branch vertices must be strongly dominated within the branch. C is relaxed and may dominate u. Write t=min(A,B). Selecting u in a feasible relaxed solution proves A<=C+1, and B>=C. In particular max(0,t-C) is either zero or one; also A-t is either zero or one.

Call a message needy if t-C=1 and selectable if A=t. These two flags determine the three colors as follows:

    N = needy and selectable;
    S = not needy and selectable;
    D = not needy and not selectable.

A needy but nonselectable message is impossible, since A<=C+1=t. A leaf has A=1,B=infinity,C=0 and therefore color N.

At root u with fixed-label incoming child branches x, put C_u=sum_x t_x. Selecting u saves exactly one in each needy child branch whose root degree is <=d(u), and saves nothing in any other branch. Thus

    A_u=C_u+1-s.

Excluding u and dominating it costs C_u plus the minimum A_x-t_x over children of degree >=d(u), with infinity for an empty eligible set. Every penalty is zero (selectable) or one (nonselectable). Hence B_u=C_u if p>0 and otherwise B_u>=C_u+1. It follows that

    t_u-C_u=F(s,p)=1-s-1[s=0 and p>0],

and that the outgoing color is exactly the stated N,S,D rule. This derives the three-symbol rule rather than merely encoding the numerical optimum.

Now delete v. For each adjacent u, the branch T-uv rooted at u has every original degree label unchanged except d(u), which decreases by one. In that branch, the new root counts are

    s'=s-r,   p'=p+l',

where r counts all equal-degree needy children, and l' counts newly eligible selectable children of degree d(u)-1. Only whether l'>0 matters, and this is l in the theorem. Thus the exact branch optimum changes from t_u to t_u+F(s',p')-F(s,p). Consider the cases:

* If s>r, the saving count remains positive and the difference is r.
* If s=r>0, then p>0 because an equal-degree needy child is selectable. The new saving count is zero, so the difference is r-1.
* If s=r=0, the difference is -1 precisely when p=0 and l=1, and zero otherwise. The p=0 case is exactly color N.

These cases give the displayed loss formula.

At v itself, treating all incident branches as children yields

    gamma_st(T)=sum_{u adjacent v} t_{u->v}+charge(v).

The residual T-v is the disjoint union of those branches with their corrected root degrees, hence its optimum is sum_u(t_{u->v}+loss(u,v)). Subtracting proves the exact singleton sensitivity formula. Finally the prior elementary leaf-neighbor argument gives stability at most two on every nonempty tree: if all single deletions preserve gamma, delete any leaf's neighbor and then that isolated leaf to decrease the optimum by one. This proves (L) if and only if st(T)=2. QED.

## 2. Structural generation, not merely a deletion algorithm

The theorem is a constructive local grammar. To generate precisely the stable trees, use vertex-stars with a central degree d>=1 and exactly d ports. At each port record the neighboring degree, the two directed colors, and the two directed losses. Retain a star if, for every outgoing port, its color and loss are computed from the other ports by the two formulas, and the sum of incoming losses equals the central charge. Glue a root star to other stars along compatible reversed port records, always adding a new vertex, and finish when all ports are paired. Keep only finite completed trees. Every generated tree satisfies (L); conversely every stable tree has a unique consistent set of edge colors and losses and is obtained by this construction. For a fixed maximum degree Delta, the alphabet and list of productions are finite: degrees are in [1,Delta], colors have three possibilities, and losses are integers in [-1,Delta-1]. The rule is also explicit for unrestricted degrees, with a countable star alphabet and no unspecified optimization.

One can obtain exact labeled-tree enumeration at any fixed maximum degree by a finite system of rooted tree generating functions. A planted type specifies its parent port signature. For each admissible central star multiset and specified parent port signature, remove one occurrence of that signature (do not multiply by its multiplicity). The remaining unordered child ports must be completed by planted types with reversed signatures. Its exponential generating function is x times the product of those child series divided by the factorials of multiplicities of identical port signatures. Sum these terms over admissible planted stars; the analogous parentless sum is the rooted stable-tree EGF. The series are determined coefficient-by-coefficient from zero constant terms because every production introduces one vertex. Divide the rooted coefficient for order n by n to obtain the unrooted labeled count. Unique coloring/loss labels ensure no overcount from internal labels. This describes the counting recursion but does not claim a new asymptotic enumeration theorem.

## 3. Period-three chain theorem and finite skeleton classification

**Lemma 2.** On an edge u->v with d(u)<=2 the loss is always zero.

Indeed, a leaf has no other neighbor and contributes zero. If d(u)=2 there is one other neighbor x. The equal-degree needy case gives r=s=1, hence zero. A possible negative term would require d(x)=1, selectable x->u and color(u->v)=N; but x is a leaf of color N, so s=1 and the outgoing color is S, a contradiction. All other cases give zero.

**Theorem 3.** Let P be a maximal path with endpoints of degree different from two and m internal vertices of degree two. If m>=5, adding three degree-two vertices anywhere along that path preserves the property st(T)=2 in both directions. In particular every stable tree is obtained from a finite reduced skeleton for its number of leaves by independent additions of multiples of three on sufficiently long chains.

Proof. Encode N,S,D by 0,1,2 modulo three. At a degree-two vertex with one incoming branch whose root also has degree two, the outgoing color is the incoming color plus one mod 3: N gives S, S gives D, D gives N. Along the maximal path write x_0,...,x_{m+1}; x_0,x_{m+1} are the endpoint vertices and x_1,...,x_m the internal vertices. The colors sent from each endpoint into its path depend only on the off-path component. They are unchanged by lengthening. The first step at x_1 and at x_m depends on the corresponding endpoint degree and incoming color. All remaining transfers are the stated three-cycle. Thus adding three internal vertices preserves all colors sent back into the endpoint components, and preserves both colors at each of the two boundary vertices x_1,x_m. The local balance conditions in the off-path components, including the endpoints, are consequently unchanged: the losses into the endpoint from its degree-two neighbor are zero by Lemma 2, and all other contributions are determined by unchanged colors and degrees. The incoming endpoint-to-path loss is determined by the off-path component and likewise unchanged. This also preserves the balance conditions at x_1 and x_m.

At each deep internal vertex x_j, 2<=j<=m-1, both incoming losses are zero. With equal degree-two neighbors its charge is nonzero exactly when the two incoming colors are (N,N), giving -1, or (D,D), giving +1. As j advances, the left incoming color increases by one and the right decreases by one modulo three. Their sum c is constant mod 3. If c=2, all three possible pairs (N,D),(S,S),(D,N) have zero charge. If c=0, the pair (N,N) occurs once per three consecutive deep vertices; if c=1, (D,D) occurs once per three. There are at least three consecutive deep vertices on either path because m>=5. Therefore all deep balances hold if and only if c=2. Adding three vertices preserves c and the boundary conditions, proving both directions. QED.

**Corollary 4 (finite kernel by leaves).** For a tree with L>=2 leaves, suppress every degree-two vertex to obtain the unique degree-two-free skeleton. It has at most 2L-2 vertices and at most 2L-3 edges, because the number of degree-at-least-three vertices is at most L-2. Store the number m of suppressed vertices per edge. Replace every m>=5 by the unique member of {5,6,7} congruent to it mod 3, leaving shorter chains unchanged. The resulting tree T0 has at most

    (2L-2)+7(2L-3)=16L-23

vertices and satisfies st(T)=2 iff st(T0)=2. Conversely every stable tree with L leaves is generated by taking a degree-two-free skeleton with L leaves, assigning 0..7 internal vertices to each edge, testing the finite star-balance grammar on that reduced tree, then adding arbitrary multiples of three on edges initially assigned 5,6 or 7. The representation using this deterministic reduction is unique up to skeleton isomorphism. The one-vertex tree is separately nonstable. This is a finite list-and-subdivision structural classification for each prescribed leaf count, not a claim that the constant 16 is sharp.

## 4. Explicit classification of paths and all spiders

For a path P_n, gamma_st(P_n)=ceil(n/3): each selected vertex covers at most three vertices, and consecutive blocks of up to three can each be covered by their middle or a higher-degree endpoint for a two-vertex block. A deletion splits the path into two paths (allowing empty paths), so testing the residue classes mod 3 gives

    st(P_n)=2 iff n=2 mod 3.

For completeness, when n=3k+1 delete an endpoint to decrease the optimum; when n=3k>=3 delete vertex 2 so that the component orders are 1 and 3k-2 and the sum of ceilings increases by one. When n=3k+2 the component orders sum to 3k+1 and the sum of ceilings is always k+1.

A spider has a center of degree d>=3, with d arms of positive edge-lengths a_1,...,a_d ending in leaves. Write f(a)=ceil((a-1)/3), with f(0)=0. Its center is mandatory because every neighbor has degree at most two. If the center is selected, the first vertex in each arm is covered, and the remaining a-1 vertices require exactly f(a) additional selections: the bound follows from three vertices per selected arm vertex and is attained by covering consecutive blocks of length at most three from the second vertex onwards. Consequently

    gamma_st(T)=1+sum_i f(a_i).

Deleting the center gives sum_i ceil(a_i/3), hence stability requires exactly one arm length congruent to 1 mod 3. If an arm of length a>=2 loses its j-th vertex (counted from the center), with j>=2, the center stays mandatory and that arm's contribution becomes

    f(j-1)+ceil((a-j)/3).

For a congruent to 1 mod 3 and a>=4, choose j=3 to increase this contribution by one. For a congruent to 2 mod 3, choose j=2 to decrease it by one. For a multiple of three the contribution equals f(a) at every j>=2, directly by the three j residues. Thus the unique 1-residue arm must have length exactly one, and all others must have positive lengths divisible by three.

These conditions also suffice for deletion of a first arm vertex (j=1). When d>=4 the center remains mandatory and the detached suffix costs ceil((a-1)/3)=f(a), so the total is unchanged. When d=3 the remaining central component is a path. If the deleted arm is the unique length-one arm, its other arms have lengths 3b,3c, and the central path order is 3(b+c)+1, with optimum b+c+1. If a length-3b arm loses its first vertex, its suffix has order 3b-1 and optimum b, and the other central path has order 3c+2 and optimum c+1. Both totals equal the original optimum. This checks every vertex deletion.

**Theorem 5.** A spider of center degree at least three has stability two exactly when it has one direct leaf arm and every other arm has length divisible by three. In particular stable trees have unbounded maximum degree. This classification also covers the failure of every nontrivial star other than K2, with K2 treated as a path.

## 5. Independent computational corroboration and scope

The reference checker [tree-color-stability-check-agent29.py](../sims/tree-color-stability-check-agent29.py) evaluates the three-symbol formulas and compares every predicted deletion difference with an independent exact-cost tree DP. It also checks direct subset coverage on small trees. Executed locally 1 December 2026 with NetworkX 3.6.1 and Python 3:

* 13,188 nonisomorphic trees of orders 1..15, 188,260 singleton profiles;
* 844 direct brute-force optimum checks (including original graphs), plus 15,910 random singleton profiles from 500 fixed-seed trees of orders up to 60;
* 12,825 sorted spider arm configurations, center degrees 3..8 and lengths 1..8; exactly 33 stable, all predicted by Theorem 5;
* 1,148 period-three extension comparisons, including 29 stable pairs, using all eligible chains in the census through order 14 and 300 randomly subdivided trees.

All assertions passed. The stable-tree counts for orders 1..15 are 0,1,0,0,1,0,0,2,0,0,4,0,2,10,1. These are finite enumerations, not a claim of a closed counting formula. Checker SHA-256: d401803d9451621df34077b09703dd01acb1083212e0907e9809f2ca84c1ecac.

The current v2 source asks for small-stability characterization (see the [dated source audit](current-source-agent42.md)). This theorem gives a complete, explicitly generative characterization within trees, not a solution of all-graph small-stability classification. The earlier numerical reroot algorithms and 2010 tree bound are prior/companion results, not claimed here. The three-state grammar, local signed-balance rule, periodic subdivision kernel, and explicit spider classification are candidates for independent review and external priority adjudication. Scoped searches on 1 December 2026 for strong domination stability, tree characterization and subdivision located the 2010 predecessor and the 2026 source, but no matching three-state grammar or periodic skeleton result. This is limited negative evidence, not comprehensive priority clearance. No formal Lean proof is claimed.
