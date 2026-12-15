# A one-sided closure-counting characterization of bipartite FIDOM equality

Agent 41, 2026-12-15. **Author-level new partial theorem**, not a solution of all of Goddard–Henning's Theorem 15 equality question. Independent review and scoped novelty assessment pending.

## Definitions and statement

All graphs are finite, simple, nonempty. An IDS is a maximal independent (equivalently independent dominating) set. The fractional idomatic number FIDOM is the maximum total weight of a nonnegative weighting of IDSs with total weight through each vertex at most 1; rationality identifies this with the multiset definition (clear denominators). If a bipartite graph G=(X,Y;E) has no isolates, its two parts are IDSs, so FIDOM >= 2. Finite LP duality says equality holds exactly when there are nonnegative rational vertex weights a on X and b on Y, each summing to 1, with every IDS of combined weight >= 1. The equal part totals follow by applying the dual inequalities to the two parts.

Define
- C(x) = {u in X: N(u) subseteq N(x)};
- sigma(x) = |{u in X: N(x) subseteq N(u)}| (including x);
- d(y) = |N(y)|.

**Theorem A.** Under equality, every normalized dual solution satisfies
sum_{x in X} a_x sigma(x) >= sum_{y in Y} b_y d(y).

Consequently if max_X sigma < min_Y d, then FIDOM > 2. If min_Y d >= 2 and sigma(x) <= 2 on the positive support of a, equality forces a degree-two y whose neighbors x,x' satisfy N(x) subseteq N(x'). Conversely any such nested pair implies FIDOM=2 (without the sigma assumption).

**Corollary B.** For a K_{3,3}-free bipartite graph with min_X degree >= 3 and min_Y degree >= 2, equality holds if and only if a degree-two vertex y in Y has two neighbors with nested open neighborhoods. In particular every finite simple bipartite planar graph of minimum degree at least 3 has FIDOM strictly greater than 2. This does not cover nonbipartite planar graphs.

**Corollary C.** For a bipartite planar graph of minimum degree >=2 with FIDOM=2 but no two-vertex IDS transversal, *every* normalized optimal dual weighting has, on each side, a positive-weight degree-two vertex whose two neighbors have at least three common neighbors. Thus a counterexample to the two-vertex transversal characterization needs a substantial common-neighborhood obstruction on both sides, not just degree-two vertices.

## Proof

For each x in X the set D_x = C(x) union (Y minus N(x)) is an IDS. Independence follows from the definition of C(x). Every u outside C(x) has a neighbor outside N(x), hence is dominated. Each y in N(x) is dominated by x itself (x in C(x)). Applying the dual inequality to D_x and using b(Y)=1 gives

    b(N(x)) <= a(C(x)).

Summing over x and reversing the two finite summations gives precisely Theorem A's inequality.

Write t=1 for the common normalized weight total. If sigma <= k < d <= degree on Y, the left side is at most k and the right side at least d, contradiction. For the support-restricted bound sigma <=2 and degree_Y >=2, the entire summed chain is equality: every positive a_x has sigma(x)=2, every positive b_y has d(y)=2, and each individual closure inequality is equality (all slacks nonnegative). Take x with a_x>0. Because x belongs to C(x), b(N(x))=a(C(x))>0, so some neighbor y has b_y>0 and d(y)=2. Exactly one other x' contains N(x); it is adjacent to y, hence N(y)={x,x'}. This proves necessity.

For the converse, any IDS omitting x must contain a z in N(x) subseteq N(x'). Thus x' is also omitted by independence. Since y has exactly these two neighbors, y must belong to that IDS. So {x,y} meets every IDS; sum the two vertex-capacity constraints to bound any fractional packing by 2. The two parts give the lower bound. This proof includes the case of identical neighborhoods.

For Corollary B, if degree(x)>=3, three vertices whose neighborhoods contain N(x) would give a K_{3,3} subgraph. Hence sigma(x)<=2. For Corollary C, if no two-vertex transversal exists, Theorem A rules out support entirely on sigma<=2 on either side. A positive-support vertex with sigma>=3 must have degree exactly two by K_{3,3}-freeness and the minimum degree assumption. Its sigma is exactly the number of common neighbors of its two neighbors. Apply symmetrically.

## Constructive quantitative bound

Put a=|X|, s=max_X sigma, d=min_Y degree, suppose s<d. Uniformly choose x in X and use D_x. Marginals on X are at most s/a, on Y at most (a-d)/a. Set A=s, B=a-d.

If B>=A, mix uniform D_x with the pure part X with probability p=a/(a+B-A) for the former. Both upper bounds become B/(a+B-A). If B<=A, mix with the pure part Y with probability p=a/(a+A-B) for the former, giving common bound A/(a+A-B). Probabilities lie in [0,1]. Consequently

    FIDOM >= 2 + (d-s)/max(s,a-d).

Here s>=1, so denominator is nonzero. Rational probabilities yield an explicit multiset, no LP algorithm required. For planar bipartite minimum degree 3, using s<=2 and d>=3 directly in the marginals gives FIDOM >= 2+1/max(2,a-3), with a the smaller part size if desired. This is a size-dependent strict gap, not the general cubic 5/2 conjecture.

## Stronger independent one-side criterion: minimal pair neighborhoods

Suppose G bipartite without isolates, and every inclusion-minimal neighborhood among {N(y):y in Y} has size 2. Let H be the simple graph on X whose edges are the distinct minimal pairs. Assume H has no isolated vertices (this extra hypothesis is necessary for the following proof). Then FIDOM(G)=2 if and only if there are x,x' and y as in Theorem A. No planarity hypothesis is needed.

Indeed a dual weight b_y can be transferred to a representative z of a minimal pair contained in N(y): any IDS containing y necessarily contains z, because all vertices of N(z) are excluded. Transfers preserve dual feasibility and the part total. Concentrate all b on minimal pair representatives and write b_e for the transferred mass. For any U which is a union of neighborhoods of Y-vertices, (X minus U) union {y:N(y) subseteq U} is an IDS, because each member of U is dominated by one of the contained neighborhoods. Thus b(E(H[U]))>=a(U). For U=e each b_e>=a(u)+a(v). Summing over e gives 1>=sum_x deg_H(x)a_x>=1. Therefore each pair inequality is tight and positive a_x occurs only at H-leaves. For such a leaf x, let x' be its unique H-neighbor. For every y adjacent to x take U=N(y). Now b(E(H[U])) equals the sum of a_v for positive leaves v whose leaf-neighbor also lies in U. This is <=a(U), and equality is forced. Since a_x>0, it follows that x' lies in N(y). Hence N(x) subseteq N(x'). A representative y_0 of the minimal edge xx' gives the required degree-two nested pair. Conversely the earlier hitting argument applies.

In particular, when every vertex on one side has degree two, remove duplicate pairs (which are false twins and do not affect FIDOM). Then the underlying simple graph H has no isolated vertices. FIDOM=2 if and only if H has a leaf. This resolves the entire one-subdivision equality subclass, including arbitrarily many shared degree-two twins.

## Source and verification

The precise original is Goddard–Henning, *Fractional Domatic, Idomatic, and Total Domatic Numbers of a Graph*, chapter (2021), Theorem 15 equality question (p. 11; https://people.computing.clemson.edu/~goddard/papers/fracDomaticChapter.pdf#page=11), with minimum degree >=2; distinguish Corollary 16's i(G)=n/2 equality. The source text was read; a bounded search found no exact prior version of the above one-sided closure criterion. This is not a definitive priority finding. Compare Agent 47's planar cube obstruction: it has degree-two vertices on both sides and common-neighbor multiplicity >=3 on each, so the new criterion is consistent with the obstruction. The unrestricted planar equality question remains open.

[FidomClosure41.lean](../FidomClosure41.lean) verifies the finite integer-scaled weighted inequality, support-restricted equality forcing a literal nested pair, the K33-free bridge and degree-two exactness, the literal IDS converse and multiset capacity upper bound. Compiled with Lean 4.36.0-rc2, --trust=0 --error=hasSorry -DwarningAsError=true: 13 printed declarations use only standard propext, Classical.choice, Quot.sound (or subsets). Rational scaling and LP duality, quantitative mixture, minimal-pair criterion and planarity implication are analytic, not claimed kernel-checked by this file. No change to complete-original verified count.
