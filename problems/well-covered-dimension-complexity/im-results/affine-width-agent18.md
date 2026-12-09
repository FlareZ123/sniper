# Well-covering systems on clique-width and rank-width decompositions

**Status:** Complete candidate algorithm for the bounded-cliquewidth direction of Milanič–Pivač (2023), §7. Agent 18, 2026-12-01. No claim of independent verification or of an additional counted original question. Source: https://link.springer.com/article/10.1007/s40314-023-02502-8, https://arxiv.org/abs/2212.08599. Their concluding remarks explicitly suggest studying the well-covering system problem on generalizations of cographs including bounded cliquewidth. Ordinary unweighted recognition was already FPT (Alves et al. 2018). Searches for the exact well-covering-system/cliquewidth and well-covered vector-space/rank-width combinations found the original direction but no later explicit algorithm; priority remains provisional. FPT also follows from general weighted MSO optimization, as explained below, so the main constructive contribution is an explicit affine-basis algorithm with parameter dependence and actual unit equations.

## Theorem

Given a graph G on n vertices and a k-expression of length L, a unit well-covering system consisting of at most n equations, each a difference of characteristic vectors of actual maximal independent sets (MIS), can be computed in time 16^k L poly(n), including exact arithmetic over Q. Given a rank-decomposition of width r, the same is possible in time 2^{O(r²)} poly(n). More generally, for a rooted binary vertex decomposition with at most M distinct cross-neighborhood unions in either direction at every cut, the time bound is M³ poly(n). These constructions work over every field with effective arithmetic (uniform bit complexity over Q and finite prime fields). Consequently well-covered dimension, positivity of dimension, and existence of a strictly positive or a nonzero nonnegative real well-covered weighting are FPT parameterized by clique-width or rank-width, without a supplied decomposition.

## Affine compression lemma

For a nonempty family F of subsets of a vertex set X, store a subfamily A of at most |X|+1 subsets such that the rows (1,chi(S)), S in A, are a basis of the span of all homogenized incidence rows of F. The leading 1 is essential: this represents the affine hull, not merely the linear span of chi(S). Insert actual candidate rows by Gaussian elimination, retaining each row exactly when it increases rank. An empty family has no rows. All retained rows are genuine subsets in the family.

Two operations suffice:

1. Union of families on the same vertex coordinates: merge their retained rows and compress. Every original row lies in the span of the merged candidates.
2. Cartesian product on disjoint X,Y: for nonempty bases A,B with anchors a0,b0, retain candidates (a,b0) for all a in A, and (a0,b) for b in B other than b0. They span the affine hull of the entire product. Indeed any (1,x,y) in the product equals (1,x,b0)+(1,a0,y)-(1,a0,b0); the first two are respectively affine combinations of the anchored A and B rows, since their leading coefficients sum to 1. This proof works in all characteristics. There are |A|+|B|-1 candidates before compression, all actual product elements.

At the root, let S0 be any retained MIS. If d is the number of retained rows, the equations (chi(S)-chi(S0)) dot w = 0 for the other d-1 sets have rank d-1 and are equivalent to equality of all MIS weights. Thus wcdim_F(G)=n-d+1. For the empty graph the unique MIS is empty, the homogeneous basis has one row, and dimension is zero. Gaussian elimination on rational 0/1 input rows uses polynomial bit complexity (e.g. recompute echelon form using fraction-free elimination; intermediate determinant sizes bounded by Hadamard, O(n log n) bits). Over F_p use modular elimination. No rank computation on exponentially large matrices is required.

## Algorithm A: clique-width

For a subexpression with label set [k] and underlying vertex set X, a partial independent set S is described by two masks:

P = labels having at least one selected vertex;
U = labels having at least one unselected vertex not dominated by S in the current graph.

A vertex is dominated by S if it belongs to S or has a neighbor in S. The masks may overlap: a label can contain selected and undominated unselected vertices after relabeling. For each of at most 4^k states (P,U), retain an affine basis of all partial independent sets with those masks.

- Create one vertex of label i: the empty selection has (empty,{i}); the singleton has ({i},empty).
- Disjoint union: combine every pair of child states; masks are bitwise unions; the family is the Cartesian product. Apply the lemma and compress all candidates arriving at the same state.
- Complete join of distinct labels i,j: a state selecting both labels becomes infeasible. Otherwise, if i is selected remove j from U, and if j is selected remove i from U. No other mask changes. Every vertex of the opposite label is now dominated when one of the joined labels contains a selected vertex, even if some edges already existed.
- Relabel i to j: replace i by j in both masks, merging duplicates. The graph and chosen set do not change.

These transitions depend only on the masks and hence apply to the entire family represented by each basis. Induction on the expression proves exact affine-hull preservation. At the root merge all states with U empty: their underlying sets are exactly the MIS. Union steps have at most 16^k pairs of states; all remaining operations use at most 4^k states. Each compatible pair contributes at most n+1 actual rows by the product lemma, and each elimination step is polynomial. Total 16^k L poly(n) as claimed.

## Algorithm B: direct rank-width / Boolean-width

For a cut X|Y of a rooted binary vertex decomposition (Y=V\X), define the two families of attainable neighborhood masks

P_X = { N(S) intersect Y : S subset X },
Q_X = { N(T) intersect X : T subset Y }.

Here T need not itself be independent; the mask is a hypothetical external contribution. These families can be enumerated by starting with the empty mask and repeatedly adding its unions with each individual cross-neighborhood. The enumeration is output-sensitive O(n M) mask operations if both families have size at most M.

For every p in P_X and q in Q_X, define the family F_X(p,q) of sets S subset X satisfying:

(i) S is independent in G[X];
(ii) N(S) intersect Y = p;
(iii) S intersect q = empty (compatibility with the hypothetical external selection);
(iv) S union (N(S) intersect X) union q = X (all of X dominated).

Store an affine basis for each nonempty family. At a leaf {v}, S={v} is allowed precisely for q=empty, and S=empty precisely for q={v} if that mask is attainable.

For children X1,X2 partitioning X, let p1,p2 be their outgoing masks (each to its full complement). For each parent q in Q_X set

q1 = (q union p2) intersect X1,
q2 = (q union p1) intersect X2,
p = (p1 union p2) intersect Y.

The masks q1,q2 are attainable at their cuts, since p2 (respectively p1) is realized by a subset of the other child, and q by a subset outside X. Combine F_X1(p1,q1) and F_X2(p2,q2) via Cartesian product if both nonempty. The product exactly satisfies the parent conditions: the disjointness with q_i enforces cross-independence and external compatibility; domination holds in each child by its internal selection, the sibling selection and parent external mask. Conversely a parent-valid S splits into child-valid S1,S2 with exactly these masks. The parent family is therefore the union over these products. The affine lemma makes every operation exact. At the root Y=empty, p=q=empty and the family is all MIS.

There are at most M² states per node and at most M³ transitions to enumerate (choose q,p1,p2), each of polynomial cost. A rooted binary decomposition has O(n) nodes, giving M³ poly(n) time. For a rank-width-r cut, its 0/1 adjacency matrix has row rank at most r over F2 in both directions. The union of supports of any subset of rows equals the union of supports of the linear span of that subset: a coordinate is zero throughout the span iff every selected row is zero there. Therefore a mask is determined by a subspace of an at most r-dimensional vector space over F2. The number of subspaces is at most sum_{i=0}^r 2^{ri} <= (r+1)2^{r²}; for example enumerate all possible ordered bases of each size. Hence M=2^{O(r²)} and the total is 2^{O(r²)} poly(n). This avoids the doubly exponential state bound from converting rank-width into clique-width and then using Algorithm A. The same proof gives a singly exponential dependence on a supplied Boolean-width decomposition with M=2^b (take maximum across both cut directions).

For graph-only inputs use Hliněný–Oum, "Finding Branch-Decompositions and Rank-Decompositions", SIAM J. Comput. 38 (2008), DOI https://doi.org/10.1137/070685920: computing a rank-decomposition of width at most r, or reporting that none exists, is FPT in r. Try successive r until success (or take a supplied bound). Rank-width is at most clique-width (Oum–Seymour, JCTB 2006, https://doi.org/10.1016/j.jctb.2005.10.006). Thus both graph-only parameterizations are FPT. The explicit 2^{O(r²)} bound is for supplied decomposition; the decomposition-finding parameter factor is additional.

## Consequences and comparison to general optimization machinery

1. A unit well-covering system directly yields its rank and hence dimension, and a rational basis of the vector space, in polynomial extra time.
2. Strictly positive weights are feasible iff the homogeneous system with x_v >= 1 is feasible, and nonzero nonnegative weights iff the system with x_v >= 0 and sum x_v=1 is feasible. Rational LP solves each. Positive rational weights can be scaled to positive integers, so this also gives FPT levelability.
3. For any family of feasible incidence vectors, if weighted linear optimization over the family is FPT, an affine basis can be found with polynomially many oracle calls. Choose an anchor, maintain the span of known differences, compute an exact nullspace basis of their orthogonal complement, optimize each nullspace direction and its negative; if a value differs from the anchor, append its actual optimizer as a new independent row and restart. At most n rank increases and O(n²) oracle calls. If all basis directions have constant values, the family lies in the current affine hull. Weighted MSO1 optimization on bounded cliquewidth therefore also implies the FPT statement abstractly (MIS is expressible by independence plus domination). We do not claim that generic logical implication was unavailable previously; the explicit state compression, unit equations and rank-width bound are the constructive results here.

## Reproducible regression

See ../sims/affine_width_check.py. Direct clique-expression and cross-neighborhood implementations retain actual independent subsets using exact homogenized Gaussian elimination. Exhausted all 1,099 labelled nonempty graphs on at most five vertices for the cut DP over Q,F2,F3; for 500 seeded random clique-width expressions on 1–12 vertices, checked both algorithms over Q,F2,F3,F5 against brute-force MIS enumeration. All passed. These checks test both that retained rows are actual MIS and independent, and that every brute-force MIS is in their affine hull. The proof, not finite regression, establishes arbitrary sizes.

Independent review requested. Keep this explicit bounded-width direction separate from the already-reviewed general hardness reduction; Director should adjudicate whether it constitutes a second original source question.
