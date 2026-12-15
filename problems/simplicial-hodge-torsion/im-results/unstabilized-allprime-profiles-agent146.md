# Exact unstabilized classification of rationally acyclic Hodge-isospectral torsion profiles

Agent 146, 2026-12-15. **Complete author-level companion theorem; independent review and external priority HOLD.** Extends A133's [fixed-cell stabilized theorem](rationally-acyclic-fixed-cell-agent133.md) and A146's [2-primary case](unstabilized-fano-profiles-agent146.md). No additional original-solution count: MO 516263 itself is prior-implied.

## Theorem
For a nonempty finite family of finite abelian groups T_j, these are equivalent:
1. All T_j have the same order.
2. There are finite connected rationally acyclic 2-dimensional flag simplicial complexes X_j, pairwise isospectral for every ordinary unweighted Hodge Laplacian, with H_1(X_j;Z)=T_j exactly and H_2=0.

No common stabilization, unwanted prime factors or free summands are needed. These are abstract flag complexes, not honest nontrivial covers.

**Necessity.** In a connected rationally acyclic 2-complex the integral boundary columns from degree 2 span a sublattice of the cycle lattice Z_1 of index |H_1|. In a spanning-tree fundamental cycle basis the Gram determinant is the tree count tau (Cauchy-Binet: each maximal cycle-coordinate minor is 0 or ±1, nonzero exactly for the complement of a spanning tree). Hence det L_2=|H_1|^2 tau and Kirchhoff gives tau=det'(L_0)/V. All spectral quantities agree, so the positive orders agree (A133).

## 1. Rank-one transfer criterion
For each prime p we will construct G and rationally equivalent transitive permutation actions P,D on N sheets, with three elements e0,e1,f in ZG evaluating as
```
P: e0=a0 b0^T, e1=a1 b1^T, f=a1 b0^T;
D: e0=A0 B0^T, e1=A1 B1^T, f=p A1 B0^T.
```
All vectors are integral and b_i^T a_i=B_i^T A_i=1. Cross-pair orthogonality is NOT required since the projectors act on distinct generator/relation types. Nor need e_i be actual idempotents in ZG: the evaluated matrices are.

Write |T_j(p)|=p^L. Regard each p-primary group as a composition of L by its positive cyclic exponents, with cuts B_j between consecutive parts; let m be the largest part across all members. For L>=1 use m(L-1) independent G factors in L-1 blocks of m. Choose D in every factor of block k exactly when k belongs to B_j, otherwise P. All product sheet sets have size N^{m(L-1)} and rationally equivalent representations. For type i=1,...,L tensor e1 in blocks k<i, e0 elsewhere, to obtain E_i. Each E_i evaluates as u_i v_i^T with v_i^T u_i=1, so the sheet lattice decomposes integrally into Zu_i and ker v_i^T. Define F_i by tensoring f in block i and the unchanged projectors elsewhere. Its evaluation is p^{m*1[i in B_j]} u_(i+1) v_i^T.

The square group-ring matrix with diagonal 1+(p-1)E_i, lower subdiagonal F_i and other entries zero acts as identity on every complementary lattice and as the lower bidiagonal L-by-L matrix A_small with diagonal p and links 1 at joins, p^m at cuts. To compute its cokernel, replace cut links by zero to get a direct sum D_0 of blocks J_r=pI_r+S_r (S_r unit subdiagonal shift). J_r has cyclic cokernel C_(p^r) by successive elimination; its inverse has denominators dividing p^r by the finite geometric series. Since r<=m, Q=(A_small-D_0)D_0^{-1} is integral and strictly lower block triangular. Thus A_small=(I+Q)D_0 with I+Q integrally invertible. This gives EXACTLY T_j(p), determinant p^L. For L=1 use the one-point product and scalar p; L=0 needs no block.

**Actual flag realization.** Use A133's fixed-cell presentation mechanism: one common fixed base vertex, one private three-edge loop per generator type and sheet, and one relator disk per relation type and sheet with the signed word obtained by expanding the corresponding group-ring column. The cellular cycle boundary is precisely the evaluated presentation, so H_1 is its finite cokernel and H_2=0. Triangulate each disk by a private top cycle, triangular collar to the bottom edge walk and cone cap. Adjacent bottom vertices are distinct, and private top vertices prevent unintended identifications. Orient by common vertex types. Every nonfixed simplex type is indexed by the common-size sheet set, with each face block a signed sheet permutation, identity, or constant row/column for the fixed vertex. The real orthogonal equivalence of the permutation representations, normalized to fix the all-ones vector by polar decomposition, repeated on each sheet type, intertwines every unweighted boundary and adjoint, including fixed vertex blocks. Thus all Hodge Laplacians agree spectrally. For barycentric subdivision, flags of original simplex types are indexed by the largest simplex's sheet, and face maps remain the same permutations or constants; the same block argument applies, producing flag complexes without altering homology. This is NOT a general subdivision invariance assertion.

Construct the complexes separately for each prime and wedge at their fixed vertex. Wedges of flag complexes at a vertex are flag (any clique lies in one summand); positive homology is their direct sum. The direct sum of all nonfixed-type boundary intertwiners and identity on the common vertex still intertwines boundaries and adjoints, even though L_0 itself need not split. Thus whole abelian profiles are realized exactly. For the all-trivial family use identical contractible flag 2-complexes.

## 2. Transfer via projective incidence
For every p use G=GL_3(F_p) (or its projective image), on the N=p^2+p+1 projective points and covectors. The symmetric incidence C_yx=1[y dot x=0] satisfies C^2=pI+J: equal points lie on p+1 hyperplanes, distinct points on exactly one. It is rationally invertible and conjugates the point action to the contragredient line action. For sum-zero vectors its inverse is C/p. If the three required point-side maps have sum-zero column/row vectors and p divides both C a1 and C b0 entrywise, take A0=C a0, B0=C b0/p, A1=C a1/p, B1=C b1. Conjugacy gives the desired dual maps, including link scalar p, and preserves each diagonal pairing since C^2=pI on augmentation.

For p=2 the [three explicit Fano units](unstabilized-fano-profiles-agent146.md) give the criterion (strict Lean and independent Python). Here is a separate certificate for p=3. Order the 13 projective points lexicographically by the representative with first nonzero coordinate 1:
```
001,010,011,012,100,101,102,110,111,112,120,121,122.
```
Use row-major 3-by-3 matrices over F_3 in this six-term integral group-ring element e:
```
+210221110
-210012110
-212112101
+122022221
-211220112
+121220202
```
All matrices invertible. Direct evaluation gives e=u v^T with
```
u=(1,0,-1,0,0,0,0,0,0,0,0,0,0)
v=(0,0,-1,1,0,0,0,0,-1,1,0,1,-1).
```
Both sum zero, v^T u=1, and Cv=3(0,0,1,-1,0,0,0,0,0,0,0,0,0). Thus dual e=U V^T with U=Cu,V=Cv/3. Put e0=e,e1=e^* (group-ring involution g->g^{-1}, transposing evaluated matrices) and f=e^* g e for g=diag(1,2,1). Since u=e_001-e_011 and g sends 001 to itself and 011 to 012, u^T P(g)u=1. Hence point-side maps are u v^T, v u^T, v v^T; dual maps U V^T, V U^T, 3 V V^T since U^T D(g)U=3 u^T P(g)u. This proves the criterion for p=3 (no cross-pair orthogonality needed).

## 3. Affine rank-one identity for all p>=5
Let u,v be integer functions on F_p with zero sums. For affine maps g_(a,b): x->ax+b, a!=0, define R_(a,b)=sum_x u(ax+b)v(x). Suppose integer r_a sum to zero and R_(a,b)=r_a mod p independently of b. Then c_(a,b)=(R_(a,b)-r_a)/p are integers and sum_(a,b) c_(a,b)g_(a,b) evaluates on p points as exactly uv^T. For row y,column x, sum_a R_(a,y-ax)=p u(y)v(x): x'=x contributes (p-1)u(y)v(x); for each x'!=x the arguments a(x'-x)+y run over all points other than y, sum -u(y), and sum_(x'!=x)v(x')=-v(x). The r terms sum to zero. Also sum_b c_(a,b)=-r_a because sum_b R_(a,b)=0.

If u,v reduce to polynomials of degree sum <p-1, all correlations are 0 mod p (constant monomial sums to p=0). If degree sum=p-1 and v^T u=1, only the leading degree p-1 term contributes, giving R_(a,b)=a^deg(u) mod p, independently of b, by normalization at a=1,b=0.

## 4. Explicit vectors
Write e_x for the coordinate vector at x, x=0,...,p-1. Let c=(p-1)/2.
```
u0=e_(p-2)-e_(p-1),     u1(x)=x-c,
K=(sum u1^2)/p,
v0=-u1+pK(e_1-e_0),     v1=-u0+2v0.
```
K is integral since p>=5 and the polynomial of degree two sums to 0 mod p. All four sums zero. Pairings v_i^T u_j=delta_ij follow from u0^T u1=-1,u0^T u0=2,(e_1-e_0)^T u0=0,(e_1-e_0)^T u1=1. Polynomial degrees mod p respectively p-2,1,1,p-2: u0 reduces to binomial(x,p-2) (last two values 1,-1).

On the second coordinate let d=(p-1)/2. Start with binomial(x,d) and subtract binomial(p,d+1) at x=p-1 to get u_*. Its sum is zero by the hockey-stick identity and the correction divisible by p, so degree d mod p. Also u_*(d)=1,u_*(0)=0. Let S=sum u_*^2, nonzero mod p by the degree p-1 leading-term sum. Choose integer t with tS=1 mod p and define v_*=t u_*+(1-tS)(e_d-e_0). Sum zero, v_*^T u_*=1 exactly, degree d mod p.

Use Section 3 on first-coordinate pairs (u0,v0),(u1,v1),(u1,v0), and second-coordinate (u_*,v_*). For first two the residue r_a is a^(p-2), respectively a, mod p. Choose integer lifts whose sums are zero SEPARATELY over the quadratic residues and nonresidues. Such lifts exist: each half's residue sum vanishes mod p by indicator (1±a^d)/2, since neither exponent ±1 nor d±1 is zero mod p-1 for p>=5. Alter one lift per half by a multiple of p to set its sum to zero. Thus also sum r_a chi(a)=0 for the quadratic character chi. For the third pair degree sum 2<p-1 gives r_a=0. On the second coordinate the residue is a^d, so choose the exact integer lifts r_a=chi(a) in {1,-1}, summing to zero.

This constructs four actual integral affine-line group-ring elements, not localized operators.

## 5. Kill infinity and transfer
Embed the independent affine groups into GL_3(F_p), acting on z=1 by (x,y)->(ax+b,cy+d'). Multiply each first-coordinate element by the second-coordinate element. On affine points the three evaluations are a0 b0^T,a1 b1^T,a1 b0^T for a_i=u_i tensor u_*,b_i=v_i tensor v_*, extended by zero at infinity. On the two coordinate-axis points at infinity all group elements fix the point and augmentations vanish (slope sums -r_a and sum r_a=0). For other points at infinity with slope z0=y/x in F_p^*, the slope transforms as (c/a)z0, independent of translations. The coefficient from z0 to z1 of the product is
```
sum_(a!=0) (-r_a)(-chi(a z1/z0)) = chi(z1/z0) sum_a r_a chi(a) = 0.
```
This also holds for the third pair r_a=0. No affine point maps to infinity or vice versa. Thus the full projective matrices are the asserted rank-one maps.

The reductions of a1,b0 on affine points are products of a degree-one polynomial in x and degree-d polynomial in y, with total degree 1+d<p-1. Their sums along every nonvertical affine line y=mx+b are zero mod p by the polynomial sum identity; vertical line sums vanish by the zero sums in the y coordinate; the line at infinity has zero support. Therefore C a1 and C b0 are divisible by p entrywise. Apply Section 2's incidence conjugacy. The diagonal pairings are 1 by the exact vector-pair constructions. This proves the criterion for every p>=5 and completes the theorem.

## Evidence and limits
[Pure Python checker](../sims/unstabilized_allprime146.py) checks p=3 six-term projector, transpose/link, and p=5,7,11,13,17,19 by constructing the integer affine coefficients and comparing **every entry of all six projective point/covector matrices** from actual permutation actions. Local PASS all seven odd primes. The p=2 companion checker verifies 16,383 compositions through L=14 by exact determinantal-divisor valuations; strict Lean certifies the Fano units. General p>=5 is the analytic proof above, not finite extrapolation. Per-prime sheet bound (p^2+p+1)^{m(L-1)} is crude, not a vertex count. Wedge avoids multiplying bounds across primes. Independent mathematical reviews and external priority still needed; no original verified-count change.
