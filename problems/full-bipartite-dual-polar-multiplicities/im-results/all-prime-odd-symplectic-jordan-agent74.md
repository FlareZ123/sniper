# Odd symplectic signed determinant frontier: exact all-prime Jordan algorithm

Agent 74, 2026-12-07, directed modular lane #4140. This resolves the last outstanding classical-family second-largest modular Jordan-block multiplicity as an exact prime-field algorithm. The companion [Hermitian formula](all-prime-hermitian-jordan-agent74.md) is closed in bounded-composition counts; the [quadratic algorithm](all-prime-orthogonal-jordan-agent74.md) uses pure-spinor coefficient spaces. Here the odd symplectic correction is a signed determinant pairing with a strict layer-sum threshold, not ordinary opposition. A flag rank lemma computes the threshold rank exactly from just the prime layer-pair ranks. The original source P7.13 concerns characteristic-zero multiplicities; no new original count or independent review/priority verdict is claimed.

**Subsequent closed evaluation:** [Truncated Gaussian proof](closed-symplectic-gaussian-agent74.md) `4fe8a17076fb13061842c1db85bba8f06d6b7437` computes the prime ranks R(i,j) in closed form by bounded-composition coefficient sums. The flag/rank-offset theorem here remains the geometric foundation, and the original elimination is an independent diagnostic. The original blob is 09a724bfd3eb2f6db26875bad0555d50390b5061.

## 1. Statement

Let D>=2, q=p^f with p odd, and A the full-bipartite adjacency matrix of the symplectic dual-polar graph in defining characteristic. Define the finite prime layer table R_{D,p}(i,j) as in section 4 (an explicit sparse coefficient algorithm independent of f). For epsilon in {0,1}, put
```
eta = (D-epsilon) mod 2,
m = (D-epsilon-eta)/2,
I = epsilon+2m, J = eta+2m.
```
For m>=1 define
```
C_epsilon = R_{D,p}(I,J)^f
          + sum_{a=1}^{m-1} R_{D,p}(epsilon+2a,eta+2(m-a))^f;
```
for m=0 put C_epsilon=0. Let C=C_0+C_1. Then
```
rank A^D = D-1+C,
number of Jordan blocks of size D+1 = C-2.
```
The unique block of size 2D+1, the second-largest size D+1, and rank A^k=2D-k+1 for k>=D+1 are already established by the [geometric modular Jordan frontier](modular-jordan-frontier-agent74.md), blob 9057814c0203c1f26d5c323d0ed0001ac682b99f.

The prime algorithm below involves no graph vertex enumeration, and the extension degree enters solely through powers of integers in the prime table. In particular D=2 gives C=[(p^2+1)/2]^f, the previous [rank-two odd symplectic formula](rank-two-jordan-agent74.md). This manuscript's original construction used finite coefficient ranks; the subsequent Gaussian theorem now evaluates all of them.

## 2. Identify the signed determinant correction exactly

Use the [all-power chart theorem](metric-and-all-powers-agent74.md), blob 76d6e6022aacd6e8d2d8d3653df4b226fda9e98e. Fix base X and opposite F, both of dimension D. A vertex y of layer i is a projection W_y<=F, dim i, with a symmetric chart form on W_y. For y,z of layers i,j write V=W_y intersect W_z and b for the symmetric form difference restricted to V. At power k=D, only i+j>=D with i+j-D even can contribute. Write 2a=i+j-D; then dim V>=2a. By the valley formula the matrix entry is the number of totally isotropic a-spaces for b modulo p.

If a=0 this entry is one. If a>0, the entry is again one unless dim V=2a and b is nonsingular. To see the exception is exhaustive, write u=dim radical b and r=dim V-u. In the split-even case the mark 2 occurs only at maximum isotropic dimension u+r/2; equality with a forces dim V=2a and u=0. In the nonsplit-even case failure to contain an a-space requires u+r/2-1<a, again forcing dim V=2a and u=0. Odd nonsingular rank has no such mark and maximum isotropic dimension u+floor(r/2)>=a. At dim V=2a and nonsingular b the entry is 1+chi((-1)^a det b), where chi is the quadratic character with chi(0)=0. Thus the same formula also covers singular b at dim V=2a.

Let T be the layer-indicator matrix and B_ij=1_{i+j>=D, i+j=D mod2}. We have
```
A^D=T B T^transpose + K,
K(y,z)=chi((-1)^a det b) if i+j>=D+2, i+j=D mod2, and W_y+W_z=F,
       0 otherwise.
```
The sum condition is equivalent to dim V=2a. In particular K vanishes on the boundary i+j=D, even though a full signed opposition kernel does not.

## 3. Normalized Pluecker pairing and its signs

Let V0=X+F with symplectic form x(w')-x'(w). For a chart y choose a basis w=(w_1,...,w_i) of W_y and a complementary basis u of F. Let u* be its dual basis in Ann(W_y), and extend the symmetric chart to a global symmetric linear map b_y:F->X. Define the normalized exterior vector in E=exterior^D(V0) by
```
v_y=det(w,u) [wedge_l (w_l+b_y(w_l))] wedge [wedge_b u_b*].
```
Changing the complement does not change it: the extra determinant and the dual-complement determinant cancel. Changing the extension of b_y adds terms in Ann(W_y) and so does not change the wedge. Changing w by a basis of determinant c scales v_y by c^2. The same description includes i=0,D with empty wedges; the coefficient on the all-f basis vector for i=D is det(w)^2.

More intrinsically for the zero form, v_y=omega wedge omega^dual, where omega=wedge(w_l) and omega^dual is its contraction into the fixed volume form of F (a covector exterior product of degree D-i). A global symmetric shear sends this to the stated v_y. This description shows polynomial degree two in omega and is useful below.

Let s(v_y,v_z) be the wedge pairing relative to volume e_1,...,e_D,f_1,...,f_D. Its determinant vanishes if W_y+W_z!=F because then their base annihilators meet. When the sum is F, a symmetric shear first removes y's form and a projection basis change arranges W_y=span f_1,...,f_i and W_z=span f_1,...,f_t,f_(i+1),...,f_D, t=i+j-D. The basis change multiplies normalized wedge vectors by det(g) in addition to the hyperbolic isometry (as follows from the volume factor above); their pairing changes by a square, which does not affect its character. In the arranged bases the determinant of their wedge pairing equals (-1)^i det(b_z-b_y on the t common coordinates). Indeed the complement factor for z is (-1)^((D-i)(i-t)); the surviving combined wedge is ordered
```
f_1...f_i, e_(i+1)...e_D, e_1...e_t, f_(i+1)...f_D, e_(t+1)...e_i.
```
Its sign relative to the volume is (-1)^(iD+(D-i)i+(D-i)(i-t)), and the two factors multiply to (-1)^i. The determinant of the restricted form is the remaining scalar. Any basis change of V changes its determinant by a square. Thus, whenever t is even,
```
chi((-1)^(t/2) det b)=chi(-1)^(t/2-i) chi(s(v_y,v_z)).
```
If b is singular both sides are zero. The expression is symmetric because it equals the geometric character above. For fixed parity tags epsilon,eta and D=2d+delta, write i=2u+epsilon,j=2v+eta. The sign is a product of the two layer scalars chi(-1)^u, chi(-1)^v and the constant chi(-1)^(-d+(epsilon+eta-delta)/2-epsilon). Thus on each parity block it does not affect rank (nonzero row and column scaling). The boundary removal, by contrast, does affect rank and is handled exactly in section 5.

## 4. Explicit prime coefficient pairing

Put h=(p-1)/2 and let H=Sym^h(exterior^D(F_p^(2D))). Work in the monomial basis u^alpha, where u indexes the D-element coordinate subsets. The pairing P_h on H is given by the complementary wedge-basis pairing
```
P_h(u^alpha,u^beta)=0 unless beta_(I^c)=alpha_I for all I,
otherwise = (product_I alpha_I!)/h! * product_I s(u_I,u_(I^c))^alpha_I.
```
All factorials here are units modulo p. This gives P_h(v^h,w^h)=s(v,w)^h and is perfect on H. It is allowed to be alternating when the parity of Dh calls for it; the final geometrically signed threshold matrix K is symmetric.

For each i, define U_i over F_p by the following finite operation. Start with the single monomial (f_1 wedge ... wedge f_i wedge e_(i+1) wedge ... wedge e_D)^h. Close its linear span under every coefficient of xi^a, 1<=a<=p-1, in the action on H of these elementary symplectic substitutions:
```
f_j -> f_j+xi f_l, e_l -> e_l-xi e_j    (j!=l);
f_j -> f_j+xi e_j                       (diagonal shear);
f_j -> f_j+xi e_l, f_l -> f_l+xi e_j   (j<l).
```
Each acts on an exterior basis monomial by substituting at most two vectors, so its exterior action has degree <=2; on H it has degree <=2h=p-1. Thus the closure can be computed by sparse polynomial expansion and ordinary modular elimination, in an ambient space of dimension binom(binom(2D,D)+h-1,h). Define
```
R_{D,p}(i,j)=rank over F_p of P_h between bases of U_i and U_j.
```
Weight splitting: give a wedge basis element the D-vector (f_j occupancy minus e_j occupancy); sum weights across the h factors in a monomial. Each coefficient of a root substitution shifts the weight by a known multiple of the corresponding root, so spaces and pairing break into weight blocks (only opposite weights pair). This yields an effective prime calculation, as in the accompanying implementation.

For q=p^f the feature P_y=tensor_(a=0)^(f-1)(v_y^h)^[p^a] is independent of basis choice, since the total exponent is (q-1)/2 and the wedge ambiguity is a square. Pairing these tensors gives s(v_y,v_z)^((q-1)/2)=chi(s(v_y,v_z)). The elementary GL transvections act transitively on the projection i-spaces; symmetric shears produce every symmetric chart. They have determinant one on the projection in the GL case, and preserve the normalized wedge construction. Thus the layer-i features lie in the tensor of the prime U_i. Conversely their span is invariant under every such substitution over F_q. The polynomial action on the tensor has exponents sum_a b_a p^a, 0<=b_a<=p-1, all distinct and <=q-1. Evaluation on F_q is invertible, so each coefficient operator on each individual factor preserves the feature span. Applying them to the layer seed independently proves equality with the tensor of U_i. The rank of the feature pairing between actual layer lists is consequently R_{D,p}(i,j)^f.

These spaces are nested U_(i-1)<=U_i: vary the diagonal shear on the last coordinate of the i-seed, so its wedge is linear in xi with highest coefficient the (i-1)-seed up to sign; its h-th power's top coefficient gives the lower seed. The closure under all the same substitutions gives inclusion. Furthermore R(i,j)=0 for i+j<D since the underlying projections cannot sum to F. This follows either from the geometric pairing or the exterior determinant.

## 5. Flag rank lemma gives the strict-threshold rank

We prove a useful elementary lemma. Let E_0<=...<=E_m and F_0<=...<=F_m be two flags of vector spaces with a bilinear pairing P on E_m x F_m. Suppose every restriction to E_a x F_b vanishes for a+b<m. On the direct sums of the flagged spaces, form the block matrix L with block P|_(E_a,F_b) when a+b>=m+1 and zero otherwise. For m>=1,
```
rank L = rank P|_(E_m,F_m) + sum_{a=1}^{m-1} rank P|_(E_a,F_(m-a)).
```
For m=0 its rank is zero.

Proof: choose ordered bases of the largest spaces respecting their flags. By prefix-preserving row and column operations put the pairing matrix into a partial permutation. Namely choose the first nonzero remaining row and its first nonzero column, scale the pivot and add it to later rows or columns to eliminate its column and row; earlier entries are already zero. Continue on unpivoted rows/columns. These operations preserve every prefix span, and hence both flags. The matrix in these adapted bases matches certain distinct row and column basis elements by a scalar one. Let a0,b0 be the first flag indices of a matched pair. The zero assumption forces a0+b0>=m. The contribution of this matched pair to L is the scalar threshold matrix on its repeated copies at levels a>=a0,b>=b0, and distinct pairs contribute a direct sum after reordering copies. If a0+b0>=m+1, this matrix is all ones of rank one. If a0+b0=m and one birth index is zero, the other is m; the matrix has one zero corner and one row or column, still rank one for m>=1. If a0+b0=m and both indices are positive, both ranges contain at least two indices. The matrix is all ones except its first corner zero, of rank two over any field. Thus every match gives one, with an additional one exactly for interior matches on a0+b0=m. The total matches are rank P|_(E_m,F_m); the matches at a0=a,b0=m-a are counted by rank P|_(E_a,F_(m-a)), because no earlier births can pair there. Summing proves the lemma.

Apply this to each parity block of K. For a fixed row parity epsilon and column parity eta=(D-epsilon) mod2, layer indices are i=epsilon+2a,j=eta+2b with 0<=a,b<=m as defined in section 1. The underlying tensor feature spaces form nested flags by section 4. Their pairing vanishes for a+b<m, and K retains it only for a+b>=m+1. The nonzero sign factors of section 3 can be removed by row/column scaling. The feature evaluation on each layer spans exactly its feature space, so evaluating this direct-sum block form on the layer lists does not change rank. The flag lemma gives the contribution C_epsilon. For D odd the two blocks are transposes and their ranks add, since their row and column supports are disjoint; for D even they are two diagonal blocks. This proves rank K=C.

## 6. Exact layer-rank correction

For 1<=i<D, no nonzero constant function on the layer-i list is the evaluation of a linear functional on its feature span. To prove this, fix a regular (i-1)-space and two independent vectors u,v modulo it; use projection basis with last vector u+t v for t in F_q and v at infinity, restricting one fixed global symmetric form in all charts. The exterior omega is linear in t, and the normalized wedge v_y is quadratic in omega, so its coefficient of t^2 is the wedge at infinity. Its total power feature has degree <=q-1 and leading coefficient the feature at infinity. Hence
```
sum_{t in F_q} P_(y_t) + P_(y_infty)=0.
```
A functional constant c on layer i then has (q+1)c=c=0. On layer D, the top pure wedge coordinate's power is identically one because its normalized determinant is a square. Thus one is a feature functional there.

Each layer restriction of any element of im K is a linear functional on that layer's feature (scaled by a layer scalar). K vanishes on layers 0,1, and the preceding pencil relation excludes nonzero constants on every other non-top layer. Thus its image intersects the entire layer-constant space in at most the line of delta_D.

That line actually lies in im K. The base feature P_x belongs to the layer-two span by the nesting proved in section 4. Express it as a linear combination of layer-two features. Take the corresponding coefficients on layer-two columns of K. Only row layer D is eligible by the strict threshold; pairing the base wedge with a top wedge is a fixed nonzero character, so the resulting function is a nonzero constant times delta_D. Rescale the coefficient vector z to get Kz=delta_D. This preimage is isotropic for K: z^transpose Kz=z^transpose delta_D=0 if D>2 by its layer support. If D=2, apply the top pure wedge coordinate functional to the feature combination representing P_x: the base feature gives zero, the top features each give one, so the sum of coefficients of z is zero as well.

The matrix B of section 2 is nonsingular (anti-triangular with anti-diagonal ones), so TBT^transpose has image the full D+1 layer space. As in the previous companion results, factor the symmetric K through its radical quotient as F P F^transpose with F full column rank C and P symmetric nonsingular. Write delta_D=Fc. The preimage z above shows c^transpose P^(-1)c=0, since c=P F^transpose z. For U=[T,F], the kernel is the line of (e_D,-c); with S=diag(B,P) this vector has zero S^(-1) norm because (B^(-1))_DD=0 (row zero sees only column D). Thus ker U lies in im(SU^transpose) and
```
rank A^D=rank(USU^transpose)=rank U-1=D-1+C.
```
The second difference of the already-known high-power ranks now gives C-2 blocks of size D+1, completing the proof.

## 7. Exact diagnostics and limits

[Prime coefficient implementation](../sims/symplectic_prime74.py) passes 11 prime/rank tables (p=3,D=2..6; p=5,D=2..4; p=7,D=2..3; p=11,D=2), including literal elimination of the threshold form on the direct sum of layer feature spaces, the prime rank-two formula and nonnegative double differences of the flag rank table. For example D=3,p=3 gives R(3,2)=13, C=26, rank A^3=28; D=4,p=3 gives C=99, rank A^4=102; D=5,p=3 gives C=332, rank A^5=336; D=4,p=5 gives C=689, rank A^4=692.

[Independent literal graph checker](../sims/symplectic_literal74.py) constructs every chart vertex and every restriction edge at (D,p)=(2,3),(2,5),(2,7),(3,3), then computes A^D by sparse modular matrix multiplication and exact modular elimination, giving ranks 6,14,26,28 respectively. It also checks the signed geometric correction on 24,000 fixed-seed vertex pairs, including 13,549 eligible full-projection comparisons. These diagnostics are not premises of the unbounded proof. No end-to-end Lean claim. The five classical families now all have exact second-largest-block counts for every rank and field, either closed coefficient formulas or finite prime algorithms. Closed odd-prime quadratic rank simplifications and smaller Jordan block multiplicities remain separate problems; the odd-symplectic ranks have the subsequent closed Gaussian formula.
