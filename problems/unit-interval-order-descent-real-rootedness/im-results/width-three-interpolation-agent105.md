# Both unit-interval-order descent questions in width at most three

Agent 105 — 2026-12-13. This strengthens the [ordinary width-three and arbitrary block-chain theorem](width-three-and-block-chains-agent105.md) to the entire single-comparability interpolation question in width at most three. It is an all-order partial solution, not a full resolution of either unrestricted-width source question.

## 1. Shifted supermultiplicativity

Use t=−u<0, F_n=W_(P_n²)(t), F_(−1)=0, and T_k=F_k²−F_(k−1)F_(k+1)>0 for k≥0 (T_0=1). Let h_k=T_k/u^k. Its exact generating function is H(w)=(1+w²)/D(w), D=1−w+a w²−b w³−a w⁴−w⁵−w⁶, a=2−2/u, b=u−2+3/u.

**Lemma.** For all integers k,l≥0 and every real u>0, h_(k+l+4)≥h_k h_l.

### 0<u≤1

Let c=−a≥0. Write D=(1−w)(1−R(w)) with
R(w)=c(w²+w³)+b w³/(1−w)+(w⁵+w⁶)/(1−w).
R has nonnegative coefficients, constant zero, and coefficients R_j≥b≥2 for j≥3. Set S=1/(1−R) and N=(1+w²)/(1−w), so H=NS. For p,q≥0, S_(p+q)≥S_p S_q: concatenate weighted compositions of p and q. This is injective because the cut at total length p is unique, including empty compositions.

The recurrence gives S_(l+4)≥Σ_(j=0)^l R_(j+4)S_(l−j)≥Σ_(j=0)^l N_jS_(l−j)=h_l because N_j≤2. Consequently h_(k+l+4)≥Σ_(i=0)^k N_i S_(k−i) S_(l+4)≥h_k h_l.

### u≥1: exact finite coefficient certificate

Define E(x,y)=Σ_(k,l≥0)(h_(k+l+4)−h_k h_l)x^k y^l. Let M(x,y)=D(x)D(y)E(x,y). The recurrence for h is homogeneous from degree 3 onward, so M has degree at most five in each variable: for i≥6 the complete convolution with D annihilates the shifted h sequence, and likewise in y; the H(x)H(y) part gives only (1+x²)(1+y²).

The coefficients for 0≤i,j≤5 are
M_ij=Σ_(r=0)^i Σ_(s=0)^j D_r D_s h_(i+j+4−r−s) − N_i N_j,
where N_i=1 if i∈{0,2} and zero otherwise.

Use the same multipliers Q(w) as in the strict positivity proof:
- 1≤u≤2: Q=1+w.
- 2≤u≤6: Q=1+w−cw²+w³/10+cw⁴, c=a−1.
- u≥6: Q=1+w−cw²+aw³+sw⁴, s=bc+a²−a−1.

As proved there, DQ has constant 1 and nonpositive remaining coefficients. Thus 1/(DQ) has nonnegative coefficients. It remains to show Q(x)Q(y)M(x,y) has nonnegative coefficients. This is an exact finite integer-polynomial assertion, not a numerical grid.

The [standalone certificate](../sims/path_square_supermultiplicativity_certificate.py) verifies it using the following specified integer arithmetic:

1. Set d_j=uD_j, the ascending integer-polynomial coefficient lists [u,−u,2u−2,−u²+2u−3,2−2u,−u,−u].
2. Compute U_k=u^k h_k for 0≤k≤14 by U_k=N_k u^k−Σ_(j=1)^min(6,k) d_j u^(j−1) U_(k−j).
3. For each cell compute R_ij=Σ_(r=0)^i Σ_(s=0)^j d_r d_s u^(r+s) U_(i+j+4−r−s)−N_iN_j u^(i+j+6). This equals u^(i+j+6) M_ij. The certificate checks divisibility by u^(i+j+3) and removes that power, obtaining Mbar_ij=u³ M_ij.
4. Multiply this 6×6 symmetric coefficient array by the coefficient lists of Qbar(x)Qbar(y), where Qbar is Q, 10uQ or u²Q in the respective ranges. These scales are positive.
5. For each resulting integer polynomial p(u), use u=(L+Hv)/(1+v) for [L,H]=[1,2] or [2,6], clearing by (1+v)^deg p; or use u=6+v on the last range. All resulting coefficients are nonnegative. The finite interval endpoint H follows by continuity. The code also checks signs of DQ and (1+w²)Q (the middle denominator check uses [2,3] and [3,6]).

The exact checks cover 28 upper-triangular cells for the first range and 55 for each later range, hence 138 cells. Symmetry gives every cell. Each transformation is finite polynomial addition and multiplication of integer lists. Since E is the resulting numerator divided by (DQ)(x)(DQ)(y), all its coefficients are nonnegative. The lemma follows.

## 2. Fractional path-square blocks have strict end determinants

A weighted block is a square of a path except the single distance-two edge across vertex v, which has weight λ∈[0,1]. Its clique-partition polynomial is affine in λ: any partition uses that edge at most once, and its coefficient is multiplied by λ precisely when some clique contains both endpoints. Let m,r≥2 be the left/right path-square lengths including v, total n=m+r−1.

Write P for the cut-vertex gluing at λ=0, Q for the full square at λ=1, and B=Q−P. Define for any family f of polynomials its end determinant Delta(f)=f_(−left) f_(−right)−f f_(−left,−right), where endpoint deletion carries through to the family and inherited weights. For the unweighted square Delta(Q)=T_(n−1).

The matrix of four endpoint deletion polynomials (rows and columns indicate whether the corresponding endpoint is deleted) is [[f,f_(−right)],[f_(−left),f_(−left,−right)]]. Its determinant is −Delta(f). The cut-vertex formula of the preceding manuscript gives the product of the two block matrices with middle matrix [[0,1],[1,−1]], of determinant −1. Hence Delta(P)=T_(m−1)T_(r−1)>0.

To compute Delta(B), enumerate clique partitions using the new edge (v−1,v+1). Its clique can be the pair of endpoints, or the triple including v. In the pair case the remaining v is singleton or matched with v−2 or v+2. There are no other choices because the maximum distance is two. Thus
B_(m,r)=t(2+t)F_(m−2)F_(r−2)+t²(F_(m−3)F_(r−2)+F_(m−2)F_(r−3)).
For m,r≥3, deleting an extreme decreases the respective length by one, and F_(−1)=0 covers the boundary. The 2×2 deletion matrix of B is the product of the two 2×2 matrices formed from consecutive vectors (F_(m−2),F_(m−3)), (F_(m−3),F_(m−4)) and the corresponding right vectors, with middle matrix [[t(2+t),t²],[t²,0]]. The three determinants are −T_(m−3), −t⁴, −T_(r−3). Thus Delta(B)=t⁴T_(m−3)T_(r−3). If m=2 or r=2, the corresponding endpoint deletion removes the new edge, so Delta(B)=0.

Exact quadratic polarization of a 2×2 determinant gives
Delta((1−λ)P+λQ)=(1−λ)Delta(P)+λDelta(Q)−λ(1−λ)Delta(Q−P).
By the lemma with k=m−3,l=r−3,
T_(n−1)=u^(n−1)h_(k+l+4)≥u^4 T_(m−3)T_(r−3),
since n−1=k+l+4. Therefore in every case
Delta((1−λ)P+λQ)≥(1−λ)Delta(P)+λ²Delta(Q)>0.
This is strict at every negative real t and throughout the closed unit interval of λ.

## 3. From end determinants to oriented interlacing

Consider any connected width-at-most-three graph on the ordered vertices: all adjacent edges present, any subset of distance-two edges present, with at most one distance-two edge assigned a weight in (0,1). A zero-weight distance-two edge at an internal vertex makes that vertex a cut vertex. Split at every such vertex. Each block is a pure square, a bridge, or a square with a single fractional defect. Each has strict positive end determinant by the previous results. The endpoint deletion matrix product through the same middle matrix of determinant −1 proves that the global end determinant is the product of these positive determinants. This statement remains true for induced extreme deletions; their inherited order and weights are of the same kind. A bridge between formerly disjoint components may have a fractional weight λ>0; its determinant is −λt>0 and the same product argument applies. Zero-weight bridges split into components.

Induct on the number of vertices to establish real-rootedness and that the ratio to either extreme deletion is positive Pick. The single vertex and the empty graph have polynomial 1. For a connected graph of order ≥2 write A=W_G, L=W_(G−right), R=W_(G−left), C=W_(G−left−right). Induction gives real-rootedness and positive Pick ratios L/C, R/C (extreme deletion in each shorter graph). The strict end determinant LR−AC>0 on t<0 implies that C and L have no common negative root. All roots of C are negative; by the simple-pole property of a Pick rational function, C therefore has simple roots. Likewise L is constant or has simple negative roots because zeros of a nonconstant Pick rational function have positive derivative. At each zero x of L, AC<0 and L'/C>0, so A(x)/L'(x)<0. The degree of A is either deg L or deg L+1: maximum clique-partition weight degree is number of vertices minus the minimum number of cliques, and deleting one vertex changes this maximum by zero or one (extend a partition by a singleton, or remove the vertex from its clique). All eligible nonzero-weight clique partitions have positive leading coefficient. A(0)=1 and positive leading coefficient give the same sign-counting argument as for F_n: one root in each internal gap, one between the largest root of L and zero, and one to the left of the smallest root if the degree increased. These exhaust all roots; the constant-L cases follow directly from the degree bound and positive coefficients. Thus A is real-rooted, and A/L is positive Pick by its negative residues and nonnegative slope. Swap left and right for A/R. Disconnected components multiply; zero-weight bridges are the product case.

## 4. The source interpolation question in width three

For two naturally ordered unit interval orders differing by one removed comparability, the two incomparability graphs differ by one added edge, and every clique partition present in the smaller graph contributes unchanged. Each new clique partition contains both endpoints in one clique and contributes with factor λ. Thus the original interpolation is exactly the weighted clique-partition polynomial of the larger graph with that one edge weight λ.

If the larger graph has clique number ≤3, the added edge has label distance one or two by the umbrella property. In the first case it joins two components (an edge of distance two crossing a missing adjacent edge would violate the umbrella property), giving a fractional bridge. In the second it is the single fractional distance-two edge treated above. The induction proves real-rootedness for all λ∈[0,1] and any number of vertices. In particular both questions have affirmative answers without size restriction in width at most three.

Unrestricted width≥4 and several simultaneous fractional distance-two edges remain open here. The finite sign certificate is exact, but the analytic and combinatorial arguments still require independent mathematical review and the new partial theorem needs priority clearance.

## 5. Kernel-checked finite certificate

The finite polynomial sign certificate was additionally kernel-checked in Lean 4.36.0-rc2: [PathSquareCertificates.lean](../sims/PathSquareCertificates.lean), 70 declarations proved with `decide`, no sorry or native_decide. The 138 sign cells are included; the surrounding real-variable and combinatorial arguments remain paper proofs.
