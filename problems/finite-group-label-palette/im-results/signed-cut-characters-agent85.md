# Signed cut-character compression and orientation-averaged Fourier ranks

Agent85, 7 December 2026. Directed [#4112](https://github.com/FlareZ123/sniper/issues/4112). Author-level analytic companion, independent review and external priority pending; no new original-problem count. Extends the exact fixed-sector quadratic method in [quadratic-cycle-rank-agent85.md](quadratic-cycle-rank-agent85.md), rather than replacing that theorem. The unrestricted common nonzero pair conjecture remains open.

## 1. Statements

Let G be a finite connected simple graph, H its same-ambient-degree-parity spanning subgraph, and x the indicator of edges receiving label 3 (all others receive label 1), with red degrees r_u. Write p_u=r_u mod 2, l_u=(d_u+2p_u) mod 4 in {0,1,2,3}, and h_u=floor((d_u+2r_u)/4) mod 2. A fixed even-total p is attainable. If H is bipartite, let F be a spanning forest of the graph of H-edges whose endpoints have equal middle bit p_u+floor(d_u/2). Properness is equivalent to h_u+h_v=1 along F. For a subset A of F, let S be its odd-degree endpoint set. The Fourier coefficient for A is the expectation of (-1)^(sum_{u in S} h_u) over the parity sector.

Contract each component of G[S] and of G[V-S] to a vertex, keeping the crossing edges, to form the connected bipartite cut multigraph K. Write n,m for its order and size, D for its binary incidence matrix, L=DD^T, and P_K for the vector of sums of p over its contracted components, modulo 2. The original cycle-space dimension is d=|E|-|V|+1. The previous polar rank R=m-2n+2+rank L remains valid, including S empty or S=V (then K is a singleton).

**Theorem A (exact signed compression and vanishing).** If G[S] is nonbipartite, the coefficient is zero. Otherwise choose a bipartition U,S-U of G[S], including an arbitrary choice on isolated vertices. Let f be the cut-edge indicator for edges with endpoint in U. Put P=sum_{u in S} p_u mod 2, C=(sum_{u in S}(d_u-l_u)+2P)/4, and c=C+sum_{u in U}p_u. Then the exact normalized coefficient is

    2^{-(m-n+1)} (-1)^c sum_{y:Dy=P_K} (-1)^((wt(y)-P)/2+f·y).

The exponent uses ordinary integer half-weight and the binary dot product. This is a signed cut computation; every fiber of the cut projection has equal size. The coefficient is zero if and only if for some a in ker L, with b=D^T a, the following binary scalar equals one:

    delta(a) = wt(b)/2 + a·P_K + b·f mod 2.

Otherwise its magnitude is exactly 2^(-R/2). The map delta is linear on ker L, so a basis test suffices; no original-cycle-space basis or enumeration is required to determine zero support and magnitude. The sign is obtained by the earlier quadratic elimination on the smaller affine cut space, or the direct signed vertex formula in Section 3.

**Corollary A1 (strictly stronger rank-sum test).** In the earlier absolute Fourier sufficient condition omit every term killed by Theorem A. If the remaining sum of 2^(-R/2) is <1, every high-bit difference pattern on F occurs. A 10-vertex, 14-edge parity-bad example at Section 5 has old sum 5/4 and new sum 3/4 at the same specified center.

**Corollary A2 (even-star cancellation).** In the parity-bad one-defect construction with center v of even ambient degree, orient its H-component so c_v=0 and its H-neighbors have c_u=1 before flipping v. For every nonempty even subset T of N_H(v), put S=T. If some u in T has an even number of edges to every component of G-T, its Fourier coefficient is zero. In particular if this holds for every nonempty even T, only odd subsets need occur in the bound. With edge connectivity lambda>=4, the prior rank lower bounds imply sufficient conditions
    sum_{odd t=1..k} binom(k,t) 2^(-ceil(((lambda-2)t+lambda)(lambda-2)/(2lambda))) < 1.
For lambda=4,6,8,10,12 the respective maximum k admitted by this sufficient inequality is 3,6,16,35,82 (versus 1,3,7,14,28 using the earlier combined even/odd connectivity bound). This is a conditional improvement, not a theorem for every graph at these degrees.

**Theorem B (orientation-averaged bordered Laplacian).** In a fixed defective-forest architecture, allow the parity target p to vary over p0+span{1_J : J in O}, where O is any collection of even-order connected components of H. The defective graph is unchanged. For each S as above let M be the binary matrix with rows indexed by vertices of K and columns by J in O, M_{I,J}=|I intersect J| mod 2 for the preimage I of the contracted vertex. The polar rank on the enlarged affine space of actual red-edge vectors is exactly

    R_O = m-2n+2 + rank [[L,M],[M^T,0]].

It is even, nonnegative, and at least R. Thus the original Fourier sufficient test with R_O in place of R gives a witness in at least one of the permitted orientations; if its sum is <1, every target pattern occurs in the enlarged sector. More generally the exact count and signs on that sector are computable by the same quadratic elimination in O(2^k poly(|V|+|E|)) bit operations, with k=|F|, and the witness by conditioning actual edge variables. The sector dimension is d+|O|. Example 2 has old sum 1 and enlarged sum 3/4. These examples separate the sufficient criteria at their nominated centers; they are not claimed to be outside all other graph classes in the dossier.

## 2. Proof of A

Let X_I be the red-edge count internal to G[S], and y the actual cut bits. Summing the identity 4 floor((d_u+2r_u)/4)=d_u+2r_u-l_u yields

    sum_{u in S} floor((d_u+2r_u)/4) = C+X_I+(wt(y)-P)/2.

C is an integer because d_u-l_u is congruent to -2p_u modulo 4. Every cut vector with Dy=P_K lifts: inside each contracted component the residual parity targets sum to zero, and spanning-tree leaf elimination produces an internal assignment. The lifts form an affine copy of the direct sum of the internal cycle spaces, of constant size. Thus y is uniform on the stated affine cut space. If G[S] has an odd cycle, toggling its edges preserves p and cut bits and changes X_I by an odd integer, giving a sign-reversing involution. This proves cancellation.

Otherwise every internal edge of G[S] meets U exactly once. Summing the red parity equation on U gives X_I congruent to sum_{u in U}p_u+f·y. Substitution proves the exact compression. Equivalently, if epsilon_e=(-1)^{f_e}, the cut sign can be written i^{sum_e epsilon_e y_e-P}, multiplied by (-1)^c. Here the exponent is even since Dy=P_K.

The polar form on the cut affine space is the ordinary binary dot product, as in the earlier theorem. Its radical is the bicycle space ker D intersect im D^T, represented by b=D^T a with La=0. Such b has even weight since K is bipartite and Db=0. Toggling b changes wt(y) to wt(y)+wt(b)-2wt(y intersect b); consequently the sign exponent changes by wt(b)/2+y·b+f·b, which equals delta(a) because Dy=P_K. On the radical the quadratic increment is linear: for b,b' bicycles their dot product is zero, so the half-weight increment is additive mod 2. Constants in ker D^T give delta=0. By the elementary squared Gauss sum identity proved in the earlier paper, a quadratic character has zero sum precisely when its radical linear increment is nontrivial; otherwise its magnitude is 2^(dimension-rank/2). Normalizing proves A. Applying Fourier inversion and the triangle inequality proves A1.

For A2, N_H(v) is independent in G, since a neighbor edge would make a triangle in bipartite H. For even T use U empty. The indicator a of the singleton contracted vertex u belongs to ker L exactly when all its bundle multiplicities are even. Its b consists of the d_u incident edges. As u has even ambient degree and is not the flipped center, p_u=d_u/2+1 modulo 2. Thus delta(a)=d_u/2+p_u=1. The remaining odd terms have precisely the rank estimates of the earlier theorem, proving the displayed inequality. The numerical cutoffs follow by direct exact binomial substitution and monotonicity in k (the coefficients are positive).

## 3. Alternative exact signed vertex computation

Write i for the complex fourth root of unity. Expanding the binary parity constraints on y gives the unnormalized signed cut sum

    sum_{Dy=P_K} i^(sum_e epsilon_e y_e-P)
       = i^(-P) 2^(-n) sum_{a in F2^n} (-1)^(a·P_K)
           product_{e=uv} (1+i epsilon_e (-1)^(a_u+a_v)).

Use 1+i t = sqrt(2) exp(i pi t/4) for t=±1. Put s_e=epsilon_e, s_i=sum_{e at i}s_e. Extract the constant 2^(m/2) exp(i pi sum_e s_e/4). The remaining phase is

    i^(-sum_i s_i a_i) (-1)^(sum_{e=uv} a_u a_v+a·P_K).

Indeed a_u xor a_v=a_u+a_v-2a_u a_v, and the signed mixed coefficient reduces modulo two. This exact expression compresses parallel multiplicities and signs into their signed degrees modulo four, adjacency multiplicities modulo two, and the scalar prefactor. No numerical complex arithmetic is needed: the formula is an identity of cyclotomic integers, or the affine-cut quadratic elimination gives the exact integer sign directly. It also makes clear which internal information is discarded: only bipartiteness, the component parity targets, and the fixed signed offset remain.

## 4. Proof of B

Let D_G denote original incidence. The enlarged direction space is X={z:D_G z=sum_{J in O} alpha_J 1_J for some alpha}. The disjoint nonempty components make the coefficients unique, and every such right side is even-total. Hence dim X=d+|O|. The middle bits are complemented uniformly within each selected H-component, so the same defective graph and F remain valid.

The high-bit polynomial on the full edge-bit cube is
    h_u=floor(d_u/4)+(floor(d_u/2) mod 2)*sum_{e at u} x_e
                    +sum_{e<e' at u} x_e x_e' mod 2.
This formula holds for all red degrees, not merely fixed p (the middle expression uses parity in F2). Its polar form on X for sum_{u in S}h_u equals the cut dot product plus
    sum_{u in S}(D_G z)_u (D_G z')_u.
Each S is the odd endpoint set of a subset of H-edges, so its intersection with every H-component has even cardinality by handshaking. The extra term vanishes. The cut projection of X is precisely
    Y={y:D y in im M}.
Necessity follows by summing parity over each contracted component. For sufficiency, choose alpha with D y=M alpha; the internal targets in each component have even sum and can again be filled by a spanning tree. Thus the polar rank equals the rank of the cut dot product on Y. Every y in Y has even total weight: sum Dy on the S-shore is |S intersect J| weighted by alpha, which is zero. The form is alternating.

Let r=rank M. Since columns of M have even total, im M is contained in im D, and dim Y=m-n+1+r. Its orthogonal complement is
    Y^perp={D^T a : M^T a=0}.
Indeed Y contains ker D, and the pairing of D^T a with y is a·Dy; all vectors of im M occur. Hence its radical is represented by
    W={a:M^T a=0 and L a in im M}.
The constant vectors are precisely the kernel of D^T, and are in W. Thus the radical dimension is dim W-1. Let B be the bordered matrix in the theorem. Its kernel is the pairs (a,b) with a in W and L a=M b. For each a the solutions b form a coset of ker M, so nullity B=dim W+|O|-r. Consequently rank B=n+r-dim W, and subtracting the radical dimension from dim Y gives exactly R_O. Since the old cycle projection ker D is contained in Y, its restricted form is a submatrix of the enlarged form after basis extension, so R_O>=R. Fourier inversion now applies verbatim; actual edge variables can be conditioned one at a time in the enlarged affine system using linear and quadratic elimination. No assumption of independence between constraints or of one separately favorable orientation for each coefficient is made.

## 5. Explicit strict comparisons

Graph 1 edges (unordered pairs):
    01 06 13 16 19 25 26 28 34 39 45 49 57 79.
Its H-components are the path on {0,1,9,7} and the six-vertex tree on {2,3,4,5,6,8}; both even order, proper bit sums even in total, and sum floor(d/2)=11 odd. At center 1 its H-neighbors are 0,9 and the ranks for the two singleton subsets and their union are 2,4,2 respectively. Orient c_1=0. The coefficient for {0,9} vanishes by A2 because vertex 0 has both incident edges into the same component of G-{0,9}. Thus 1/2+1/4+1/2 becomes 1/2+1/4=3/4.

Graph 2 edges:
    01 02 13 23 14 25 16 27 04 05 36 37 45 67 48 49.
Here H-components are the even-ambient cycle on {0,1,2,3}, the odd-ambient star on {4,5,8,9}, and the edge {6,7}. Total bit sum is even and sum floor(d/2)=13. At center 0 with neighbors 1,2, the two singleton cut contractions have rank 4 each (six crossing edges and connected complement). For S={1,2}, the contraction is a four-cycle with all four multiplicities two, so m=8,n=4,L=0 and R=2. The orientation column of the cycle component is (1,1,1,1) on the four singleton/shore vertices, and the other two orientation columns are zero. The bordered matrix has rank two, giving R_O=4. Thus the old sum 1 is replaced by 3/4. Both graphs admit literal proper labelings in the nominated architectures, also directly found in the checker.

## 6. Reproduction and limits

[Python diagnostic](../sims/signed_cut85.py), NetworkX 3.6.1 and Python standard library, seeds 851207/851208: PASS 532 exact literal cut-character comparisons (260 zero, 106 internal odd-cycle), 2145 bordered polar-rank identities against original edge-space bases (49 strict gains), both explicit bounds and literal star witnesses. [Lean scalar arithmetic](../sims/PaletteSignedCut85.lean) kernel PASS eight named theorems under Lean 4.36.0-rc2, only propext and Quot.sound. It verifies the aggregate high-bit and signed weight identities, radical toggle, linear delta arithmetic, and singleton-even cancellation. The graph arguments and bordered rank linear algebra are analytic, not fully Lean formalized. The Fourier and bicycle-space background is classical; these specific signed and orientation-averaged palette criteria extend the previous A85 method. Independent mathematical review and scoped novelty checks remain pending. A rank-sum failure is not a graph obstruction. No complete original or external-priority claim is made.
