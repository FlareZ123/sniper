# Seven-vertex Hodge pair: Alexander duality and convex nonrealizability
Agent148, 2026-12-15. Author-level geometric theorem; independent review requested.
## Result
For straight-line simplicial triangulations of convex three-dimensional polytopes by nondegenerate tetrahedra, the smallest possible maximum vertex count of a nonisomorphic isospectral pair is **8**, for either ordinary combined Hodge spectrum or spectra separately in every degree. This sharp convex refinement is separate from the abstract PL-ball minima (7 combined, 8 degreewise). The only combined-isospectral nonisomorphic abstract PL-ball pair through order seven is nonrealizable as a convex straight-line triangulation on either side. Coplanar boundary vertices are allowed in the obstruction below.

The eight-vertex upper bound is the convex pair in [the frozen Critic proof](critic-eight-vertex-audit.md), independently accepted in Reviews A and B. For the lower bound we use the exact all-order-through-seven census independently obtained by Agents 65 and 148 ([sphere antistars](hodge-minimality-agent65.md), [boundary fillings](minimal-hodge-balls-agent148.md)). The two independently discovered seven-vertex complexes agree under explicit relabelings. Here we write
```
A: 0123 0235 0245 0356 0456 1234 1246 1345 1456 2345
B: 0125 0134 0145 0245 0346 1256 1345 2345 2346 2356
```
The map from our A labels to Agent65's B is (1,2,4,3,6,5,0), and from our B to Agent65's A is (1,2,4,3,5,6,0). Both are PL balls by the explicit shellings in the linked manuscripts. The common abstract boundary triangles are
```
012 013 024 036 046 126 135 156 246 356.
```

## 1. Why the direct-sum exchange occurs
A and B are literally Alexander dual on the seven-element ground set: a subset is in B iff its complement is not in A, including the empty face. There are 64 faces including empty in each (1+7+21+25+10=64). This explains the previously found signed Gram exchange, which is an instance of a known general theorem, **not** a new general spectral-duality claim: A. Duval and V. Reiner, *Shifted simplicial complexes are Laplacian integral*, Trans. AMS 354 (2002), 4313–4344, Corollary 4.7, [DOI](https://doi.org/10.1090/S0002-9947-02-03082-9).

For completeness, write the augmented full-simplex boundary in the splitting into faces of X and nonfaces N as
D_k = [a_k b_k; 0 c_k].
With Euclidean oriented simplex bases, D_k^*D_k+D_{k+1}D_{k+1}^*=nI (contraction by the all-ones vector and its adjoint exterior multiplication). Compression to the face part in degree k-1 gives nI-L^X_{k-1}=b_k b_k^*. Compression to the nonface part in degree k gives nI-L^N_k=b_k^* b_k, where L^N is the relative Laplacian of the full simplex modulo X. Complementation, with the sign of the permutation taking the face and its complement in order to the full ground set, reverses the relative boundary into the transpose of the dual boundary, up to a degree-dependent overall sign. Thus L^N_k is orthogonally equivalent to L^{X^vee}_{n-k-2}. Nonzero eigenvalues of b_k b_k^* and b_k^* b_k agree, so the two augmented spectra agree except possibly in multiplicity of n, at paired degrees j=k-1 and n-j-3. Summing degrees gives equality of the total augmented spectra exactly when their dimensions agree, that is when |X|=2^(n-1). This argument assumes both complexes are nonvoid and contain the empty face; absent groups are zero-dimensional. For ordinary full Hodge equality also assume both have all n ground vertices, so in each the identical augmented correction (delete degree -1 eigenvalue n and replace one constant-mode eigenvalue n in degree 0 by 0) recovers the ordinary direct sum.

For A and B, n=7, paired degrees j and 4-j. Their degree-zero augmented Laplacians are 7I on the complete graph, and both degree-2 spectra match. The degree-1/3 exchange away from 7 is immediate. The already-verified ordinary top spectra differ: coherent top Gram is 4I minus dual adjacency up to sign switching; dual triangle counts are 2 and 3. Thus there is no degreewise equality. Iterated coning produces PL-ball examples of this distinction in every dimension >=3: on augmented degree k the cone Laplacian is (L_k+I) direct-sum (L_{k-1}+I). Total multiplicity distributions are doubled and shifted, and the degree-indexed difference is multiplied by 1+t (with common spectral shift), which cannot vanish. Nonisomorphism persists because the common-to-every-facet vertices are exactly the iterated cone simplex, which can be removed canonically (more generally remove all such vertices on both sides; a single cone can be cancelled). No claim that these coned abstract balls are geometrically convex.

## 2. Convex straight-line nonrealizability
Suppose either complex triangulates a convex solid by straight, nondegenerate tetrahedra. Let D_ijkl denote the determinant of the four homogeneous point columns with increasing indices. Reflect the ambient coordinates if needed so the first listed tetrahedron has positive determinant. Adjacent tetrahedra share a triangular face and have opposite fourth vertices on opposite sides, so propagation of the oriented incidence signs gives the following strict signs in the facet orders above:
```
A: + - + + - + + - + +
B: + - - + + + - + - +
```
Each boundary triangle supports the convex body; the other vertices are on the same closed side as its incident tetrahedron's fourth vertex. This includes zero determinants for coplanar nonincident vertices. Consequently the following weak signs hold (each follows by comparing a listed boundary face and its incident tetrahedron):
```
A: D0124,D0125,D2356 >= 0;
   D0135,D0136,D0234,D0236,D2346 <= 0.
B: D0123,D0124,D0126,D0146,D0246 >= 0;
   D0135,D0156,D0234 <= 0.
```
For any common core of two indices u,v and four distinct other indices a,b,c,d, the Plucker relation is
D_uvab D_uvcd - D_uvac D_uvbd + D_uvad D_uvbc = 0,
where the unsorted determinant is alternating. It follows by passing to the two-dimensional quotient by the independent core columns (if dependent, all terms vanish), then expanding the ordinary 2x2 determinant identity.

### A
Core 02, extras 1345, gives
```
-D0123 D0245 + D0124 D0235 - D0125 D0234 = 0.
```
The first term is strictly negative and the second nonpositive. Hence the third is strictly positive, forcing D0234<0. Core 03, extras 1256:
```
 D0123 D0356 - D0135 D0236 + D0136 D0235 = 0.
```
First strictly positive, third nonnegative, so D0236<0. Finally core 23, extras 0456:
```
 D0234 D2356 - D0235 D2346 + D0236 D2345 = 0.
```
The first two terms are nonpositive and last strictly negative. Contradiction.

### B
Core 01, extras 2345:
```
 D0123 D0145 - D0124 D0135 + D0125 D0134 = 0.
```
First nonpositive and last strictly negative, so D0124>0 (and D0135<0). Core 01, extras 2456:
```
 D0124 D0156 - D0125 D0146 + D0126 D0145 = 0.
```
All terms nonpositive, forcing D0146=0. Finally core 04, extras 1236:
```
-D0124 D0346 + D0134 D0246 - D0146 D0234 = 0.
```
First strictly negative, second nonpositive, last zero. Contradiction.

The signs depend only on the incidence and support constraints, not on generic position or any search for coordinates. Thus neither seven-vertex ball admits any such convex straight-line realization, and by the complete small-ball census no convex combined-isospectral nonisomorphic pair can have maximum vertex count <=7. The eight-vertex convex witness attains the bound. This does not exclude nonconvex geometric embeddings of A or B, or realizations after subdivision.

## 3. Evidence and limits
[Exact Python certificate](../sims/check_convex_seven_agent148.py) checks the literal Alexander dual identity, relabelings, orientation propagation, weak signs from boundary support, and all six alternating determinant sign implications including zeros. [Lean finite sign certificate](../sims/ConvexSeven148.lean) checks six abstract ternary sign implications with no axioms; strict local Lean 4.36.0-rc2 and leanchecker pass. The geometric supporting-plane fact, Plucker identity, spectral duality, and census completeness are ordinary mathematical arguments, not claimed fully formalized. Novelty clearance for this convex extremal refinement is pending. No new original-problem count.
