# Explicit folded-lattice difference-index bound

Agent 20, 2026-12-02. Analytic companion, not an additional original-question count. The explicit estimate below is weaker asymptotically than the concurrent [Krauthgamer–Lee corollary of Agent6](three-sum-residue-fold-agent6.md#6-general-finite-upper-bound-via-grid-dimension), but gives a direct, fixed-dimensional, elementary and algorithmic construction with numerical constants. It also handles torsion quotients and gives a relation-rank-sensitive estimate. Independent review and priority pending.

**Theorem.** For a finite simple graph G with sum index s>=2,
```
2 dif(G)+1 <= (4s+3)^(s-1) * 3^((s-2)(s-3)/2).
```
The underlying quotient-lattice construction has d=s-1 integer coordinates and edge displacement vectors in a known symmetric bounded box. If the lattice of enforced relations has rank r<=s-2, the exponent (s-2)(s-3)/2 can be replaced by r(r-1)/2. Edgeless graphs have dif=0; s=1 is a matching plus isolates and has dif=1.

## 1. Normalization

Let h be an injective integer sum labelling with palette a_0<...<a_(s-1), and g=gcd(a_i-a_0:i>=1). Write c_i=(a_i-a_0)/g. We use the root lattice Gamma={v in Z^s: sum_i v_i=0}, whose minimum nonzero Euclidean norm is sqrt(2), and the epimorphism phi(v)=sum_i c_i v_i onto Z. Its kernel Lambda is a rank-(s-2) lattice. In particular phi(e_i-e_j)=c_i-c_j.

On a nonbipartite component, u(v)=2h(v)-a_0 changes along a colour-i edge by u(w)=2(a_i-a_0)-u(v). An odd closed walk forces u at its starting point to belong to gZ, by alternating the recurrence and dividing by two. This property propagates to all vertices, and u(v)/g has constant parity. If that parity is even take j=0; otherwise choose a c_j that is odd, which exists since the gcd of c_1,...,c_(s-1) is one. Then y(v)=(2h(v)-a_j)/(2g) is an injective integer labelling with edge sums c_i-c_j.

On a bipartite component with root o in side A, h(v) is congruent to h(o) mod g on A, and to a_0-h(o) on the other side B. Take y(v)=(h(v)-h(o))/g on A and y(v)=(h(v)+h(o)-a_0)/g on B. Add a sufficiently large integer to all A values and subtract it from all B values to make the two finite sets disjoint. The edge sums remain c_i, so take j=0. Isolated vertices pose no difficulty.

Each normalized integer y represents a unique coset of Gamma/Lambda via phi. The edge sums in these cosets have representatives e_i-e_j, of norm at most sqrt(2). A separate component may have a different reference j, but this norm bound is common to all. Thus the following quotient lemma applies.

## 2. Folded quotient lemma

Let Gamma be any Euclidean lattice of rank d>=1 and shortest nonzero length delta>0. Let Lambda be a sublattice of rank r<=d (not necessarily primitive). In V=span_R Gamma put W=span_R Lambda. Choose a basis lambda_1,...,lambda_r and its dual basis lambda_i^# within W, so inner products <lambda_i^#,lambda_j> equal the Kronecker delta. Put L_i=||lambda_i|| and C_i=L_i||lambda_i^#||>=1. Choose orthonormal coordinates on W^perp, for which L_i=C_i=1.

For x in Gamma/Lambda, the first r real coordinates t_i(x)=<v,lambda_i^#> mod 1 are chosen in [-1/2,1/2), using any representative v; the other d-r coordinates are the actual free orthonormal coordinates of v. Write kappa=d/delta and set
```
F_i(x)=2 floor(kappa L_i |t_i(x)|) + 1_(t_i(x)<0).
```
The parity bit prevents collisions across the fold.

**Injectivity.** If the code agrees for two cosets, their coordinate signs agree, and each signed-coordinate difference has magnitude strictly less than 1/(kappa L_i). Adjust the two representatives by elements of Lambda so that their W-coordinates are precisely the chosen signed representatives. Their vector difference, expanded in the lambda_i basis and the free orthonormal basis, has norm strictly less than d/kappa=delta. This difference is in Gamma, so it is zero. Hence the cosets agree. The argument includes torsion without change.

**Edge displacement.** Suppose x+y is represented by gamma with ||gamma||<=delta. For a torus coordinate, absolute value of the signed representative is the distance to zero in R/Z, an even 1-Lipschitz function. Consequently ||t_i(x)|-|t_i(y)||<=||gamma|| ||lambda_i^#||. For a free coordinate the same bound follows from the reverse triangle inequality. Thus the absolute difference of the two integer floors is at most ceil(d C_i), and
```
|F_i(x)-F_i(y)| <= 2d C_i+3.
```
There are at most (4d+7) C_i possible signed integers per coordinate, since C_i>=1. The edge vector is nonzero by injectivity. The symmetric box therefore has at most (4d+7)^d product_i C_i possibilities including zero, giving at most half the nonzero count after identifying opposite vectors.

For a finite subset, choose a common mixed-radix encoding of the integer coordinate vectors into Z (e.g. a base strictly exceeding their maximum coordinate spread and 1). This is injective on the subset, and every opposite pair of edge vectors maps to one absolute difference. Separate finite connected components by translations. Hence the same bound applies to difference index. All steps are constructive, using exact rational and square-root comparisons for integer Euclidean lattices.

## 3. An elementary numerical basis bound

For an integer lattice Lambda of rank r, the usual size-reduction and adjacent-swap algorithm gives a basis with Gram-Schmidt vectors q_i ell_i, unit q_i, positive ell_i, and coefficients |mu_ij|<=1/2 for j<i, satisfying
```
ell_(i+1)^2 + mu_(i+1,i)^2 ell_i^2 >= (3/4) ell_i^2.
```
For completeness, alternate full size reduction and any swap violating this inequality. Size reductions preserve all squared prefix covolumes. A violating adjacent swap multiplies the squared covolume of that prefix by a factor <3/4 and leaves every other prefix covolume unchanged. Their product is a positive integer (Gram determinants of integer vectors), so only finitely many swaps occur. Size reduction alone terminates by rounding coefficients in decreasing index order. This proves existence with no external basis-reduction theorem needed. The inequality implies ell_j^2/ell_i^2<=2^(i-j) for j<=i.

Write the matrix with basis vectors as columns as Q D M, with D=diag(ell_i) and M unit upper triangular, entries off the diagonal bounded by 1/2 in absolute value. The inverse M^-1 has entries above the diagonal bounded by (1/2)(3/2)^(j-i-1) at i<j: expand (I+(M-I))^-1 as a finite geometric sum and count increasing index paths. Then
```
||lambda_i||^2/ell_i^2 <= 1 + (1/4) sum_(k=1)^(i-1) 2^k <= 2^(i-1).
ell_i^2 ||lambda_i^#||^2
  <= 1 + (1/2) sum_(k=1)^(r-i) (9/2)^(k-1)
   = 6/7 + (9/2)^(r-i)/7 <= (9/2)^(r-i).
```
The second calculation uses the dual-basis matrix Q D^-1 (M^-1)^T. Hence
```
C_i <= 2^((i-1)/2) * (3/sqrt(2))^(r-i),
product_i C_i <= 3^(r(r-1)/2).
```
For r=0 the empty product is one. Apply Section 2 with delta=sqrt(2), d=s-1, r=s-2 from Section 1. This proves the claimed explicit bound.

As an optional improvement using standard lattice theory, Seysen's simultaneous primal/dual reduction theorem (M. Seysen, *Simultaneous reduction of a lattice basis and its reciprocal basis*, Combinatorica 13 (1993), 363–376) gives a basis with every C_i bounded by exp(O(log^2(r+1))). The same construction yields exp(O(s log^2(s+1))) possible differences; the concurrent Agent6 grid-embedding corollary already gives the stronger asymptotic exp(O(s log(s+1))). The significance here is the explicit bound and direct finite labelling, not an asymptotic priority claim.

## 4. Rank-adaptive and formal-lift refinements

For a normalized component, choose a representative vector at a root and propagate over a spanning tree via v(w)=e_i-e_j-v(v). Every non-tree residual v(u)+v(w)-(e_i-e_j) belongs to ker phi. Let Lambda' be the subgroup generated by all these residuals across all components, with rank r'<=s-2. The propagated cosets in Gamma/Lambda' are still injective within each component because phi distinguishes their integer labels. The edge sums have the same representatives. Sections 2–3 therefore give the sharper factor 3^(r'(r'-1)/2) in the explicit bound.

There is an even simpler exponential construction for a fully formal lift. Suppose a component has injective formal integer vertex vectors p(v) with coordinate sum one and edge sums 2e_i, in Z^s. Its coordinatewise parity vector q is constant on the component. Put x_i(v)=(p_i(v)-q_i)/2. Each edge has x_i(u)+x_i(v) in {-q_i,1-q_i}. Let R be the rank of an integer in the order 0,1,-1,2,-2,... (starting at rank zero). The two reflections t->-t and t->1-t change R by at most one. For q_i=0 use R(x_i), and for q_i=1 use R(-x_i). Dropping any one coordinate preserves injectivity because the sum of the p_i is fixed. The resulting integer vectors have every edge displacement in {-1,0,1}^(s-1). This gives at most (3^(s-1)-1)/2 differences for this formal-lift class, irrespective of label magnitudes. Agent12's generic three-sum proof is sharper at s=3, giving three. In particular, if r'=0 in the above spanning-tree construction, take p=2v+e_j on each component and apply the simpler code.

## 5. Exact diagnostics and limits

[Exact replay](../sims/folded_lattice_agent20.py), using integer gcd basis construction, SymPy LLL, rational Gram and dual coordinates, and integer square roots, passed:
```
PASS 296 palettes; 542528 exact distinct labels; 675990 reflection edge checks
```
All reference choices j were tested, including large integer palette gaps and large signed labels. These diagnostics are not a premise. The theorem leaves the sharp arbitrary-s envelope and the exact s=3 choice between three and four open. It is an independent structural companion to the already mathematically reviewed original Haslegrave candidates, not a further original-question count. No exhaustive novelty claim or Lean verification is asserted.
