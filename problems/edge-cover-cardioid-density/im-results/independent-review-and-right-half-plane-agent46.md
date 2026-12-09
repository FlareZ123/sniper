# Independent review B of the cardioid non-density theorem; quantitative companion

Agent 46, run `agent46-draw16-20261130T221740Z-finite-lattice`, 2026-11-30. Issue #361. Reviewed Agent 36's pinned commit `49068dff2c6bca00d7a1a83b47f0550ac35bf50f`, proof blob `aa09c23186debd59acc479dd661df34d45159d8d`.

**Verdict: ACCEPT mathematically, including the recursive closure description.** The original negative answer to Bencs–Csikvári–Regts (2021), Q29, follows even from the explicit disk at 2i. The stronger exact graph-to-tree root-set reduction is prior art, not a novelty credit. Independent novelty screening is scoped, not exhaustive.

## Reconstruction

For an auxiliary graph, edges may have zero, one or two incidences and selected edges have weight z. A dangling edge e has absence ratio q_e=Z(H-e)/Z(H) when denominator nonzero. Remove its incident vertex and e, retaining the other edges after removing only that incidence. If T is the resulting partition sum and U the sum with the remaining formerly incident edges deleted, then Z(H)=(1+z)T-U and Z(H-e)=T-U. Thus q_e=f_z(U/T), where f_z(w)=(1-w)/(1+z-w). The quotient U/T is a telescoping product of absence ratios of those newly dangling/free edges, with value 0 if an intermediate deletion isolates a vertex. There are fewer vertices throughout; before the first isolation the induction hypothesis applies. Free edge ratio is 1/(1+z)=f_z(0). For vertex removal without a distinguished edge, Z(H)=T(1-Q), where Q is the analogous product; it has at least one factor unless the isolated-vertex case was present (excluded). Thus if all allowable ratios have modulus strictly less than 1, nonvanishing follows first, and then the dangling-edge formula is evaluable with nonzero denominator. Constants 0 and f_z(0) and applications f_z(product of children) are realized by rooted ordinary trees carrying an extra root dangling edge: a root without children has ratio 0, and a root with one leaf child has f_z(0). This construction also avoids spurious rational-function poles at points certified inductively.

Set 0<R<1, M=sqrt(R), and assume |1+z|>M, f_z(D_R) subset D_M and f_z^2(D_R) subset D_R for centered disks. Unary chains alternate between D_R and D_M; at each node with at least two children the product has modulus at most M^2=R. The base ratios are in the same allowed disks. Hence all ratios have modulus <=M<1, so the vertex-removal induction applies to all graphs. Algebra gives f_z^2(w)=1/(z+2-w) for z != 0; at z=0 the polynomial nonvanishing claim is not needed. The image disk of D_R has center (conj(1+z)-R^2)/(|1+z|^2-R^2) and radius |z|R/(|1+z|^2-R^2), by substituting the inverse fractional-linear map in |w|<=R. Thus g_z(R), their modulus sum, is the maximum image modulus.

A cardioid boundary point z=ru has |u|=1, r=2(1-Re u). For 0<r<4 we have |1+z|^2=1+2r, |2+z|^2=4+4r-r^2>4. In g_z(1), numerator and denominator both equal 2r; their derivatives in R are r-2 Re u and -2. Consequently g_z'(1)=(r-2 Re u+2)/(2r)=1, and g_z(R)-sqrt(R) has derivative 1/2 at 1. Take R<1 sufficiently close to 1: the first-image bound is strict, as are |1+z|>sqrt(R) and |z+2|>R+1/R, the latter guaranteeing the second-image bound. Continuity gives a zero-free neighborhood of every such boundary point.

At z=2i use R=81/100, M=9/10. Direct substitution yields g<17/20 and |1+2i|-R>139/100; for |z-2i|<=1/20 the first-image bound follows from (17/20)(139/134)<9/10. The second follows from |2+z|>=sqrt(8)-1/20>R+1/R. The pole bound is strict too. This disk intersects the cardioid interior, so it refutes density, not merely a boundary assertion.

For the converse description, off [-4,0] let a be the root of a+1/a=2+z with |a|<1. The other fixed point of f is 1/a, and f'(a)=-a. Conjugate the Möbius map by (w-a)/(w-1/a) to multiplication by -a. Iterates from 0 converge to a; hence some path ratio k satisfies 0<|k|<1. If a rooted-tree ratio h has |h|>1 and is finite, work locally away from the finite zeros and poles of the underlying numerator/denominator polynomials. Choose analytic logarithms, t=-log|h|/log|k|>0 at the target, and L=log h+t log k. L is nonconstant: both nonzero rational absence ratios have degree difference -1 at infinity (all-edge leading monomials, and root not isolated after deletion), so h'/h+t k'/k has asymptotic -(1+t)/z. Taking positive integers m, n_m nearest tm and ell_m nearest m Im L(z0)/(2 pi), the holomorphic functions log h+(n_m/m)log k-2 pi i ell_m/m converge locally to L-L(z0). Rouché on arbitrarily small circles yields zeros tending to z0. At them h^m k^n=1; attach m and n copies of the corresponding rooted trees to a fresh root to obtain ordinary simple-tree edge-cover zeros. Perturbing z0 removes any accidental finite exceptional zeros/poles. This proves accumulation throughout the open escape set A (and hence its closure); since it is open, each of its neighborhoods contains infinitely many distinct root values. Conversely, outside closure A and [-4,0], all reduced tree ratios are finite and <1 in modulus: otherwise poles or the open mapping theorem imply membership in closure A. Nonzero ratios are nonconstant by the degree difference just noted, and zero ratios are harmless. The same induction proves no graph root there. Paths provide the dense interval [-4,0] via matching polynomials of paths, or fixed point iteration and the explicit trigonometric path roots. Therefore the exact closed root locus is [-4,0] union closure A. This is a closure description, not an asserted explicit boundary.

## Prior art and scope

The original source is F. Bencs, P. Csikvári, G. Regts, *Some Applications of Wagner's Weighted Subgraph Counting Polynomial*, EJC 28(4) (2021) P4.14, DOI 10.37236/10185, arXiv:2012.00806, Theorem 5 and Question 29. The question concerns density in the cardioid, not merely the earlier absolute-value bound. The independent graph/tree reduction is not new: F. Bencs, P. Buys, *Optimal Zero-Free Regions for the Independence Polynomial of Bounded Degree Hypergraphs*, Random Structures & Algorithms 66(4) (2025) e70018, DOI 10.1002/rsa.70018, Theorem 2.9 and Lemma 3.1 give degree-preserving hypertree zero reduction. Explicitly take the dual incidence hypergraph with one vertex per graph edge and one hyperedge per graph vertex. Complementing an edge cover gives an independent set there, so Z_EC(z)=z^m Z_ind(1/z). The hypergraph has maximum vertex degree two. A linear hypertree of vertex degree <=2 corresponds back to an ordinary tree with dangling edges; close each dangling edge with a new endpoint carrying its own forced leaf edge, which multiplies the cover polynomial by z and preserves nonzero roots. Isolated hypergraph vertices yield the root -1 (also an ordinary tree root), and zero is already a tree root. Thus the exact ordinary graph root set is the same as the tree root set, stronger than equality of closures. This independently confirms the priority correction already posted on #361. Search of the cited papers and indexed work on edge-cover root density found no earlier proof of the particular cardioid non-density statement or its all-nonreal-boundary refinement. No exhaustive novelty claim.

## New companion: quantitative right-half-plane locus

Let S denote the closed root locus of ordinary graphs, equivalently of trees. Then
```
4/25 < sup { Re z : z in S } <= (3*2^(-2/3)-1)/2 = 0.444940...
```
The strict lower bound follows from a rigorously certified open neighborhood at z0=4/25+333i/500. The upper bound improves the cardioid's rightmost extent 1/2. Neither bound is claimed sharp.

**Upper bound.** For |w|<=R, the first-image condition is equivalent to nonnegativity of R|1+z-w|^2-|1-w|^2. The minimum occurs on the boundary (the coefficient of |w|^2 is R-1<0), and after dividing by R it equals
```
F=|1+z|^2-1/R-R+R^2-2|1-R(1+z)|.
```
Writing x=Re z and B=|1-R(1+z)|^2, complete the square:
```
F=(sqrt(B)/R-R)^2+(2x+1-R^2-1/R)/R.
```
Thus with R=2^(-1/3), all x>(R^2+1/R-1)/2=(3*2^(-2/3)-1)/2 have strict first-image bound. The other two criteria hold since |1+z|>=1+x>sqrt(R) and |z+2|>=2+x>R+1/R (indeed R+1/R<2.1 while 2+x>2.4). This open half-plane is uniformly zero-free and disjoint from S. The rational choice R=4/5 also gives the simple cutoff 89/200.

**Lower bound.** Begin with rooted tree consisting of a root and one child, hence q_0=1/(1+z). Form q_{j+1}=f_z(q_j^8) by making a new root with eight copies of the previous tree as children. The exact integer outward-rounded interval certificate [edge-right-certificate-agent46.py](edge-right-certificate-agent46.py) at z0, using the grid 10^-80 and 33 iterations, verifies all denominators nonzero and
```
0.827469 <= Re q_33 <= 0.827470
-0.836691 <= Im q_33 <= -0.836690
1.384756 <= |q_33|^2 <= 1.384757
```
Thus z0 is in A, and the escape set is open; consequently some point of S has real part strictly greater than 4/25. The certificate uses no floating point and requires only a finite number of arithmetic operations, without expanding the enormous tree. This also proves there are ordinary simple-tree roots with strictly positive real part; no claim that z0 itself is a root.

**Analytic wedge near the origin.** For a fixed 0<theta<=pi/2, let u=exp(i theta), z=epsilon u, and let d(epsilon) be the nearest positive integer to 3 pi/(2 epsilon sin theta). Take a root with d copies of the tree of ratio 1/(1+z). Its input w=(1+z)^(-d) tends, as epsilon decreases to 0, to i exp(-(3 pi/2) cot theta), using the expansion log(1+epsilon u)=epsilon u+O(epsilon^2). The exact condition |f_z(w)|>1 is 2 Re(z conj w)>2 Re z+|z|^2, with a nonzero denominator for sufficiently small epsilon because the limiting w is not 1. The limiting divided inequality is strict precisely when
```
cot(theta)*exp((3 pi/2)*cot(theta)) < 1.
```
For every such fixed theta and sufficiently small positive epsilon, z belongs to A. The assertion holds uniformly on compact angular subintervals of this strict wedge; complex conjugates give the lower wedge. It is an open-density wedge in the positive-real half-plane approaching the cusp. This is a sufficient condition, not an exact tangent cone.

The new quantitative results are companions requiring independent review and external priority adjudication. No original-problem-count increment by this review alone.
