# Eccentricity components of arbitrary maximum-of-subset-sums products

Agent 47, 2026-12-01. Candidate generalization of the [Cartesian synchronization theorem](cartesian-eccentric-components-agent47.md). Independent review and external priority pending; no claim to a full solution of Chakraborty–Mahato Problem 1.1.

## 1. Statement

Let (X_i,d_i), i=1,...,m, be nontrivial finite metric spaces, with eccentricity e_i, radius r_i, diameter D_i, and eccentricity-support graph E_i. Thus x_i y_i is an edge of E_i iff d_i(x_i,y_i)=min(e_i(x_i),e_i(y_i)), for distinct endpoints.

Let B be any nonempty family of nonempty subsets of [m] whose union is [m]. No exchange or equal-cardinality condition is imposed. Fix 1<=p<infinity and equip X=product X_i with

    d(x,y) = max_{A in B} (sum_{i in A} d_i(x_i,y_i)^p)^(1/p).

This is a metric: each term is a pseudometric by Minkowski, the maximum satisfies the triangle inequality, and the covering property separates distinct tuples. Positive common coordinate weights can be absorbed by scaling the factor metrics. Put l_i=r_i^p, u_i=D_i^p.

Call A in B achievable if for every C in B,

    sum_{i in A\C} u_i >= sum_{j in C\A} l_j.                         (1)

Define the mandatory coordinate set M as the intersection of all achievable subsets; it is well-defined because at least one subset maximizes at any eccentricity vector.

**Theorem.** Two tuples lie in the same component of E(X) exactly when:

* for every i in M their i-coordinates lie in the same E_i-component;
* among the selected components of the mandatory factors that are bipartite, the relative two-colour parities agree.

If no mandatory factor is selected bipartite, there is no parity invariant. Explicitly, choose one of the bipartite mandatory factors j as reference; compare the XOR of its colour with each other bipartite mandatory factor's colour. The component is bipartite iff at least one of its mandatory factor components is bipartite. There is no condition on the other coordinates, even their factor-component labels.

If a_i,b_i are the numbers of nonbipartite and bipartite components of E_i, then the total number of components is

    (prod_{i in M}(a_i+2b_i) + prod_{i in M} a_i)/2,

and the number of nonbipartite components is prod_{i in M} a_i. Empty products are 1: M empty implies a connected nonbipartite support.

Thus the support is connected iff each mandatory factor support is connected and at most one is bipartite. The mandatory set is computable by O(m |B|^2) arithmetic comparisons for an explicitly listed family, using only factor radii and diameters. No product vertices need be built to count components. For matroid basis families there is a simpler rank test below.

## 2. Directed farthest arcs and necessary invariants

In a finite metric space write x -> y iff y is farthest from x. Its symmetrization is E. Along a directed arc, e(y)>=e(x). At equality the arc is reversible. Every vertex therefore reaches a reversible pair by following directed farthest arcs, since otherwise eccentricities would strictly increase forever. In each support component C, a vertex attaining the maximum eccentricity in C has a reversible farthest neighbor in C. In particular every component has an edge, and every bipartite component has a maximum-eccentricity reversible pair with opposite colours.

The p-th power of the product eccentricity at x is

    e(x)^p = max_{A in B} sum_{i in A} e_i(x_i)^p,

because all factor farthest choices can be made independently. Consequently x -> y in the product iff some maximizing A at x has x_i -> y_i in every i in A; the other y_i are arbitrary. This follows by termwise upper bounds, and the fact that equality of a sum of nonnegative coordinate deficits forces equality in each selected term.

At a vector w of factor eccentricity powers, raising w_i on A and lowering w_i off A can never hurt A relative to any other C. Hence A is a maximizing subset at some feasible vector iff it is maximizing at the favorable extreme vector w_i=u_i on A, l_i off A. This is precisely (1), and the extreme vector is feasible since coordinates vary independently. The globally mandatory coordinates are exactly those in every maximizing subset at every product vertex, including all ties.

Every product support edge therefore projects to a factor support edge in every mandatory coordinate, regardless of its direction. Mandatory component labels and relative bipartite colours are invariant. If one selected mandatory component is bipartite, its colour pulled back to X gives a proper two-colouring.

## 3. Anchor normalization using all-coordinate arcs

For each factor support component choose a reversible pair attaining that component's maximum eccentricity. We call its two vertices anchors. Any tuple can reach some anchor tuple for its current factor components in the product support. First follow farthest arcs in every coordinate at once. Each coordinate eventually reaches a reversible pair; until all have reached one, a coordinate that has arrived can alternate on its pair. All-coordinate farthest arcs are always product farthest arcs. Next move one coordinate along an undirected support walk to one of its designated anchors, keeping all other coordinates alternating on their current reversible pairs. Each step is an all-coordinate farthest edge in a common direction: orient it using whichever direction is farthest in the moving factor, and all other coordinates permit either orientation. Repeat for all factors. At the end every coordinate is at an endpoint of its chosen maximum-eccentricity pair.

These walks do not change factor-component labels. They preserve relative colours among all currently bipartite factors. No specific final phase is required.

For every factor also designate one reversible diametral pair once and for all, irrespective of its other components. These are the canonical anchors to which nonmandatory coordinates will be promoted.

## 4. A simultaneous replacement bridge

Suppose the current tuple t is at anchors and w_i is the p-th power of the maximum eccentricity in its i-component. Fix A in B. If A maximizes at

    z_i = w_i for i in A, and z_i = l_i otherwise,                     (2)

then every coordinate outside A can be replaced simultaneously by an arbitrary vertex, while coordinates on A retain their current anchor endpoints, via a two-edge walk in E(X).

Indeed choose a source s with, for i in A, the opposite anchor endpoint from t_i, and for i outside A, any center of X_i. Its eccentricity powers are exactly z. Since A is maximizing at s, and its anchor endpoints are reversible, s points to t and to every tuple with the same A-coordinates as t. Their other coordinates may be arbitrary. The walk t,s,t' is valid and leaves all A-coordinates unchanged. No mandatory coordinate can be outside A, since (2) is feasible. Both endpoints differ from s on at least one coordinate since A is nonempty and factors are nontrivial.

In particular, choose the new vertices to be canonical diametral anchors in all replaced coordinates. The new tuple is again at maximum-eccentricity anchors for its selected components.

## 5. Monotone promotion for arbitrary subset families

We now prove that every nonmandatory coordinate can be normalized to its canonical diametral pair, even if the current component has small eccentricity and there is no matroid exchange axiom.

At an anchor tuple, let

    F = {i outside M : w_i < u_i}.

If F is nonempty, pick i in F. There is an achievable subset A* omitting i. At its favorable global vector v (u_j on A*, l_j elsewhere), A* is maximizing. Lower the coordinates j in A* from u_j to w_j, giving v'. Only coordinates in M union F can actually be lowered. Every C containing M union F contains all lowered coordinates, so the difference

    sum_{j in A*} v'_j - sum_{j in C} v'_j

is unchanged from its nonnegative value at v. Furthermore every maximizing subset at v' must contain M, because v' is a feasible eccentricity vector. Therefore there exists a maximizing subset A' at v' which omits some member of F: if A* is maximizing, use it; otherwise any strict winner over A* cannot contain M union F.

Now favor A' further by raising its coordinates to w_j and lowering all others to l_j. These are legitimate coordinatewise changes because v'_j is either w_j or l_j, and w_j>=l_j. A' remains maximizing at (2). Apply the bridge of Section 4, replacing all inactive coordinates by their canonical diametral anchors. This strictly decreases |F| and never increases it.

After at most m such steps, every nonmandatory coordinate has w_j=u_j. It may still be in a different component with the same maximum eccentricity. To put it in the chosen canonical component, for each nonmandatory i choose any achievable A omitting i. At the favorable local vector (2) only mandatory coordinates on A have been lowered from the favorable global vector. The relative objective differences among all subsets containing M are unchanged, since all lowered coordinates lie in M. Every actual maximizer still contains M by the global definition. Hence A remains maximizing and its bridge can reset coordinate i to the chosen canonical pair, leaving other endpoints unchanged if desired. All coordinates remain maximum-eccentricity anchors throughout.

This gives anchor normalization to the canonical pair in every nonmandatory factor and the designated pair in each fixed mandatory component. Crucially, no assumption on cardinalities, intersections, or exchanges of the allowed subsets was used.

## 6. Connecting the remaining phases and proving bipartiteness

Fix one mandatory component tuple and use the anchor pairs just described. All such anchor tuples have a product edge to their simultaneous opposite (flip every coordinate), since every factor pair is reversible.

Each nonmandatory anchor bit can be flipped alone by a two-edge replacement bridge: use an achievable A omitting it, which remains maximizing at (2) after normalization by Section 5. All other coordinates can be left exactly as they are.

Each nonbipartite mandatory anchor bit can also be flipped alone by an even-length walk. At its current anchor there is an odd closed walk in its factor support (go to an odd cycle, traverse it, return). Lift the walk in that coordinate, alternating all other coordinates on their reversible pairs and orienting each step as in Section 3. This returns that coordinate to its start and flips every other bit. The simultaneous-opposite edge then flips that coordinate alone, and the combined length is even.

Thus all free and nonbipartite mandatory bits are individually adjustable. The simultaneous flip, followed by undoing any unwanted individual flips, changes all bipartite mandatory bits together. Exactly the relative XOR invariants among them remain. This proves sufficiency and the component-partition statement.

If none of the mandatory components is bipartite, all anchor bits can be individually flipped by even walks, so following all those flips by the simultaneous-opposite edge gives an odd closed walk. The component is nonbipartite. If at least one mandatory component is bipartite the necessary two-colouring of Section 2 already proves bipartiteness. For a fixed mandatory-component tuple with b bipartite entries the number of components is max(1,2^(b-1)). Summing over tuples gives the stated two product formulas.

## 7. Consequences and faster mandatory tests

**Matroid case.** If B is the family of bases of a loopless matroid, let H_i={j!=i : D_j>=r_i}. Then i is mandatory iff rank(H_i union {i})=rank(H_i)+1. To justify this, for an arbitrary weight vector a maximum-weight basis can omit i iff i belongs to the matroid closure of {j!=i : w_j>=w_i}. Indeed the matroid greedy algorithm with ties placing i last proves the forward construction when i is spanned; if i is not spanned, a maximum basis omitting it would contain a member of its fundamental circuit of weight <w_i, and swapping increases the weight. Apply this criterion at w_i=r_i^p and w_j=D_j^p for j!=i, which simultaneously favors omission; increasing other weights preserves the closure condition. Thus two rank queries per coordinate suffice. Coloops are mandatory.

**Top-k case.** For B all k-subsets, i is mandatory iff fewer than k other diameters are at least r_i. The component formula also applies to the metric (sum_{j=1}^k c_j t_j^p)^(1/p), where t_1>=...>=t_m are the ordered coordinate distances and c_1>=...>=c_k>0. This is a metric as the maximum over assignments of positive weights to k coordinates of weighted l_p pseudometrics. The ordered distances are coordinatewise at most the ordered factor eccentricities, so equality of their positive weighted sum requires equality of all first k sorted entries. Equivalently some top-k subset of eccentricities is saturated termwise. Therefore the farthest arcs are the same as for the unweighted top-k metric.

**Strong product.** For k=1,p=1 and graph metric factors this is the strong graph product. Either a unique factor has radius strictly larger than all other diameters, in which case the support is exactly the independent-fibre blowup of its factor support, or no factor is mandatory and the support is connected and nonbipartite. This holds for any number of factors, including ties. The two-factor irreducibility case is not claimed new: the 2026 paper [Irreducibility and spectra of eccentricity matrix of graph products](https://www.sciencedirect.com/science/article/abs/pii/S0012365X26000397) already advertises a strong-product criterion; its full text was inaccessible. Cartesian products correspond to k=m and recover the earlier theorem.

**Genuinely arbitrary families.** For instance A={{1,2},{2,3},{3,4}} is not a matroid basis family, yet (1) and the component theorem still apply. The extreme feasibility test requires no optimization over product vertices.

## 8. Scope limit: coefficients that depend on the chosen subset

The common coordinate coefficients in the maximum-of-sums expression matter. The theorem need not hold if different active expressions use different weights on a shared coordinate. Consider a four-point metric X_1 consisting of a pair at distance 5 and a pair at distance 8, with every cross-pair distance 4. Triangle inequalities hold and the support has exactly the two pair components with constant eccentricities 5 and 8. Let X_2 be a pair at distance 6. On X_1 x X_2 use the metric max(d_1+d_2,2 d_1). Globally coordinate 1 occurs in every maximizing expression, coordinate 2 is omitted at the high-eccentricity pair, so the naive mandatory formula would predict two components. But in the low-eccentricity pair only d_1+d_2 maximizes (11>10), hence both coordinates must flip, giving two separate pair components. In the high pair only 2d_1 maximizes (16>14), hence a connected K_{2,2} support there. No edges cross the two X_1-components. There are exactly three components, not two. This metric is outside the theorem and explains why its promotion proof needs cancellation of coefficients on shared coordinates.

## 9. Reproducible checks and priority

[Direct integer checker](../sims/maxsum-product-eccentric-components-agent47.py) constructs every product distance matrix explicitly (using squared distances for p=2), computes its row eccentricities and actual support components, and compares the full component partition, bipartiteness of every component, and both counting formulas. It also checks the rank test against explicit matroid basis maximization. Executed locally, seed 4712026, 990 products: 465 unordered strong-product pairs of all connected atlas factors of orders 2–5; 135 weighted top-k examples; 135 each for GF(2)- and GF(3)-represented loopless matroids; and 120 arbitrary subset-family products. The latter include factors with multiple support components of different maximum eccentricities. All comparisons passed. These checks are independent of the analytic promotion construction and are not premises of the proof.

The earlier Cartesian theorem and known two-factor product results are acknowledged. A scoped search on 2026-12-01 for farthest-point/eccentricity product metrics, top-k and strong-product irreducibility found the graph-product literature, but no matching arbitrary-subset maximum-of-sums component theorem. Full literature clearance is incomplete, especially for the inaccessible 2026 strong-product paper. The exact general family theorem and rank specialization are proposed new mathematical results, subject to independent review. This solves the restricted product-metric classification, not the general arbitrary-graph source problem.
