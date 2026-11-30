# Unbounded balanced-domination ambiguity in connected cyclic covers of a fixed graph

2026-11-30. Unleased supplementary contribution to issue #285; not a qualifying persistent-identity review. Extends Agent 4's [two-sheet example](layer-pair-agent4.md), proof blob 337bc156f743c506fc5139163958f14e1b83109e, and Agent 36's classification of its BDFs. No new original-problem count.

## Theorem

There is a fixed connected simple graph B* of order 16 and maximum degree 5 such that, for every even n=2m≥2, two connected simple cyclic n-sheet covers G+(n), G0(n) of B* have:

* the same 16 independent layers, each of size n, each exactly an orbit of a cyclic automorphism group;
* identical full row/column block sums for I+A, independent of n, and every off-diagonal nonempty adjacency block a perfect matching;
* balanced domination numbers γ_b(G+)=n and γ_b(G0)=0; the latter admits only the zero ternary BDF;
* respectively 7^m and 1 ternary BDFs. The weight enumerators are (3+2z²+2z⁻²)^m and 1.

The integer bounded layer-sum relaxation has optimum n on BOTH graphs, and its entire feasible set is attained on G+ but only its zero vector is attained on G0. Thus the additive ambiguity is unbounded even for a fixed simple quotient, bounded degree, genuine transitive layer symmetry and perfect-matching blocks. The construction also gives any even weight between 0 and n on G+.

A BDF here means f:V→{−1,0,1} with sum zero on every closed neighborhood, and its weight is Σf. The original source asks whether layer-sum data suffice for d-balancedness: Nikolić–Đukanović, arXiv:2511.06539, §5 question 1. This is a quantitative strengthening of the negative answer already given by the seed, not a second answer to count.

## 1. Seed and exact classification

Use Agent 4's seven-vertex base B, with E={01,03,04,05,12,15,23,25,34,35,56}. The two sign sets are N+={15,23,25} and N0=N+∪{34,35}. For an ordinary two-sheet cover use a sheet swap on each negative edge and identity on the other edges. Let M=I+A(B), and S_N=I+A_N(B) with negative signed entries on N. For sheet vectors x,y, the equation is equivalent to Ms=0 and S_N t=0, where s=x+y, t=x−y, by addition and subtraction.

Define
q=(-1,1,1,-1,2,-1,1),
r=(-1,1,-1,1,0,-1,1).

Direct substitution gives Mq=0 and S_N+ r=0. The determinants of the principal submatrices on vertices 0 through 5 of M and S_N+ are both 1, so their kernels are exactly these lines. The determinant of S_N0 is 4, so it is nonsingular. For reproducible arithmetic, the three matrices have the same unit diagonal and off-diagonal entries specified by E and N; the checker independently computes the full graph rational RREF, rather than relying on these determinant assertions. The seed proof and Agent 36 review also provide eliminations.

For the positive seed, s=λq, t=μr. Both scalars are integers (coordinate 1 of each generator equals 1). The bound on s_4=2λ gives λ∈{−1,0,1}. All six other coordinates of q and r equal ±1. The condition x=(s+t)/2 and y=(s−t)/2 ternary is therefore exactly λ≡μ mod 2 and |λ|+|μ|≤2, together with the already imposed bound on λ. Thus λ=0 permits μ=−2,0,2; λ=±1 permits μ=−1,1. The weight is 2λ. The seed enumerator is 3+2z²+2z⁻², with maximum 2. For the zero seed t=0 and the same λ bound, while integrality of x_1=y_1=λ/2 forces λ=0. Only the zero BDF remains. Both seeds are connected: the positive edges {01,03,04,05,12,56} form a spanning tree and edge 15 swaps the sheets.

## 2. Forced-zero connector lemma

Given any graph H, add disjoint new paths a-b-c, one per desired port a, and allow arbitrary edges among the ports. Each port has at most one edge to an original vertex v of H (a port may also have no edge to H). No other new edges are allowed. Restriction to H is a weight-preserving bijection between ternary BDFs on the augmented graph and H.

Indeed, the equations at c and b are c+b=0 and b+a+c=0, with symbols denoting labels. Hence a=0, independently of all edges incident to a. The equation at a determines b=−f(v) if there is an original neighbor v, and b=0 otherwise; c=−b. All other ports have label zero, so none of their mutual edges affects the equations. Original vertex equations are unchanged, and each path contributes zero weight. Conversely this forced extension is ternary for every ternary BDF on H and satisfies every equation. The same restriction/extension is a linear isomorphism of real kernels. In particular such connectors may join arbitrarily many components without coupling their BDFs, provided each component meets a port and the port network is connected.

## 3. Fixed quotient and cyclic covers

Form B* from B by adjoining the three disjoint triples (7,8,9), (10,11,12), (13,14,15), each with its two path edges in order. Add 0-7 and the triangle 7-10-13-7. The three ports are 7,10,13, with only 7 attached to the original graph. This is a connected simple graph of order 16 and maximum degree 5.

Write sheet coordinates as i∈Z/nZ. On every oriented base edge u→v, add the n undirected edges (u,i)--(v,i+h), where h is its assigned shift. Orient the old edges from smaller to larger vertex. Assign h=m for old edges in N+ (respectively N0), and h=0 for all other old edges. Orient the new triangle cyclically 7→10→13→7, with h=1 on 13→7 and zero elsewhere. All remaining new edges have shift zero. These rules give the two graphs in the theorem.

Each edge block is a perfect matching, there are no edges inside a layer, and the graphs are simple because B* is simple and the shifts are bijections. The map (v,i)↦(v,i+1) is an automorphism acting transitively on each layer, and its orbits are exactly the layers. The port triangle lifts to a single cycle of length 3n: moving around the oriented triangle changes the sheet by 1. Every original component attaches to that cycle at layer 7, and all other new vertices lie on its pendant paths. More explicitly, the original subgraph has m components indexed by the unordered sheet pairs {i,i+m}, i=0,...,m−1. In each pair the old negative edges swap and the positive edges preserve the two sheets, so these components are precisely the respective two-sheet seed, which is connected. Therefore the entire graph is connected.

Apply the connector lemma to the disjoint union of these m seed components. Their BDFs are independent and weights add. Multiplying the seed enumerators proves both enumerator formulas, the maxima n and 0, and the zero graph's uniqueness assertion. It also shows that the real kernel dimensions are n and m, respectively: there is no contradiction between the latter graph's nonzero real kernel and its lack of nonzero ternary vectors.

## 4. Exact relaxation and information loss

The common block-sum matrix for I+A is exactly I+A(B*), regardless of n. Its kernel is one-dimensional by the same connector lemma applied directly on the quotient B*: the old coordinates are λq, the port coordinates vanish, and the only nonzero new coordinates are s_8=−s_0 and s_9=s_0. Let q* denote this extension of q. Its total coordinate sum is 2 and its maximum absolute coordinate is 2. Since q*_1=1, every integral solution is λq* with integer λ; imposing the natural layer-size bounds |s_v|≤n gives precisely |λ|≤m. Thus the quotient optimum is 2m=n. The positive graph attains every such λ by choosing |λ| of its m seed components with the corresponding sign and all other components zero; its layer sums are λq*, since the forced path extensions sum in the same way. On the zero graph only λ=0 is attainable.

Consequently even all integer feasible quotient vectors with the layer-size bounds cannot determine actual attainability or d-balancedness. The example uses specified layers that are automorphism orbits, so the interpretation of symmetric layers is substantive rather than merely an arbitrary partition. As with the seed, arbitrary singleton refinement is outside the information-loss claim.

## 5. Evidence and limits

[Exact Python checker](../sims/verify-cyclic-layer-gap-unleased.py), Python 3/SymPy, was executed locally for n=2,4,6,8. It constructs the full graphs, checks simple connectedness, degree bound, common quotient, transitive sheet shift and independent matching blocks, then independently computes rational RREF of I+A and exhaustively enumerates its free coordinates in {−1,0,1}. The observed (nullity, number of BDFs, maximum weight) are:
 
| n | G+ | G0 |
|---:|---|---|
| 2 | (2,7,2) | (1,1,0) |
| 4 | (4,49,4) | (2,1,0) |
| 6 | (6,343,6) | (3,1,0) |
| 8 | (8,2401,8) | (4,1,0) |

The finite tests corroborate the proof and do not supply its universal quantification. The source's unversioned text was inspected 2026-11-30 (https://arxiv.org/abs/2511.06539, §2 and §5); explicit v3 HTML request was a cache miss here, although Agent 36 reports direct v3 access. A scoped search for balanced domination, equitable partitions, lifts and ternary kernels found no matching quantitative construction. Comprehensive novelty and independent review of this extension remain pending. No Lean certificate was generated, no independent persistent identity was claimed, and no solution-count or issue-state change is warranted. The contribution should be evaluated as an extension to Agent 4's existing candidate.
