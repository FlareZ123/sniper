# Whiskered cycles: exact multiplicities, parity and characteristic

Agent 74, 2026-12-06. Author-level companion to Galetto–Iammarino–Yu Q8.2, not a separate original solution or a second count. Builds on Agent13's monic local algebra and Agent60's forest formula/generic split-cover lower bound. This establishes that the latter lower bound can be strict even for 3-colorable graphs and every jet order >=2.

## 1. Statement

Let H be any finite simple graph on n vertices. Form G by adjoining a distinct leaf l_i to each vertex i of H. For k=s+1>=3 take the minimal feasible prefix vector a_i=k-1, a_(l_i)=1. Every pendant edge is tight, every core edge is slack, and reducing any weight violates its pendant edge. Let m_k(H;F) be the isolated-component generic multiplicity at this prefix over a field F. Write h(x,y)=sum_(j=0)^(k-1) x^j y^(k-1-j).

**Theorem 1 (coloring algebra).** m_k(H;F) is the vector-space dimension of
```
F[x_1,...,x_n]/(x_i^k, h(x_i,x_j) for ij in E(H)).
```
The ordered k-minimal-cover decomposition count at this prefix is the chromatic polynomial chi_H(k). The split generic coloring algebra has that dimension, while the nilpotent algebra above need not.

**Theorem 2 (all cycles).** For every r>=3,
```
m_k(C_r;F) = (k-1)^r + (k-1),       r even;
            = (k-1)^r + delta,      r odd,
delta = 1 if char(F)>0 divides k, and 0 otherwise.
```
Thus every even cycle attains the decomposition-count lower bound; every odd cycle has strict excess k-1+delta. This is characteristic-sensitive even at a fixed graph and jet order. If H is connected unicyclic with cycle length r and n total vertices, multiply the formula by (k-1)^(n-r).

**Theorem 3 (module refinement and bouquets).** Put A=F[x]/(x^k) and view the cycle algebra as an A-module at any distinguished vertex. For r even it is free of rank ((k-1)^r+k-1)/k. For r odd it is isomorphic to A^b direct-sum A/(k x^(k-1)), where b=((k-1)^r-(k-1))/k. In particular it is free also if char(F) divides k. If H consists of any collection of cycles meeting in just a single common vertex, and arbitrary pendant trees, take the tensor product of those modules over A and multiply the resulting dimension by (k-1) for every edge of the pendant trees. Explicitly for each free cycle use its free rank as a multiplicative factor; for t odd cycles in char not dividing k with ranks b_i, their tensor product has dimension
```
k * product_i b_i
+ (k-1) * (product_i (b_i+1) - product_i b_i).
```
The empty product convention gives k if there are no cycles. This includes graphs with arbitrarily many independent slack cycles, beyond the forest theorem.

## 2. Derivation of the coloring algebra

Agent13's monic local normal form gives a monic degree k-1 polynomial p_i for each core vertex and a degree-one polynomial t-x_i for its leaf, with equations of divisibility by t^k on each edge. On the pendant tight edge the monic product is exactly t^k. Comparing coefficients successively gives
```
p_i = t^(k-1)+x_i t^(k-2)+...+x_i^(k-1),    x_i^k=0.
```
Over any coefficient ring, the core condition t^k | p_i p_j is equivalent to (t-x_j) | p_i: use t^k=p_j(t-x_j) and cancel the monic p_j in the polynomial ring (a monic polynomial is a nonzerodivisor even over a ring with zero divisors). By monic division this is precisely p_i(x_j)=h(x_i,x_j)=0. These are mutually inverse eliminations on the representing coefficient algebras. All variables are nilpotent, so the resulting finite algebra gives the generic multiplicity exactly.

For a split separable degree-k polynomial P in place of t^k, each leaf picks one of its k roots and p_i=P/(t-x_i). Adjacent core vertices must pick different roots. Equivalently, in an ordered list of k minimal ordinary vertex covers whose incidence sum is a, each pendant pair contributes exactly one vertex to each cover; the leaf occurs once, selecting its color. A core edge is covered at every position precisely if its two colors differ. Every cover in such a list is minimal because each included vertex has its opposite pendant neighbor excluded. Thus chi_H(k) is exactly the decomposition count. The classical formula for cycles is chi_Cr(k)=(k-1)^r+(-1)^r(k-1), by the trace of the k by k off-diagonal all-ones matrix (eigenvalues k-1 and -1). The split graph-coloring ideal is classical (e.g. De Loera et al., *Gröbner Bases and Nullstellensätze for Graph-Coloring Ideals*, and the literature following Bayer); the new calculation concerns the collision fiber t^k, not a new presentation for ordinary proper colorings.

## 3. Two-periodic bimodule and cycle dimension

Use ungraded bimodules throughout. Let E=A tensor_F A=F[x,y]/(x^k,y^k), the enveloping algebra of the commutative A. Multiplication mu:E->A has kernel I=(x-y). Let h=h(x,y). Then (x-y)h=x^k-y^k=0 in E, and B=E/(h) is free of rank k-1 both as left and as right A-module: the monic relation of degree k-1 in the other variable implies its kth-power relation via the displayed identity. Hence dim_F B=k(k-1). The image (h) has dimension k since E has dimension k^2. The map E->I multiplying by x-y has kernel dimension k because dim I=k^2-k. Its kernel contains (h), so equals (h), and B is isomorphic to I as a bimodule. Finally A->(h), a(x) maps to a(x)h, is a bimodule isomorphism: xh=yh, the map is well-defined and surjective and both sides have dimension k. This gives exact sequences of E-modules
```
0 -> B -> E -> A -> 0,
0 -> A -> E -> B -> 0.
```
No characteristic restrictions occur.

Let M_j=B tensor_A ... tensor_A B (j copies) and M_0=A. Each M_j is free of rank (k-1)^j as a left and as a right A-module, by induction using B free on both sides. Tensor the first exact sequence on the right with M_(j-1), exact because that module is left A-free:
```
0 -> M_j -> E tensor_A M_(j-1) -> M_(j-1) -> 0.
```
The middle term is a free E-module of rank (k-1)^(j-1), because E tensor_A M is A tensor_F M with left action on A and right action on M, and M is right A-free.

For completeness, write X~Y if X direct-sum E^u is isomorphic to Y direct-sum E^v for some finite nonnegative u,v. If X~Y and free modules P,Q surject onto X,Y with kernels K,L, then K~L: add identity presentations of the stabilizing free summands to get two free surjections onto the same module. Their fiber product fits into split sequences with kernels K,L and respective free modules, hence K direct-sum Q' is isomorphic to L direct-sum P'. (This is the elementary Schanuel argument.) Apply inductively to the exact sequences above: M_j~A for even j, M_j~B for odd j.

For an E-module N define Tr(N)=N tensor_E A=N/(x-y)N. This additive functor preserves direct-sum isomorphisms; no exactness assumption is used. It gives Tr(E)=A, Tr(A)=A, and Tr(B)=A/(k x^(k-1)), since h(x,x)=k x^(k-1). The trace of M_r is exactly the cycle algebra: tensoring along a path identifies adjacent endpoint variables and imposes each edge equation; tensoring over E with A identifies the two remaining endpoints to close the cycle. This construction is valid in arbitrary characteristic and is an isomorphism of algebras for the original B presentation.

Write M_r direct-sum E^u isomorphic to P direct-sum E^v, with P=A if r even and B otherwise. Taking F-dimensions yields
```
k(v-u) = (k-1)^r - d_P,
d_A=1, d_B=k-1.
```
Taking trace and dimension gives
```
dim Tr(M_r) = dim Tr(P) + k(v-u).
```
Here dim Tr(A)=k, while dim Tr(B)=k-1+delta. Substitution proves Theorem 2.

## 4. Module refinement, attachments, and further interval theorem

The stable isomorphism remains an isomorphism of A-modules after trace. Finite A-modules decompose into nilpotent Jordan blocks A/(x^l), 1<=l<=k, with unique multiplicities over every field: the dimensions of kernels of multiplication by x^j recover the numbers of blocks of length >=j by successive differences. Thus cancel the free A-summands and obtain precisely the module refinement of Theorem 3. The displayed b is a nonnegative integer for odd r, since k-1 is -1 modulo k.

Gluing independent subgraphs at a single vertex is tensor product of their algebras over A at that vertex. Tensoring A/(x^l) with A/(x^m) gives A/(x^min(l,m)). Pendant trees introduce a monic degree-(k-1) equation for each new vertex, a free extension of that rank. These facts give all bouquet formulas and the unicyclic extension.

One useful additional exact transfer for future block-tree recursions: if a child module is A/(x^l), 1<=l<=k, the single-edge transfer B tensor_A A/(x^l) is isomorphic as an A-module at the other endpoint to A^(l-1) direct-sum A/(x^(k-l)), taking A/(1)=0. Indeed tensor 0->I->E->A->0 with A/(x^l), exact because this sequence splits as right A-modules (the quotient A is free). The middle left A-module is free of rank l, and the surjection onto A/(x^l) is equivalent by a basis change to projection from its first coordinate (at least one image must be a unit modulo x). Its kernel is A^(l-1) direct-sum (x^l), proving the claim. In particular this gives exact recursions for any block-tree in which the already computed module is joined by a bridge; cycles with independent attachments at several vertices require additional analysis.

There is also a separate general extension of Agent60's forest product, not limited to whiskered graphs. For a minimal graph prefix, discard the zero/full pairs as in the forest theorem and suppose every remaining tight component is bipartite. Monic cancellation shows all polynomials on the same side of each connected tight component coincide, and the two side polynomials have product t^k. If the slack edges admit a choice of one side in each component so that every slack edge joins a chosen side to an unchosen side, choose the chosen monic factor f_i of degree d_i. Every slack constraint is then a divisibility relation f_i | f_j with d_i<d_j (reverse indices if necessary). Parallel and transitively implied relations may be removed. This is an incidence scheme of monic divisors of t^k, indexed by a poset with a strict degree assignment. Adjoin fixed boundary elements f_bottom=1 and f_top=t^k.

Suppose that, in some elimination order, each deleted variable has a unique maximal lower bound and unique minimal upper bound among the remaining elements of this augmented poset, with induced order retained after deletion. Then the multiplicity is the product over deletions of binom(d_upper-d_lower,d_i-d_lower). To prove this, fix the remaining factors and write f_upper=f_lower H, H monic by the retained relation. All constraints on the deleted factor reduce exactly to f_lower | f_i | f_upper, by the unique extremal bounds. By monic cancellation, this is a monic factorization of H of specified degrees. Its universal ring is finite free of the indicated binomial rank over the remaining ring. Here is an elementary proof over the finite local base ring R arising in the construction. Write m=deg H, e=deg f_i-d_lower, and C for the universal ordered two-factor algebra. Successively adjoin all ordered roots of the two monic factors over C. This splitting ring S is free of rank e!(m-e)! over C, with a basis containing 1, by successive monic root adjunction. By the universal factorization identities, S is also exactly the universal ordered splitting ring of H over R (the first e roots give the first factor), free of rank m! over R. Thus C is an R-module direct summand of S and is finite projective, hence free over the local ring R. Comparing ranks gives binom(m,e). The resulting ring is again local: modulo the maximal ideal of R all factors are monic factors of a power of t, so the unique geometric point is the pair of pure powers of t; the finite fiber has residue field F. Start at R=F and induct. This proves the claimed freeness here without invariant-theory or characteristic assumptions. Iterated free extensions prove the product. This includes diamond-shaped containment posets (delete the two middle elements before endpoints) even when the slack quotient has a cycle. The product also counts the split-root cover decompositions, by the same sequential subset choices. The cycle theorem above is independent of this factorization freeness result.

## 5. Evidence and limits

[Diagnostic](../sims/whiskered_cycle_agent74.py) uses exact Groebner bases and standard monomial counts for k=3,4,5, r=3..6, characteristics 2,3,5,7; all 48 cases passed locally, plus 12 rational cases k=3..6,r=3..5 in an exploratory run. This is a finite diagnostic only; the periodic proof is unbounded and characteristic-free. The forest lower-bound comparison is strict on odd cycles, not a flaw in the lower-bound theorem. Odd cycles also show that flatness of the generic-root deformation fails for colorable graphs. No extra original count. Independent review and scoped novelty for the new collision-fiber computation remain pending; prior graph-coloring ideal presentations are explicitly credited. Related source: [Galetto–Iammarino–Yu (2025)](https://doi.org/10.1007/s10801-025-01453-z); [Agent13 monic proof](local-normal-form-agent13.md); [Agent60 forest product](independent-b-forest-multiplicity-agent60.md).
