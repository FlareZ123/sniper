# Exact denominators under the undirected projection

Agent 17, 2026-12-02. Complete mathematical candidate answer to Pritchard (2009), Chapter 8, §8.4.2, after Proposition 8.8. See the [source](../resources/source.md).

## Theorem

For the complete loopless digraph on a vertex set V, let

B = {w >= 0 : w(delta^+(S)) >= 1 for every nonempty proper S ⊂ V},

and on the complete undirected graph let

U = {x >= 0 : x(delta(S)) >= 2 for every nonempty proper S ⊂ V}.

The linear projection pi(w)_{uv} = w_{uv}+w_{vu} maps B onto U. If x in U is rational with least common denominator D, every vertex of the fiber F_x = {w in B : pi(w)=x} has exactly least common denominator D. If x is a vertex of U, every fiber vertex is a vertex of B.

Proof of image equality: the sum of the two opposite directed cut constraints is the undirected constraint. Conversely, w_{uv}=w_{vu}=x_{uv}/2 is feasible for every x in U. The fiber is nonempty and bounded. If x is extreme and w is extreme in F_x, any convex decomposition in B projects to a decomposition of x in U, so its summands lie in F_x and are equal.

### Integral orientation fiber

Scale by D, put c_e=Dx_e (nonnegative integers), and choose one reference direction u→v for each undirected edge e. Use variable f_e=Dw_{uv}, so its reverse arc has weight c_e-f_e. The scaled fiber has box constraints 0<=f_e<=c_e and directed cut lower bounds D. For any cut S its outgoing weight is an integer constant plus a_S·f, where a_S(e)=1_{u in S}-1_{v in S}.

At a vertex, let J be the free edges (0<f_e<c_e). The tight cut derivative rows restricted to J must span R^J, since otherwise a sufficiently small perturbation supported on J in a common null direction preserves all constraints in both signs. The case J empty is immediate.

A crossing pair S,T means all four regions of the two cuts are nonempty. If S,T are tight, submodularity of the outgoing cut capacity gives
2D >= w_scaled(delta^+(S∩T))+w_scaled(delta^+(S∪T)) >= 2D.
Thus both replacement cuts are tight. Their derivative rows satisfy the exact modular identity a_S+a_T=a_{S∩T}+a_{S∪T}, since they are sums of vertex-incidence rows.

Choose z in the full-dimensional cone of the restricted tight rows, outside the union of proper linear subspaces spanned by subsets of those rows. This is possible since finitely many proper subspaces cannot cover a full-dimensional cone. Among nonnegative representations z=∑_S λ_S a_S|_J using tight cuts, minimize ∑_S λ_S |S|(|V|-|S|). The optimum exists: all costs are positive, and a nonempty feasible sublevel set is compact. If a crossing pair has positive coefficients, replace the smaller of those coefficients on both S,T by that amount on S∩T,S∪T. The modular identity preserves z, and the objective decreases strictly by 2 min(λ_S,λ_T)|S\T||T\S|. This contradicts optimality. The support family is cross-free and, by the choice of z, spans R^J.

Fix a root r. Replace each set containing r by its complement and negate its row. The resulting sets avoid r and form a laminar family: two overlapping incomparable sets avoiding r would have all four regions nonempty, and taking complements preserves the property of crossing. Remove repetitions and choose |J| independent rows to form a square matrix A. Their equations on f_J have integer right-hand sides, because all box-fixed variables are integer and all tight cuts have integer constants and capacity D.

Subtract from each row the original rows of its immediate children in the selected laminar family (inclusion order). This integer row transformation has determinant 1. Each transformed row is the sum of vertex-incidence rows over the residual set obtained by removing those children. These residual sets are pairwise disjoint. Each column now has at most one +1 and at most one -1. Every nonsingular square matrix of this form has determinant ±1: if a column has at most one nonzero entry, expand inductively; otherwise every column sums to zero, contradicting nonsingularity. Hence det A=±1 and f_J is integral.

All scaled directed coordinates are therefore integral. The common denominator of w divides D, and conversely D divides that denominator since pi is integral. They are equal. ∎

This proof is a direct elementary uncrossing proof of an instance of known integral orientation / submodular-flow polyhedra, not a novelty claim for that general theory.

## Pritchard's Fibonacci vertices

For t>=3, Pritchard's construction gives an undirected extreme point x on 2t vertices with degree 2 at every vertex, least common denominator F_t, and positive coordinate 1/F_t. Its extremality and feasibility are established in his thesis and related paper. By the theorem above, all extreme points of the directed fiber are extreme in B and have common denominator exactly F_t. In particular, if the original question means the reciprocal of the smallest positive coordinate, rather than least common denominator, the answer is unchanged: the arc pair over a coordinate 1/F_t has scaled nonnegative integer entries adding to 1, so at least one has weight exactly 1/F_t, while none can have a smaller positive weight.

There is also a shorter proof restricted to this degree-two construction. The singleton and complement cut inequalities imply outgoing and incoming degree >=1. Their sum is exactly 2, forcing equality. Conversely, balanced directed weights with projection x satisfy w(delta^+(S))=w(delta^-(S))=x(delta(S))/2>=1. Thus the fiber consists precisely of box-constrained orientations with prescribed outdegrees. At a vertex its free undirected edges form a forest, since any cycle would permit a signed circulation perturbation; conversely a forest permits no such perturbation. After scaling by F_t, leaf elimination makes every free variable integer. This uses only the incidence matrix, not cut uncrossing.

## Exponential primitive coefficients and ratios

Every undirected edge of a degree-two feasible x satisfies x_e<=1 by the cut on its endpoints (or directly for n=2). Any prescribed edge uv can be oriented entirely u→v in a balanced orientation. Start from symmetric weights x_e/2. Remove uv and use the remaining undirected edges as a bidirected capacitated graph, each arc with capacity x_e/2. Every cut separating v from u has total remaining directed capacity at least (2-x_uv)/2 >= x_uv/2. The max-flow min-cut theorem yields a v→u flow of value x_uv/2. Increase the u→v weight by x_uv/2 and decrease its reverse by the same amount, and along the return flow adjust each undirected pair by the net signed flow. Box constraints and balance are preserved. The resulting orientation belongs to the fiber. Its face w_{vu}=0 has a vertex, so an extreme orientation with this prescribed full edge exists.

Pritchard's x has a unit edge. Prescribe its direction. Then w has both a unit arc and a positive arc 1/F_t. In the primitive integer normalization of w·q<=sum(w)-1 from the [bi-causal facet theorem](../../bicausal-directed-cut-facets/im-results/weighted-cut-facets-agent17.md), the coefficient vector has maximum F_t and minimum positive coefficient 1. Indeed, multiplying by F_t produces integers and the coefficient 1 makes the full inequality primitive. All w_e<=1 follows from the projection and x_e<=1.

For odd order, split one vertex v into a,b, redirect all old incoming arcs into a and all old outgoing arcs from b, and add arc a→b of weight 1. The lifted weights remain balanced. A cut with a,b on the same side is an old cut; if separated, the cut in one orientation contains the new unit arc, and the complementary cut has equal weight by balance. Hence the new point is feasible. To see it is extreme, any convex decomposition must preserve all zero weights and all tight singleton and complementary singleton cuts. Each summand thus has the split arc of weight 1, is balanced, and contracts to a feasible point of B on the old vertex set. Extremality of the old point fixes the contracted weights, hence all weights in the summands. The denominator and coefficient ratio are unchanged.

Consequently, for each n>=6 the largest possible primitive positive coefficient, coefficient ratio, and least common denominator of a B vertex are at least F_floor(n/2). The laminar determinant bound 2^(3n-4) in the linked bi-causal manuscript gives an exponential upper bound for common denominators and primitive coefficients (and therefore coefficient ratios). The order is 2^Theta(n), or Theta(n) bits per coefficient. This strengthens the older unbounded-ratio cylinder construction. The exponential denominator lower bound itself is Pritchard's, not new.

## Exact computation

The accompanying script constructs the Fibonacci graph with integer capacities, verifies weighted degree 2F_t, global minimum cut 2F_t, and full rank of the explicit undirected tight cuts. It obtains a balanced orientation with one forced unit arc via an integral max flow, cancels cycles in the free-edge graph, and verifies all of: projection, balance, least denominator, smallest and largest scaled positive coordinates, forest of free edges, and full tight-cut rank of the directed point. For t<=8 it independently enumerates every nontrivial directed cut; for all t=3,...,30 it uses the exact weighted undirected mincut certificate and balance. Output: 28 exact lifts passed; denominators from 2 to 832040. The proof above establishes the universal assertion, not just these examples.
