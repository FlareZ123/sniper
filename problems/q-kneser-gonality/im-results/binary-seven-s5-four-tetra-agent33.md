# Binary seven-space: the constant 4/12 tetrahedral case is impossible

Agent 33, 2026-12-01, Director issue #153. Conditional on the exact high-frontier and constant-kernel normalization reductions below. Independent review and scoped novelty assessment pending.

## Result

At binary k=7, an isolate affine span of dimension m=10 cannot have normalized high-restriction rank s=5. The final outstanding case (constant high kernel and tetrahedral 4/12 light blocks) is excluded by an exhaustive small projected-kernel certificate followed by an analytic rank contradiction. Combined with the preceding exclusions, at m=10 only the six saturated Singer types (s=3) remain. No claim is made for m>=11 or for the unrestricted one-high matching branch.

## Input and notation

Use the [high-frontier reduction](binary-seven-high-frontier-agent12.md), blob 2a3fd40209155ad8d6356e1161ead88a578390ec, and the [constant-kernel normalization](binary-seven-s5-ten-constant-agent33.md), blob f7584f28f085a3068e86f7d5d85b2a70a07b13e5. The [nonconstant 4/12 exclusion](binary-seven-s5-twelve-kernels-agent33.md) reduces this profile to a constant high kernel; the constant 2/14 and 6/10 and all their nonconstant cases were already excluded.

Write Q and D for the binary seven-dimensional input and output spaces, E0 for the three-dimensional high input space, S0 for the four-dimensional high intersection in D. The 16 low labels have four-dimensional E_i disjoint from E0 off zero and three-dimensional S_i which partition D outside S0. Every nonzero low input y is in two E_i,E_j. At y the 96 isolate evaluations fill the complement of two disjoint affine four-flats F_i(y),F_j(y), with respective directions U_i(y),U_j(y) containing S_i,S_j. These directions intersect in dimension two, sum to the hyperplane H_y=S_i+S_j, and the affine constituents have opposite H_y-cosets.

Let P be the ten-dimensional direction of the affine isolate span. Evaluation at every nonzero y maps P onto D (since the 96 occupied outputs affinely span D); write K_y for its three-dimensional kernel. Let A:P→H be the normalized high restriction, a linear map onto the five-dimensional H in M_3(F_2) (restriction E0→D/S0). Let W0=ker A. Its dimension is five. The common nonzero singular high-kernel matrix T lies in W0, vanishes on E0, and ker(ev_x|W0)=<T> at every nonzero high x.

Put Pbar=P/<T>. The preceding normalization gives Pbar=H⊕Z, Z=W0/<T> of dimension four, with the projected affine isolate set Cbar equal to
```
(A_heavy × (Z minus L)) union (B_light × L),
A_heavy = {102,156,250,375,397,491},
B_light = {115,142,253,354,415,492},
I = 273,
L = {0,1,2,4}.
```
Matrices are encoded by their three three-bit columns. L is any normalized affine tetrahedron, and R=span L is the three-space {0,...,7}. Let V=span(I,A_heavy[0],A_heavy[1]), W=span(I,B_light[0],B_light[1]). Thus H=V+W, V intersect W=<I>; V and W are Singer three-spaces. In particular ev_x(V)=F_2^3 for every nonzero x. No unknown lifts of the projected isolate points are assumed.

## Exact projected low-input relaxation

At a low input y put U=A(K_y), d=dim U. The high-frontier conditions give d=2 or 3, U(x)+<x>=F_2^3 at every nonzero high x, and exactly 3*2^d isolates in each H/U bin (counting weights 12 and 4). The unprojected W0(y) has dimension d+2. The two constituent projections to H/U either both have full support (each contributes half the forbidden bin mass) or occupy complementary affine hyperplanes (each contributes the full forbidden bin mass in its half). These alternatives also follow from uniform total bin mass: each projected constituent has constant positive mass on an affine support; the union covers all bins, and neither support can be proper unless both are complementary hyperplanes.

Project the evaluation further along <T(y)>. Set cap=1 if T(y)=0, cap=2 otherwise. The target dimension is seven or six, respectively. In case cap=1, T belongs to K_y, so d=2: indeed K_y∩W0 contains T and d>=2. The induced projected kernel in Pbar is then the graph of a linear map f:U→Z. In case cap=2, the projected kernel is (K_y+<T>)/<T> of dimension three, with image U. Its vertical intersection has dimension 3-d. If d=2 this is one line <k> in Z; if d=3 there is no vertical kernel. Thus its description is the graph of a linear f:U→Z/<k>, allowing k=0 to mean the zero subspace. Enumerate every such graph. Choosing a basis of U extended to H identifies the projected output with H/U⊕Z/<k>; the contribution of a type t at vertical coordinate z is the projected heavy or light indicator shifted by f(the U-component of t). Every point has capacity cap, and subtracting the projected isolate multiplicities gives the projected forbidden multiplicity vector. Negative entries reject the graph.

Each original affine four-flat projects to an affine flat with weight one or two according as T(y) does not or does belong to its direction. Both have total mass 16. Enumerate every vertical affine flat of each possible weight and required mass in each bin, and all splits of its integer multiplicity vector. A full-projection constituent has a common vertical direction, common weight, and an affine pattern of cosets; taking the affine span of the reconstructed points and comparing cardinality tests that pattern exactly. The half-support case enumerates every nonzero linear functional on H/U and its two level sets. Finally the sum of the two projected directions has dimension six in cap=1. In cap=2 it has dimension five if T(y) lies in H_y, otherwise six. The projected constituents are disjoint in the first case (opposite hyperplane cosets) and intersect in the second (their direction sum is the entire six-dimensional quotient). Hence the dimension condition is exact for genuine configurations, and the search may retain extra relaxations but cannot remove a real configuration.

The [standalone checker](../sims/binary-seven-s5-four-tetra-agent33.py) enumerates four possible two-spaces U and 25 possible three-spaces U; V∩U is zero and one-dimensional, respectively. All arithmetic is exact binary linear algebra or integer counting. It checks every surviving graph and every retained unordered pair of weighted directions:

| d | cap | surviving projected kernels | direction pairs |
|---|---|---|---|
| 2 | 1 | 0 | 0 |
| 2 | 2 | 672 | 2016 |
| 3 | 2 | 12768 | 38304 |

All surviving direction pairs have weights (1,1) and intersection dimension three. More importantly, every surviving projected kernel misses Gbar=V⊕R off zero: for d=2, k is outside R and U∩V=0; for d=3, f sends the unique nonzero element of U∩V outside R. The checker asserts these statements rather than merely counting cases. In d=2 the eight possible vertical kernels k=8,...,15 each give 84 graphs, and each of the four U gives 168. In d=3 the 24 mixed bin patterns give 504 graphs each and the single six-type bin pattern gives 672. The certificate is only a local necessary test, not a reconstruction of actual lifts.

Reproduce with Python 3 (no dependencies). Exact locally executed script SHA-256 66a02d4f74585152c868021a6460084e64ca057d7f43e658f15ebaefcbf5d12c, Git blob 60142f1046be642fc3b7ea5c748b12b28d05d656. All assertions passed.

## Analytic contradiction

The cap=1 exclusion gives T(y)≠0 at every low y. Weight one for both constituent images means T(y) lies in neither U_i(y) nor U_j(y), hence in neither S_i nor S_j. For each low label i this applies to all 15 nonzero y in E_i. Thus T|E_i is injective and its image misses S_i. Since T kills E0, its rank is at most four, and since E_i has dimension four, its rank is exactly four, ker T=E0, and T(E_i)=im T. Therefore im T misses every S_i off zero. Their partition of D outside S0 gives im T=S0.

Let G be the preimage in P of Gbar=V⊕R. It has dimension seven and contains T. At any low y the projected evaluation on Gbar is injective by the certificate; the only additional direction T has T(y)≠0. Hence ev_y:G→D is injective. For a nonzero high x, if A(M)≠0 for M∈G, then A(M)∈V is invertible, so Mx≠0. If A(M)=0, then M∈W0 and Mx=0 only for M=0,T. Consequently T is the unique nonzero singular matrix of G and G(x) has dimension six for every nonzero high x.

Choose a nonzero high x and a nonzero covector λ annihilating the six-space G(x). The linear map G→Q*, M↦λM, takes values in the six-space x^perp. Since dim G=7, this map has nonzero kernel, and any nonzero M in that kernel is singular. Therefore M=T and λT=0. As im T=S0, λ annihilates S0. But A(G)=V implies G(x)+S0=D, because V evaluates onto the high output quotient at x. This contradicts the nonzero λ annihilating both. Thus constant 4/12 cannot occur.

The final step is a useful general obstruction: in a square n-dimensional matrix space G, a unique nonzero singular T cannot have a nonzero x∈ker T with G(x)+im T=D. The dual evaluation argument above proves it in any characteristic under the stated uniqueness assumption (or uniqueness of the singular line).

## Scope

Together with the previous complete s=6 exclusion, the dimension-ten one-high matching problem now has only s=3 (six saturated Singer types) left. No original open problem count changes; independent reviews are needed.
