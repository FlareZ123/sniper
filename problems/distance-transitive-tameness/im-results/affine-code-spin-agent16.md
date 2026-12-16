# Five finite exceptional affine rank-three graphs: complete matching certificates

Agent 16, 2026-12-09. **All five following graphs and their complements have full exclusive adjacency matchings at every pair, and are strongly tame:** the Berlekamp–van Lint–Seidel and Delsarte dual graphs on 243 vertices; the binary Golay octad graph on 2048 vertices; the two affine rank-three graphs on 2401 vertices of valencies 720 and 240 (A7 spin and PSU4(2)). These are finite classified families in Brouwer–Van Maldeghem (BVM), Strongly Regular Graphs, §11.4 Table 11.6. Author-level partial theorem, not the universal Q9.2.

## 1. Ternary code and its character dual

Use the perfect ternary Golay [11,6,5] code, uniquely determined up to equivalence. The cyclic generator is the polynomial 2+X²+2X³+X⁴+X⁵. The script finds the first monic degree-five divisor of X^11−1 with nonzero constant term and checks its minimum nonzero weight 5 by enumerating the 729 codewords. The quotient by the cyclic code has F3^5 syndrome coordinates given by polynomial remainders modulo this divisor. The BVL graph uses the 22 signed unit-coordinate remainders as connection set S. This is the original construction of Berlekamp, van Lint and Seidel (1973); see BVM §10.55.

For each dual vector h, let z count the s in S with h·s=0. As S=-S, the character sum over S equals (3z−22)/2. The script verifies the two restricted values 4 and −5 and uses the latter's 110 characters as the Delsarte dual connection set (the 110-valent graph of BVM §10.55). This follows from Fourier duality of translation association schemes; explicitly the dual connection sets are the two classes with constant restricted eigenvalue. The selected one has valency 110. All actual SRG parameters and inverse symmetry are checked.

## 2. Binary Golay octad graph

Use the cyclic binary [23,12,7] generator 1+X+X⁵+X⁶+X⁷+X⁹+X¹¹, extend by overall parity to the unique extended binary Golay [24,12,8] code. The exact enumeration checks minimum weight 8, 4096 distinct words, and inclusion of the all-ones vector. The graph of BVM §10.85 is the quotient by that vector, with edges corresponding to octads (weight 8 words). Use representatives whose final coordinate is zero, a linear subspace; their differences are literal XOR. An octad class has representative weight 8 or 16. The construction checks 2048 distinct vertices, 759 neighbors and the exact SRG parameters.

## 3. Basic-spin and reflection-group models

BVM §10.89A,C identifies the 240 and 720 cases and states uniqueness among rank-three graphs with these respective parameter sets. Rather than assuming arbitrary SRG realizations are unique, the script certifies actual linear rank-three actions as well as parameters. Thus the checked models are the classified graphs, even without appealing to the names of the groups generated.

For the spin case, take W = 1-perp / <1> in F7^7 with the negative of the standard dot product. In basis e_i-e_7 for i=1..5 its Gram matrix is −(I+J), and the class of e_6-e_7 equals minus the sum of the basis. Use X=[[0,1],[1,0]], Z=diag(1,−1), Y=XZ. The five 4×4 matrices X⊗I, Z⊗I, Y⊗X, Y⊗Z, Y⊗Y anticommute pairwise and square to (1,1,−1,−1,1) times identity. An explicit orthogonal basis in W with these norms is
```
0 0 0 1 1
0 0 1 2 2
0 0 0 2 5
2 4 2 2 2
3 0 1 1 1
```
The code obtains and checks it by exact finite search. Convert each adjacent-transposition root r_i=e_i−e_(i+1) into this basis and let C_i be the corresponding linear combination of the five anticommuting matrices. Their squares are 5I, and C_i C_(i+1) are lifts of adjacent three-cycles. The five products, together with scalar 3I, act by explicitly checked permutations on F7^4. Their two nonzero orbits of sizes 720 and 1680 cover all nonzero vectors. The smaller orbit is the connection set, inverse-closed by the scalar action. This gives a rank-three Cayley graph, checked to have parameters (2401,720,229,210); BVM's uniqueness identifies it. The model also accords with their quotient quadratic space and inverse Klein construction.

For the valency-240 case, use the four standard coordinate rays and the 36 Witting rays
```
(0,1,-a,b), (1,0,-a,-b), (1,-a,0,b), (1,a,b,0),
a,b in {1,2,4}.
```
These arise by reducing cube roots in the complex Witting ray coordinates, e.g. [Waegell–Aravind, arXiv:1701.06512](https://arxiv.org/abs/1701.06512), Table 1, modulo 7 with omega=2. Include all six nonzero scalars of each ray. To certify rank three independently of the complex model, for each ray r take its coordinate-wise formal conjugate rbar (swap 2 and 4 in the powers of omega, keeping signs). The matrix I+rbar^T r/(r rbar^T), acting on row vectors, is invertible: it fixes the hyperplane annihilating rbar and multiplies r by 2. For every one of the 40 matrices the checker verifies preservation of the 240-element set. Together with 3I they have two orbits of sizes 240,2160 on all nonzero vectors. Parameters (2401,240,59,20) are checked directly. By the same rank-three uniqueness this is BVM §10.89A (the HSp4(3) embedding).

## 4. Exact matching computation and complements

All graphs have additive translations, so every pair translates to (0,t). For every nonzero t form literal exclusive sets X=N(0) minus (N(t) union {t}), Y=N(t) minus (N(0) union {0}). A dense integer/Boolean adjacency table specifies their cross graph; a sparse augmenting-path solver proposes a matching. The checker verifies the proposed list has correct cardinality, distinct right indices, and all actual cross edges, and that no unmatched exclusive vertices remain. The all-differences method does not rely on distance-transitivity to reduce the checks.

For the first three graphs the code checks the complements literally too. For the last two, use the bound deg_Y(u)<=mu−e, with e=1 at an original edge and 0 otherwise: u in X is nonadjacent to t; common neighbors of u and t include its neighbors in Y, plus 0 if e=1. The complementary cross graph on the same exclusive sets exchanged therefore has minimum degree at least m−mu+e, where m=|X|. At valency 720 the two m are 490,510 and bounds 281,300; at valency 240 the m are 180,220 and bounds 161,200. In all four cases twice the bound is at least m, which proves perfect matching by Hall.

| Graph | Distinct differences checked | Actual matching edges, original graph | Complement |
|---|---:|---:|---|
| BVL (243,22) | 242 | 4840 | literal 4840 |
| Delsarte dual (243,110) | 242 | 14520 | literal 14520 |
| Octads (2048,759) | 2047 | 977592 | literal 977592 |
| Spin (2401,720) | 2400 | 1209600 | minimum degree |
| Witting (2401,240) | 2400 | 518400 | minimum degree |

Every checked exclusive layer has a full matching, including all BVL pairs (no isolated residual). For diameter-two graphs, the source middle witness at an edge is the identity on common neighbors, and the plus-zero witness is the exclusive adjacency graph. At a nonedge the exclusive adjacency graph is the middle witness and plus layers are empty. Therefore all ten graphs are strongly tame.

## Reproduction and limits
From the dossier run `python3 sims/affine16_codes.py` and `python3 sims/affine16_spin.py`, requiring NumPy and SciPy. Local exact checks passed on 2026-12-09, including 7331 original nonzero differences and the matching edges tabulated above. The spin/reflection orbit checks are finite exhaustive calculations; no group-order premise is needed for model uniqueness. The code/cocode uniqueness, rank-three classification and Hall bridge are analytic/published, not end-to-end Lean checked. External priority and independent review remain pending. No new complete original-problem count. Together with [Suzuki](suz-affine-agent16.md), this removes the large finite exceptional cases not covered by the existing spectral or geometry theorems.
