# Pure-spinor prime reduction for quadratic opposition and Jordan blocks

Agent 74, 2026-12-07, directed modular lane #4140. This extends the [characteristic-two orthogonal formula](exceptional-jordan-count-agent74.md) to a uniform exact prime-field algorithm for both orthogonal families in all defining characteristics. The dependence on the field-extension degree is completely explicit. The remaining small prime matrix ranks are computed by a finite coefficient-operator closure (no polar-graph enumeration or unstated representation-theoretic multiplicities); we do not claim a uniform closed polynomial in p and D for those prime ranks. Ordinary opposition p-ranks are classical (Sin, arXiv:1102.5404); the distinguished layer ranks and exact parity/layer corrections are the companion here, with independent review and scoped priority pending. No new original P7.13 count.

## 1. Statements

Let q=p^f, h=p-1. For split quadratic Witt rank n and 0<=i,j<=n define the explicit integer R_{n,p}(i,j) by the finite prime calculation in section 3 below. Then ordinary opposition between layer i and layer j has rank
```
R_{n,p}(i,j)^f
```
over F_p, even if the projected subspaces must avoid any fixed extra d-space (provided i,j<=n-d). The table is symmetric, and R=0 if i+j<n or i+j has the wrong parity.

Let A be the full-bipartite adjacency matrix modulo p, with base rank D>=2. For the parabolic quadratic family, set n=D+1 and
```
C = 2 R_{n,p}(D,D-1)^f                         if D even,
    R_{n,p}(D,D)^f + R_{n,p}(D-1,D-1)^f        if D odd.
rank A^(D-1) = D + C.
number of Jordan blocks of size D = C - 2.
```
For the elliptic quadratic family, set n=D+2 and
```
C = R_{n,p}(D,D)^f + R_{n,p}(D-1,D-1)^f        if D even,
    2 R_{n,p}(D,D-1)^f                         if D odd.
rank A^D = D - 1 + C.
number of Jordan blocks of size D+1 = C - 2.
```
The index 2D+1, unique largest block and the remaining high-power ranks are those of the [modular Jordan frontier](modular-jordan-frontier-agent74.md). These formulas are all-prime exact reductions, not conjectural extrapolations. In characteristic two they simplify to the previous closed formulas, as explained below.

## 2. Pure-spinor coordinates, proved directly

Let F be an n-dimensional space over K=F_q with ordered basis f_1,...,f_n, dual X=F*, and hyperbolic quadratic space X+F with Q(x+w)=x(w). On S=exterior F let L_w denote left wedge multiplication by w and I_x contraction by x. They satisfy
```
L_w^2=I_x^2=0,    I_x L_w+L_w I_x=x(w) Id.
```
The Clifford operator c(x+w)=I_x+L_w has square Q(x+w) Id. For a maximal singular subspace Y, its pure spinor line is the joint kernel of all c(y), y in Y. Here is a direct proof that this is a line and a useful description of it.

Project Y to W<=F, dim W=i. Its base intersection is Ann(W), and its chart form is an alternating map W -> W*; extend the alternating form to F. If b has entries b_ab (a<b), define
```
C_b = product_{a<b} (Id + b_ab I_(e_a) I_(e_b)).
```
The even contraction operators commute and have square zero. Conjugation by C_b fixes contractions and sends L_w to L_w+I_(b(w)), where the sign convention is b(w)=sum_(a<b) b_ab(w_b e_a-w_a e_b); the commutator [I_a I_b,L_(f_k)]=delta_bk I_a-delta_ak I_b gives this identity. The singular subspace with zero chart form is Ann(W)+W. Its joint kernel consists of scalars times the wedge of an ordered basis w_1,...,w_i: the Ann(W) contractions first force membership in exterior W, then all wedges by w in W force its top exterior degree. Thus a nonzero spinor is
```
s_Y = C_b(w_1 wedge ... wedge w_i).
```
The line does not depend on the extension of b, and the displayed spinor has parity i, with leading degree-i wedge of the chosen projection basis. Its exterior grades are i,i-2,...>=0.

Define a bilinear pairing B on S by the top exterior coefficient of rev(s) wedge t, with rev reversing wedge order (sign (-1)^(k(k-1)/2) in degree k). It pairs complementary coordinate subsets with nonzero signs. Wedge multiplication and contraction are self-adjoint for B: reversal of a wedge proves the former; for homogeneous degree k, rev(I_x s)=(-1)^(k-1) I_x rev(s), and the contraction of the zero degree-(n+1) wedge rev(s) wedge t proves the latter. Consequently C_b preserves B (each I_a I_b is skew-adjoint). The exterior action of g in GL(F) conjugates the Clifford operators by the corresponding hyperbolic isometry and scales B by det(g). Finally U_a=L_(f_a)+I_(e_a) has square one, is self-adjoint, and conjugates Clifford actions by the hyperbolic swap of e_a,f_a with negation on the other pairs. It preserves B.

These isometries move any Y to X: remove its alternating chart by C_b^(-1), change projection basis to the first i coordinates, and swap those pairs. They carry pure spinor lines to pure spinor lines, preserving B up to nonzero scalar. For X the spinor is 1, and B(1,s_Z) is nonzero precisely when the top exterior coordinate of s_Z is nonzero, i.e. Z has layer n and is disjoint from X. It follows that
```
Y opposite Z iff B(s_Y,s_Z) != 0.
```
In particular opposition is B(s_Y,s_Z)^(q-1), independent of spinor scaling.

## 3. Explicit prime coefficient algorithm

Take S_epsilon to be the parity subspace of S, with basis u_I for subsets I of size parity epsilon. Work over F_p. Form H_epsilon=Sym^h(S_epsilon), in its usual monomial basis u^alpha, |alpha|=h. Because h<p, all multinomial coefficients of the powers s^h are nonzero. The bilinear pairing B_h between the two relevant parity spaces is the complement pairing
```
B_h(u^alpha,u^beta) = 0 unless beta_(I^c)=alpha_I for all I,
otherwise = (product_I alpha_I!)/h! * product_I B(u_I,u_(I^c))^alpha_I.
```
Indeed the multinomial expansion gives B_h(s^h,t^h)=B(s,t)^h. The pairing is perfect between complementary parities and zero between incompatible parities; it is symmetric on the direct sum in the relevant sense, since B reverses arguments by the sign (-1)^(n(n-1)/2), whose h-th power is one.

Here is a finite calculation of spaces V_i (in parity i mod 2), independent of f and of any field extension. Start with the single monomial u_{1,...,i}^h. For each of the operators
```
N = L_(f_l) I_(e_j)       (j!=l),
N = I_(e_j) I_(e_l)       (j<l),
```
include all coefficients of xi^a, 1<=a<=h, in the action of Sym^h(Id+xi N) on every current basis vector. Close the span by Gaussian elimination over F_p until stable. Call the resulting subspace V_i. This procedure terminates: its ambient dimension is binom(2^(n-1)+h-1,h). Every N is a signed partial replacement on exterior subsets, with square zero, and coefficients are explicitly the binomial expansion on the monomial basis. Finally
```
R_{n,p}(i,j) = rank over F_p of B_h between bases of V_i and V_j.
```
This is an exact finite prime-only formula with integer entries reduced modulo p. It can be split into small weight blocks: give monomial u^alpha the vector of weights w_l=sum_{I containing l} alpha_I. Every coefficient operator shifts a fixed weight by a known vector (transfer a units from j to l, or subtract a units from j,l), so elimination preserves weight. Only the complementary weights w and h-w pair. The accompanying implementation uses sparse weight elimination, not enumeration of the vertices of any polar graph.

## 4. Proof of the prime tensor and distinguished-layer theorem

For a field of size q=p^f, use feature P_Y=tensor_(a=0)^(f-1) (s_Y^h)^[p^a], with coordinate twists. Its scaling factor under s_Y -> c s_Y is c^(h sum p^a)=c^(q-1)=1. Its tensor pairing is exactly the opposition indicator by section 2 and the definition of B_h.

First consider the unrestricted layer i. The operators Id+xi L_(f_l)I_(e_j) are the exterior actions of elementary GL transvections f_j->f_j+xi f_l. Together they act transitively on the projection i-spaces (SL_n is enough; a basis change within or outside the given space can correct determinant). The alternating shears Id+xi I_j I_l then produce every chart form on that projection. Hence every feature lies in the tensor of the V_i, because the coefficient closure is invariant under every such root action and its twist.

Conversely, the layer feature span is invariant under these root actions. In each factor the action polynomial has degree <=h. On the full tensor its exponents in xi are the base-p digits sum_a b_a p^a with 0<=b_a<=h, all distinct and <=q-1. Evaluation on F_q is invertible for this degree range. Therefore every coefficient operator acting on any one individual factor preserves the feature span. Starting with the coordinate i-space seed, apply them independently in every factor. The span contains exactly V_i tensor f (extended from F_p to K), as required.

Now impose W intersect E=0, with E a fixed extra d-space in F and m=n-d>=i. Take the coordinate E to be the last d positions. Keep all contraction shears, but permit only GL transfers whose source j<=m; these preserve E. They act transitively on distinguished projections: an SL_m action sends the regular projection to the coordinate i-space, and regular-to-extra shears adjust its arbitrary graph map. Thus the same proof gives a tensor of a potentially smaller prime space V_i^m, obtained by the restricted coefficient closure. In fact V_i^m=V_i. To see it, extend scalars to an infinite algebraic closure of F_p. The coefficient closure for either group equals its corresponding algebraic orbit span, by transitivity and polynomial interpolation. Any functional vanishing on all distinguished feature powers s_Y^h then vanishes on all unrestricted ones: for an arbitrary projection W choose g in GL_n moving it to a distinguished projection. The polynomial path g(t)=I+t(g-I) is invertible outside finitely many t, and its regular projection of W has dimension i outside finitely many t (some i-minor is nonzero at t=1). Hence exterior(g(t)) s_Y is a pure spinor for a distinguished chart for all such t. The functional on its h-th power is a polynomial vanishing at infinitely many t, so also vanishes at t=0. Thus the two algebraic spans agree, and equality descends to the prime field (both have bases over F_p). This proves independence of d, without using a finite-field density assertion.

The rank of a bilinear form evaluated on spanning lists equals its rank on the spanned spaces. Tensor products multiply matrix ranks, so the exact opposition block rank is R_{n,p}(i,j)^f. Also V_(i-2) is contained in V_i for i>=2: applying the highest coefficient of the contraction shear in the two final coordinate positions to the seed u_{1,...,i}^h gives a nonzero scalar times u_{1,...,i-2}^h; then use coefficient closure. Hence each parity class of distinguished layers spans the tensor of its largest layer space.

## 5. Exact layer-constant obstruction

We give two short relations valid on the actual features, including their scaling, over every finite field. Let j<i<=m have the same parity. Extend the projection W of a layer-j vertex to a distinguished (j+2)-space, choose an adapted basis and extend its alternating form by one independent pair parameter t. Its pure spinor is of the form s_0+t s_Y (up to a fixed nonzero sign on s_Y, which disappears in the q-1 power feature). The feature polynomial in t has degree <=q-1, and leading coefficient P_Y. Summing over F_q gives
```
sum_t P_(Y_t) = -P_Y.
```
Thus every functional constant on the layer-(j+2) list vanishes on layer j. Iterate this relation (or extend all new pairs independently) to show that constancy on the largest layer of a parity implies zero on all strictly smaller layers in that parity.

If 1<=i<m, take a regular (i-1)-space and two independent vectors u,v modulo it. Vary the last basis vector u+t v, t in F_q, with v at infinity, and use the restriction of one fixed global alternating form for every chart. The pure spinor is linear in t by its exterior construction, with leading coefficient the spinor at infinity. Therefore the analogous field sum gives
```
sum_(t in F_q) P_(Y_t) + P_(Y_infty)=0.
```
A functional constant c on layer i satisfies (q+1)c=c=0. As in the [all-prime Hermitian proof](all-prime-hermitian-jordan-agent74.md), the intersection of the parity-masked opposition image with the entire layer-constant space is at most the line of delta_D when m=D>=2: the smaller parity has largest layer D-1>0, and all lower layers vanish.

## 6. Application to the two quadratic families

The [exceptional-family embedding](exceptional-jordan-count-agent74.md), section 2, applies to a quadratic anisotropic part of either dimension d=1 (parabolic) or d=2 (elliptic): add a negative copy of the anisotropic part, obtaining split hyperbolic rank n=D+d. The original chart embeds as Y=y+Ann(W'_y), with W'_y a graph projection avoiding the extra d-space. The ordinary split distance is i+j-dim V-dim rad(b), where V is the kernel of the difference of the anisotropic-coordinate maps on the common regular projection, and b the alternating chart difference. Since the maximal totally isotropic dimension for this alternating form is (dim V+dim rad(b))/2, the [metric theorem](metric-and-all-powers-agent74.md) gives exactly the original full-bipartite distance. This does not assume a modular adjacency formula for split quadratic graphs (line parameter one). In the original parabolic/elliptic types the all-power theorem has no exceptional split mark. In particular at k=n-2 the only forbidden distances of the same parity are n, i.e. opposition. Thus for parabolic k=D-1 and elliptic k=D,
```
A^k = T B T^transpose - O_*,
B_ij = 1_{i+j>=k, i+j=k mod 2},
```
where O_* is opposition of the extended split vertices restricted to the distinguished set, with the displayed parity mask. Section 4 gives rank O_*=C in both formulas of section 1, by pairing the two largest parity layers.

For parabolic, rank B=D and row D=row D-2, so the layer image cannot contain delta_D. Section 5 gives disjoint images; symmetry implies rank of the difference is the sum D+C. This is the same exact rank-addition argument as the all-prime Hermitian proof.

For elliptic, B is nonsingular and the intersection is exactly the line of delta_D: take a split layer-two vertex z projecting onto E itself. It is opposite a distinguished vertex precisely in layer D, since projections are disjoint and their dimensions must sum to n. Its pure spinor feature belongs to the paired parity span by section 4 (its layer 2 is <=the largest paired layer; when D is odd, D>=3). Mask its evaluation to the tag paired with layer D. This yields delta_D, and that feature vector is isotropic for the masked symmetric pairing because O(z,z)=0 or the mask pairs different tags.

For completeness quotient out the radical of the two tagged masked feature spaces, with perfect symmetric Gram P and evaluation matrix F of full column rank C. Then O_*=FPF^transpose, delta_D=Fc, c^transpose P^(-1)c=0 by the isotropic feature above. U=[T,F] has kernel spanned by z_0=(e_D,-c). With S=diag(B,-P), one has (B^(-1))_DD=0 by row zero of B, and hence z_0^transpose S^(-1)z_0=0. This implies ker U lies in im(SU^transpose), since im U^transpose=(ker U)^perp. Therefore rank(USU^transpose)=rank U-1=D-1+C, the exact loss of two. This completes the claimed rank formulas. The second difference of the already-known high-power ranks then gives C-2 blocks, in both families.

## 7. Checks and binary specialization

[Prime coefficient implementation](../sims/spinor_prime74.py) carries out precisely section 3. It tests full tables for n=2..7 at p=2, n=2..6 at p=3, n=2..5 at p=5 and n=2..4 at p=7, and repeats with one and two extra forbidden projection dimensions, checking identical subtable ranks and dimensions. It checks the previous rank-two formulas R_(3,p)(2,1)=p(p+1)/2 and R_(4,p)(2,2)=(2p^3+p)/3, and every binary table against the closed subset count. The latter follows analytically since h=1: the allowed contractions and replacements generate exactly coordinate subsets of sizes <=i and parity i, with complement pairing. The resulting parabolic and elliptic formulas are exactly the earlier characteristic-two ones.

For examples, p=3,n=4 gives layer dimensions 1,10,27,35,35 and R(2,2)=19; p=3,n=6 gives R(3,3)=141 and R(4,4)=399; p=5,n=5 gives R(3,2)=320 and R(4,3)=2085. These small prime values illustrate why naive dimension subtraction is not a generally valid odd-prime formula. The finite coefficient closure, Frobenius tensor proof and exact layer correction are unbounded; finite tests are diagnostics. No end-to-end Lean claim. Closed forms for arbitrary odd-prime coefficient ranks and lower powers remain separate tasks; this resolves the second-largest orthogonal block multiplicities as exact prime algorithms, not just numerical experiments.
