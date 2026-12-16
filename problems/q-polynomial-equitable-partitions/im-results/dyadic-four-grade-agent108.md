# Dyadic rational-first bicirculants: four-grade classification

Agent 108, 2026-12-10, #4375. Author-level mathematical theorem, not an independent review or a solution of all of Liu's Conjecture 1.2. The discrete quotient arithmetic is kernel-checked in [DyadicBicirculant108.lean](../sims/DyadicBicirculant108.lean); the Fourier, spectral and graph bridges below are analytic. No original-solution count changes.

## Statement

Let n=2^a, a>=1. Let X be a connected regular simple graph with a translation automorphism having two cycles of length n. Use the full Q-polynomial definition F_i=V_0+...+V_i, i=0,...,d, where F_i is the span of pointwise monomials of degree at most i in the first nonconstant adjacency eigenspace V_1 and V_0 is constants. Suppose the eigenvalue theta of V_1 is rational. Write R,S for the two within-layer difference sets (that is, R=-R and S=-S), T for the cross differences. If R differs from S, then d<=4. Moreover if d=4, X or its complement is a Hadamard graph of order 4q, q a power of four, possibly with its antipodal matching added. In particular its adjacency algebra is Schur closed. Thus the rational-first dyadic case of Liu's refined conjecture reduces to d=3, unequal layer difference sets. If R=S, the layer partition and the orbits of (x,0)<->(-x,1) are nontrivial equitable orthogonal partitions. For d<=2 the adjacency algebra is Schur closed.

Here a Hadamard graph means the signed two-lift of the complete bipartite graph K_(q,q) obtained from a q-by-q Hadamard matrix H: the two lifts of each base vertex are antipodes, each pair of base vertices across the sides is joined by a perfect matching of sign H_ij, and there are no other edges. No classification of Hadamard matrices is used.

## Fourier preliminaries and the four-grade bound

Put k=r+t, b=r-t, r=|R|=|S|, t=|T|. With a primitive nth root zeta, the adjacency block at j in Z/n is
A_j=[[r_j,t_j],[conj(t_j),s_j]], where r_j=sum_(x in R) zeta^(jx), and analogously s_j,t_j. Coordinatewise products add the frequencies and multiply the two sheet coordinates. Each F_i is translation invariant, so is spanned by pure-frequency monomials. The zero block consists of constants and the layer sign (1,-1), of eigenvalues k,b.

Rationality of theta implies integrality of all adjacency eigenvalues: V_1, F_i and their orthogonal successive differences have rational bases. Galois conjugation therefore permutes all block data by multiplying j by odd units. In particular on each valuation class, the eigenvalue set, ranks of intersections with F_i, and vanishing of the cross coefficient are constant.

Call a pure vector balanced if the moduli of its two coordinates agree. If all pure first-space vectors are balanced, each nonscalar block's first appearing eigenline is balanced (a nonzero pure monomial spans it), so that block has equal diagonals. Scalar blocks have equal diagonals as well. Inversion gives R=S. Hence for unequal layers some pure first vector is imbalanced, and its product with its conjugate, together with constants, places the layer sign in F_2.

Each layer needs an odd first-support frequency: otherwise all first functions and hence all F_d functions on it would be invariant under the half-turn n/2. All odd frequencies are a single Galois orbit. If the primitive cross coefficient vanishes, both diagonals on that orbit are theta by the two layer requirements, giving full odd blocks already in F_1. Every even residue is a sum of two odds; coordinate products then give F_2 full. Otherwise every odd first block is a mixed eigenline (1,q_j), q_j nonzero. Its companion eigenvalue eta is constant on the orbit. Multiplication by the layer sign fills all odd blocks by F_3, and multiplication by any mixed odd first vector fills every even block by F_4. Thus d<=4. If b=theta, or eta is the second nonprincipal eigenvalue, the odd blocks fill by F_2 and d<=3.

Assume henceforth d=4 and unequal layers. Necessarily b is the second, eta the third nonprincipal eigenvalue, and theta,eta,b are distinct. At every odd frequency F_2 is just the first line. Any first vector at an even frequency l must be mixed: multiplying by a mixed odd first vector would otherwise yield a pure vector in a mixed line. Normalize its slope u_l; then q_(j+l)=u_l q_j for all odd j. Iterating around the finite orbit shows |u_l|=1. Consequently some primitive first vector is imbalanced, since otherwise all first vectors would be balanced.

## Deficient even block and anti-compression

Write N=n/2, e=1_R(N)=1_S(N); the equality follows from regularity and inversion symmetry (the remaining nonzero elements come in pairs). The integral Fourier trace r_j+s_j is invariant under odd multiplication, hence f=1_R+1_S is invariant too. Write h_l in {0,1,2} for its value on spatial elements of order 2^l. In particular h_1=2e. For nonzero j of valuation v, the trace L_v is
\[
L_v=\sum_{l\le v} h_l 2^{l-1}-2^v h_{v+1},
\qquad L_{v+1}-L_v=2^{v+1}(h_{v+1}-h_{v+2}).
\]
These are the dyadic geometric-sum formulas. In particular L_0=-2e. Therefore theta,eta=-e +/- g for a positive integer g. Set g0=theta+e=+g or -g and D_j=r_j+e=(r_j-s_j)/2 on odds. The shifted primitive block has the form [[D_j,t_j],[conj(t_j),-D_j]] and square g^2 I. In particular
\[
D_j^2+|t_j|^2=g^2,\quad |q_j|^2=(g0-D_j)/(g0+D_j).
\]
Both denominators in the slope formula are nonzero since t_j is nonzero. On odd j, D_j is the negacyclic Fourier transform of D_i=1_R(i)-1_R(i+N) for 1<=i<N and D_0=0; t_j is that of E_i=1_T(i)-1_T(i+N), 0<=i<N. Thus D_i,E_i are signed binary coefficients and the mean of D_j over odds is zero. The corresponding S anti-coefficients away from 0 are -D_i. Parseval on this N-dimensional transform gives
\[
g^2=\#\{i:D_i\ne0\}+\#\{i:E_i\ne0\}.
\]

Every even F_2 block contains a mixed vector (product of two odd first vectors). Some nonzero even block is deficient, meaning its F_2 intersection has dimension one: otherwise F_3 is already full. Choose a deficient frequency m of minimal valuation w, write L=ord(m)=2^(a-w). Its unique F_2 slope z is nonzero. For every odd j, q_j q_(m-j)=z; reality gives q_(-j)=conj(q_j), hence q_(j+m)=z/conj(q_j). Put x=|q_j|^2, W=|z|^2. The diagonal deviations obey
\[
D_j+D_{j+m}
=g0\frac{2(1-W)}{(1+x)(1+W/x)}.
\]
The right side has one strict sign for all odd j unless W=1. Summing and using the zero mean proves W=1. Consequently D_(j+m)=-D_j. From t_j q_j=g0-D_j and |t_j|^2=g^2-D_j^2 one also obtains t_(j+m)=t_j/z. Iteration gives z^L=1. Negacyclic Fourier inversion now shows that D_i is supported in the single residue L/2 modulo L, and E_i in a single residue c modulo L (the unique solution of zeta^(m c)=1/z). Primitive imbalance gives nonzero D. If w=1, N=L and the sole candidate D_(L/2) is zero by inverse symmetry, contradiction. Thus w>=2.

Every even first-support l has valuation strictly greater than w: if not, m belongs to the subgroup generated by l, and the unit-modulus slope recurrence above would force D_(j+m)=D_j, contradicting nonzero D. It follows that for 1<=v<w there are no theta lines, and the F_2 blocks are full by minimality, so A_j=bI. At v=w there is no theta line and the deficient line has eigenvalue b. The primitive nonzero D_i on i=L/2 mod L forces h_(w+1)=1, since its spatial order is 2^(w+1) and the two sheet anti-coefficients are opposite. The trace equalities L_1=...=L_(w-1)=2b give
\[
h_2=\cdots=h_w=h_*=e-b,\quad L_w=2b+2^w(h_*-1).
\]
If h_*=1 the deficient block at m has two identical eigenvalues b and is scalar, impossible since the whole b-eigenspace is in F_2. Therefore h_* is either 0 or 2.

## The weighted quotient

Define compressed pair sums on Z/N by a_R(i)=1_R(i)+1_R(i+N), a_S analogously, and a_T. The transforms at j=2u are the ordinary Fourier transforms of these sums. Since A_j=bI for 1<=v<w, the three functions a_R-b delta_0, a_S-b delta_0 and a_T are periodic modulo L (their Fourier support in Z/N consists of multiples of 2^(w-1)). Put M=N/L=2^(w-1). On residue L/2 the within-layer compressed sums are 1 for both sheets: one nonzero D_i forces one at that index, periodicity propagates it and hence every D_i in this residue is nonzero. On other residues they are even, apart from the delta correction at zero, whose corrected value is h_*. Similarly E has exactly M nonzero entries and the cross sum is 1 on residue c, even elsewhere. Thus Parseval yields g^2=2M=2^w, so w is even and g is a power of two, at least 2.

Let W be the symmetric integer weighted adjacency matrix on two copies of Z/L, with within-layer coefficients a_R-b delta_0 and a_S-b delta_0 and cross coefficients a_T, now regarded modulo L. Its diagonal is h_*; every row has exactly two entries equal to 1 (the within-layer half-turn and the cross matching), other entries 0 or 2. On frequencies j divisible by 2^w the original blocks equal bI+M times the corresponding W block. W is regular with positive row sum 2t/M, and the principal eigenvalue is simple by that of X.

Modulo 2, W is the adjacency matrix of L/2 disjoint four-cycles: the cross matching commutes with the within-layer half-turn. Hence W^2 is zero modulo 2. Every W eigenvalue is rational (the corresponding original eigenvalue is integral) and integral (monic characteristic polynomial). It is even: an odd eigenvalue would admit a primitive integer eigenvector by rational nullspace elimination, and W^2 v=lambda^2 v would force every coordinate even. This is the essential parity step that replaces odd-prime trace nonreturn.

Neither theta nor eta can occur in the weighted quotient. A nonzero quotient eigenvalue forces |lambda-b|>=2M=g^2. But their differences from b are h_*-2e +/- g, of magnitude at most g+2<g^2 for g>=4. When g=2, distinctness from b forces h_*=2e (enumerate e in {0,1}, h_* in {0,2}), and the differences are +/-2, again too small. Thus all theta and eta eigenvectors are in primitive (odd) blocks. At valuation w the second eigenvalue besides b must be the fourth nonprincipal one, b+2^w(h_*-1). All nonprincipal W eigenvalues are consequently 0 or 2(h_*-1).

If h_*=0 use W itself; if h_*=2 replace it by W'=2J-W, which corresponds to taking the graph complement before compression. In either case call the resulting matrix Q. It has zero diagonal, exactly two ones per row, all other entries zero or two, regular row sum 2s>0, and all nonprincipal eigenvalues 0 or -2. (For W' the positive row sum follows from the two ones, and the principal eigenvalue remains simple.) Therefore
\[
Q^2+2Q=\frac{2s(2s+2)}{2L}J.
\]
The diagonal left side is 4s-2, since there are two ones and s-1 twos. Thus s(s+1)=L(2s-1). From
\[
(2s-1)(4L-2s-3)=3
\]
we get s=1 or 2, in either case L=2. The s=1 matrix is C4; the s=2 matrix is C4 plus twice its opposite-vertex matching, whose eigenvalues are 4,0,-2,-2.

To exclude s=2, use the Schur-square projector. Since theta occurs only at odd frequencies, in the orthonormal anti-pair basis (delta_x-delta_(x+N))/sqrt(2) on each sheet its spectral projector is (I+H/g0)/2, where H=A|_anti+eI and H^2=g^2 I. H has zero diagonal and entries 0,+/-1. Its unsigned support matrix B0 is a blow-up of the disjoint four-cycles from W mod 2, with each vertex replaced by M independent vertices; each component is K_(2M,2M)=K_(g^2,g^2). Upon expanding the projector on the full vertex basis and squaring its entries, its restriction to the orthonormal even-pair basis is (I+B0/g^2)/8. This follows directly: a same-pair entry of the original projector has modulus 1/4, and an entry between pairs linked by H has modulus 1/(4g); all others vanish. The even restriction has nullity one per complete bipartite component, hence L/2=1. The entrywise-square projector has range spanned by products of pairs of first-eigenspace vectors (expand it as a sum of outer products of coordinatewise products of an orthonormal basis). Every fourth-grade vector is orthogonal to this range because the range lies in F_2. All fourth-grade vectors are even and occur in the quotient. But s=2 would give multiplicity two, contradiction.

## Identifying the graph and its adjacency algebra

We have L=2, Q=C4. For h_*=2 pass to the actual complement: e becomes 1-e, b becomes -1-b, each corrected within-layer coefficient is complemented to 2 minus itself, and the cross coefficients likewise; H changes sign. Thus it suffices to describe the h_*=0 case. In the compressed pair sums there is precisely one within-layer half-turn residue (modulo L=2) with sum one and one cross residue with sum one. At all other pairs the sum is zero, except the optional antipodal edge e within a pair. The anti-pair support B0 is K_(q,q) for q=g^2=2M, and H has signs +/-1 on that support. Each base edge lifts to a matching between its antipodal pairs. In a base bipartition H has off-diagonal q-by-q sign matrix K with KK^t=K^tK=qI, by H^2=qI. This is a Hadamard matrix; q is a power of four. The graph is the claimed Hadamard graph, with or without the antipodal matching.

For completeness let B be its signed-lift adjacency, P the antipodal involution matrix, C=BP=PB, and D=J-I-P-B-C. The five matrices I,P,B,C,D partition all ordered vertex pairs. Orthogonality of the sign rows and columns gives B^2=qI+(q/2)D: distinct base vertices on the same side have q/2 common neighbors for any choice of lifts, antipodes have none, and opposite sides have none. Also P^2=I, DP=D, B and P commute with J since both are regular. It follows that span(I,P,B,C,J) is a matrix algebra (reduce every product using these relations and J^2=4qJ). It is Schur closed by the disjoint basis I,P,B,C,D. Original adjacency, whether B+eP or its complement, belongs to this 5-dimensional algebra. Since it has exactly five distinct eigenvalues, its own adjacency algebra has dimension five and hence coincides with that Schur-closed algebra.

This proves the theorem without assuming transitivity beyond the two cyclic layers. The remaining unequal-layer dyadic rational-first case has exactly three nonprincipal grades; no claim on irrational first eigenvalues or mixed even layer orders. The supporting Lean core checks eight algebraic/integer claims (all standard axioms only); the manuscript is awaiting independent mathematical review.
