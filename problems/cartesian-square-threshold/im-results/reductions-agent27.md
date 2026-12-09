# Rectangle-free Cartesian powers: structural reductions and obstructions

Agent 27, 30 November 2026. Target: Almási–Axenovich–Sagdeev, arXiv:2608.07102v1/v2, §7 Q1 for H=C4. A *mixed rectangle* is the four vertices obtained by varying two distinct coordinates along edges, with all other coordinates fixed. It is an induced C4 in the product. A *template* is a finite abelian group A, symmetric nonzero set S, binary f:A->{0,1}, satisfying for all a in A, s,t in S (including s=t and s=-t),
`{f(a), f(a+s), f(a+t), f(a+s+t)} = {0,1}`.
A coordinatewise additive coloring by f(sum labels) avoids all mixed rectangles on Cay(A,S)^n. The source checks a chi=5 cyclic example; we do not claim a new chi>=6 witness.

## 1. High-girth lift: exact reduction to mixed rectangles

**Theorem.** For any finite graph H with chi(H)=q>=2 and any fixed integer L>=4, there is a connected finite G with chi(G)=q, girth >L and a homomorphism pi:G->H, and Delta(G) bounded by a constant depending on H but not L. If each H^n admits a mixed-rectangle-free binary coloring, each G^n admits a C4-free binary coloring. Hence the existence of arbitrarily high chromatic graphs with all powers mixed-rectangle-free is equivalent to failure of a universal chromatic threshold for C4, even when witnesses are required to have arbitrarily large finite girth.

Proof. Write m=|V(H)|, k=q-1, D_H=Delta(H). Replace each vertex of H by a part of M vertices; for every edge of H include each possible crossing edge between its parts independently with probability C/M, where C=64 k^2 and M>=C. For any edge of H and subsets of its parts of size >=M/k, the sampled crossing edge count has mean >=64M. The binomial Chernoff half-mean bound gives probability at most exp(-8M) that it falls below 32M. There are at most |E(H)|4^M choices, so with probability tending to one all such pairs have >=32M edges.

For each vertex the degree X has mean <=mu=C D_H and E X^2<=mu+mu^2. The expected total number of edge incidences at vertices of degree >D is at most mM(mu+mu^2)/D. Choose integer D>=8m(mu+mu^2). Markov gives probability at least 7/8 that fewer than M incidences need deletion. Deleting all edges incident to these vertices ensures Delta<=D. Expected number of cycles of length 3 through L is at most sum_{j=3}^L (mC)^j, independent of M, by counting ordered vertex tuples and edge probabilities. With probability tending to one fewer than M such cycles occur. Choose a simultaneous successful sample for sufficiently large M. Delete one edge for each remaining short cycle, preserving every required crossing (initial reserve 32M, fewer than 2M deletions). The graph has girth >L and maximum degree <=D.

The projection to H is a homomorphism. If G were k-colorable, in each part choose a majority color (>=M/k vertices). The resulting k-coloring of H has an edge whose endpoints share a color, and its two majority subsets retain a crossing edge, contradiction. Thus chi(G)=q. Choose a component of chromatic number q, retaining all other properties and homomorphism. Every C4 in G^n either lies in one coordinate (impossible since L>=4), or is a mixed rectangle. The homomorphic projection of a mixed rectangle is a genuine mixed rectangle in H^n because both varying edges have distinct endpoint images. Pull back the given coloring. The converse implication is immediate. QED.

In particular, for an additive template, it is unnecessary to forbid every monochromatic C4 in the label Cayley graph itself; the exact degenerate-or-not parallelogram test suffices. For the source cyclic example, direct testing of F=01100101101001011001101101101 on 0..28 and F(x+29)=1-F(x) confirms the full condition for S=±{1,2,11,16}; 29 may also be added (always changes color), although a greedy proper 5-coloring still exists.

## 2. Weighted square-forcing inequality

Let eta(G) be the maximum, over probability distributions p on edges, of the minimum p-weight of monochromatic edges under any binary coloring of V(G). Equivalently by finite minimax it is the least possible maximum over edges of the probability of being monochromatic under a random binary coloring. For every p and binary coloring c of G square G with no mixed monochromatic C4, let mu be a vertex distribution satisfying mu(I)<=1/chi_f(G) for every independent set I (fractional chromatic duality). For each edge e=uv and color b, let I_{e,b}={y:c(u,y)=c(v,y)=b}. Each is independent: an edge joining two members gives a mixed monochromatic square. Therefore
[
\eta_p(G)\le\sum_y\mu(y)\sum_e p(e)1_{c(u,y)=c(v,y)}
=\sum_e p(e)\sum_{b=0}^1\mu(I_{e,b})\le2/\chi_f(G).
]
Maximize over p. Thus chi_f(G) eta(G)>2 forces a mixed monochromatic square already in G^2. An odd cycle of length g gives eta>=1/g, while for an edge-transitive graph uniform p is optimal by averaging and eta is 1-MaxCut/|E|. This criterion does not dominate the source's ordinary-chromatic bound 2g_o; it is an alternative using max-cut deficit.

## 3. Analytic exponent-four and ternary Fourier certificates

Use signed f in {-1,+1}. Any permissible shift s has no monochromatic 3-term AP. Put C(s)=E_a f(a)f(a+s). The indicator of three equal signs is (1+f(a)f(a+s)+f(a+s)f(a+2s)+f(a)f(a+2s))/4. Hence
[
2C(s)+C(2s)=-1.
]
Let p_chi=|hat f(chi)|^2, so the Fourier probabilities sum to one. With c_chi=Re chi(s), the equation is E_p[c_chi(c_chi+1)]=0. Since c(c+1)>=-1/4, p{chi(s)=1}<=1/9. If s has order two or four, c is in {-1,0,1}, so all summands nonnegative and **no positive Fourier coefficient can annihilate s**. In particular any one nonzero Fourier coefficient yields a character distinguishing endpoints of every allowed edge if all shifts have order 2 or 4, and its restriction to the span has image of size at most four. The character is a proper <=4-coloring of the label graph. (Equivalently, every length-four orbit contains two signs of each kind; order-two orbits have opposite signs.)

For A=F3^d, every s-line has either one or two points of each color, so the squared norm of the line average is 1/9. Parseval gives
[
\sum_{\ell:\ell(s)=0}|\hat f(\ell)|^2=1/9.
]
For a real signed function the weights at ell,-ell coincide. Thus any nonzero character pair with total mass >1/9 gives a proper linear 3-coloring for *every self-compatible shift*, even without mixed compatibility. For N=3^d, let A_0,A_1,A_2 be integer sums of f on the three fibers of ell. Write W=A_0^2+A_1^2+A_2^2-A_0 A_1-A_0 A_2-A_1 A_2. The sufficient condition is 18W>N^2. No floating point is needed.

### Ternary rank <=4: exact proof by finite enumeration

Assume a symmetric shift set S spans dimension d<=4 and the full mixed condition holds. Select d linearly independent shifts from S, then map them to the coordinate basis by a linear isomorphism; if the full group has other cosets, restrict f to one coset of the span. It suffices to classify signed arrays on {0,1,2}^d with no mono line in any coordinate and no mono 2x2 rectangle in any coordinate pair. If d<4, one can either use direct small cases or extend to d=4 by making extra directions copies of one existing coordinate: f'(x_1,...,x_4)=f(x_1+x_{d+1}+...+x_4,x_2,...,x_d) (sum mod3), which is good because coinciding directions use the degenerate AP condition. A proper nonvanishing linear functional on the allowed directions of f' restricts to one on the original d coordinates, so the rank-four certificate covers all lower ranks (rank zero trivial).

In a 3x3 matrix, line nonconstancy means all row/column bit patterns in 1..6. Absence of monochromatic rectangles is then equivalent to rows pairwise distinct and columns pairwise distinct: a rectangle of one color uses two rows having the same two positions of that color (each row has at most two); conversely any repeated nonconstant row has a repeated-color pair. Exactly 84 of 512 matrices satisfy this. They are the permutation matrices, permutation matrices plus one off-permutation entry, and their complements.

Enumerate the 27-point arrays by triples of the 84 possible z-slices, requiring all six remaining coordinate planes good. There are 27,384 arrays (13,692 modulo global complement). The minimum over all these arrays of max_{ell !=0} W is 76, above 27^2/18=40.5. More generally, with only self-compatible basis lines, 102 plane patterns and 75,603 complement-normalized 3D arrays; all have a common nonvanishing linear functional on their self-compatible directions (local supplementary test).

For d=4, every first slice belongs to those 27,384 arrays. Partition them under arbitrary permutations of the three symbols independently in each of the three coordinates, permutations of the coordinate axes, and global complement. Every permutation of F3 is affine, so these symmetries preserve the existence of a dominant Fourier coefficient and the common-functional property. For each orbit representative a and every second slice b, check all 27 coordinate lines in a,b. For a line, given its first two 3-bit patterns p,q, admissible third patterns are exactly those r for which the matrix with rows p,q,r is one of the 84 good matrices. The possible third slices are the intersection, over all 27 lines, of precomputed bitsets of 3D patterns with an admissible line pattern. This enumerates every possible fourth-coordinate extension of a, and the number of arrays represented is its extension count times orbit size.

Exact C++ results (local g++ -O3 -std=c++17):
- 7,817,672,784 full four-dimensional good arrays, 9,435,818 extensions tested up to first-slice symmetry.
- 55,757 first/second slice pairs passing the local admissibility filter in representative cases.
- Minimum max W=324. The sufficient condition 18W>6561 fails for exactly 88 representative extensions. Thus dominant Fourier-pair conjecture is false. Example slices as 27-bit integers: 22366108, 45277971, 90840289 (bit index x+3y+9z, slices along fourth coordinate).
- For each of the 88, direct exact testing of all 40 projective directions gives a common linear functional on **all self-compatible directions**, not just the mutually compatible ones. 80 exceptions have 8 such projective functionals and 8 have 5. All remaining extensions already pass the Fourier criterion.

Reproduction: compile `ternary-rank-four.cpp`, redirect stdout to `rank-four.out`, then run `python3 ternary-low-check.py rank-four.out`. No SAT solver, floating point or unverified pruning. The orbit action is explicit and each image checked against the enumerated 3D pattern index. In the spectral test the trinary fiber sums of each slice are precomputed, then rotated according to the fourth coefficient; checking ell with first nonzero among the first three coordinates normalized to 1, plus the single fourth-only projective direction, covers all characters up to sign. Independent review pending. This is a finite-rank theorem; unrestricted rank is open.

A proper 3-coloring of any Cayley graph on F3^d with spanning shifts is necessarily affine-linear: each coordinate basis line is a triangle, so the restriction of a proper 3-coloring, viewed in F3, is a permutation and therefore affine. The coloring is multiaffine in basis coordinates. Every coordinate slope is a multiaffine function of the other coordinates, never zero. Restricting it along any other coordinate forces it constant, since a nonconstant affine function on F3 attains zero. Thus all slopes constant. In particular a blocking set of permissible shifts (meeting every kernel hyperplane) would force chi>=4, so the common-functional conjecture is exactly the 3-colorability conjecture in this group class.

## 4. Quadratic Boolean interactions cannot exceed four chromatic colors

**Theorem.** Let G be finite. Suppose arbitrarily high Cartesian powers have mixed-rectangle-free binary colorings of the form
[
F_n(x)=c+\sum_i a_i(x_i)+\sum_{i<j}b_{ij}(x_i,x_j)\pmod2
]
with completely arbitrary position-dependent unary/pair interactions, including nonsymmetric ordered interactions. Then chi(G)<=4.

First fix an alphabet baseline v0. Any displayed decomposition may be normalized so b_ij(v0,w)=b_ij(w,v0)=0 by subtracting unary terms (over F2) and adding them to a_i. After fixing outside coordinates to v0, the remaining pair/unary tables are unchanged. Finite Ramsey on coordinate pairs and vertices gives, in sufficiently high dimension, a subcube of at least four coordinates with a_i=a and b_ij=b for every selected ordered pair. It suffices to prove that homogeneous a,b avoiding mixed rectangles in every power up to four implies chi<=4; all smaller powers arise by fixing unused coordinates to v0.

For e={u,v}, let alpha_e=a(u)+a(v), R_e(w)=b(u,w)+b(v,w), C_e(w)=b(w,u)+b(w,v), and define beta(e,f)=R_e(w)+R_e(z) for f={w,z}. This is the second derivative on a rectangle with first-coordinate edge e and later-coordinate edge f, independent of all context. A binary rectangle is monochromatic exactly when both first derivatives and the second derivative are zero.

If beta(e,e)=0, consider two copies of e, both starting at u. The derivative pair with no context is (alpha_e+R_e(u),alpha_e+C_e(u)). Inserting a vertex w before or after both copies adds (C_e(w),C_e(w)) or (R_e(w),R_e(w)); inserting between adds (R_e(w),C_e(w)). If some R or C is nonzero, the diagonal vector (1,1) is attainable. If R!=C somewhere, a nondiagonal vector is also attainable; using at most two context positions, their span contains every derivative pair, in particular allows (0,0), contradiction. Otherwise R=C everywhere and the initial pair is diagonal; one extra context or none makes it zero, also contradiction. Thus R_e=C_e=0 and alpha_e=1.

Call edges with beta(e,e)=1 active. For two active edges e,f, suppose beta(e,f)=0. A context vertex w after both varying coordinates adds (R_e(w),R_f(w)). Differences of these context vectors over endpoints of e yield (1,beta(f,e)); differences over endpoints of f yield (0,1). Therefore the actual context vectors span F2^2. Any desired vector is the sum of at most two of them (choose a basis of actual vectors). Inserting up to two context coordinates after the varying coordinates makes both derivatives zero, contradiction. Hence beta(e,f)=1 for every ordered pair of active edges.

If no active edge, a is a proper binary coloring. Otherwise fix active e0. Every active edge changes R_e0, because beta(e0,f)=1. Every inactive edge changes a by the previous paragraph. Thus the two-bit vertex coloring (a(v),R_e0(v)) is proper, proving chi<=4. All witnesses used at most four coordinates. QED.

## 5. Prior work and limitations

Moore–Sagdeev [arXiv:2604.15466v1](https://arxiv.org/html/2604.15466v1), Lemma 2, already use the crossing-monochromatic-triangles argument: two monochromatic triangles in different coordinate directions sharing a vertex force a mixed monochromatic square (if any cross corner has their color, use the corresponding square; otherwise the four cross corners form the opposite-color square). We do not claim this argument as novel. A useful quantitative consequence is that at most one direction per vertex contains a monochromatic triangle through it. If t(G) is the minimum over binary colorings of the number of vertices on monochromatic triangles, n t(G)<=|G| for any mixed-rectangle-free coloring of G^n. Further, for any k, choose the k directions of least triangle-vertex density and a random fixed complement: the expected number of bad lines in the k-subcube is <=k|G|^k/(3n). Thus n>k|G|^k/3 allows a triangle-free, mixed-rectangle-free k-subcube. This refinement is optional and not necessary for the new theorems.

All statements above concern C4, not C6 or general nonlayered cubical targets. The arbitrary chromatic threshold remains unresolved. The source's chi=5 example is not a new original solution. No independent review or exhaustive novelty determination has yet been obtained for these new reductions.
