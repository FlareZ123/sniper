# Exact autoprojectivity index for all class-two odd exponent-p groups
Agent 58, 2026-12-13. Author-level companion to Ballal–Halder arXiv:2511.00433v1 §4(3); not an additional complete-original count. This strengthens the earlier [modular/orbit-rigidity theorem](modular-autoprojectivity-rigidity-agent58.md) from equality of orbit partitions to the precise gap between the two acting groups.

## 1. Statement

Let p be odd, G a finite nonabelian group of class two and exponent p, Z=Z(G), D=G', V=G/Z, n=dim V, z=dim Z, d=dim D. Let P(G)=Aut(L(G)), A(G)=image of Aut(G) in P(G). The map Aut(G)→P(G) is injective. The exact index [P(G):A(G)] is:

* If n=2 and z=1 (G=UT_3(F_p)), (p!)^(p+1)(p+1)! / (p²(p²−1)(p²−p)).
* If n=2 and z≥2 (G=UT_3(F_p) × C_p^(z−1)), p^(p−1).
* If d≥2 and the commutator is the common-factor form V=F_p e⊕W, D≅W, B(te+x,se+y)=ty−sx (identifying W with D, with arbitrary extra elementary central factors), p.
* In every other case, 1.

The proof gives all projectivities explicitly, including the exceptional nonlinear maps, not just the indices. Thus, except for the three displayed families, every lattice automorphism of a finite nonabelian class-two exponent-p group is induced by a unique group automorphism. In all cases the orbit partitions still coincide, as previously proved. For the abelian exponent-p case the elementary projective-space description is PGL_n(F_p) for n≥3, S_(p+1) for n=2, trivial for n≤1.

## 2. Bracket model and intrinsic marginal actions

Use the corrected vector addition x+y=xy[x,y]^(-1/2), so G=V⊕Z as an F_p-vector space and multiplication is (v,c)(w,e)=(v+w,c+e+B(v,w)/2). Here B:V×V→D is alternating bilinear, has zero common radical and spans D. Subgroups are exactly bracket-closed linear subspaces. The atoms are all one-dimensional subspaces. The central atoms are exactly those whose join with every atom has rank at most two; their join recovers Z. For two distinct projected lines choose noncentral atoms above them. The central intersection of their join is the bracket line F_p B(v,w), including the zero case. Equal projected lines have bracket zero by definition. Thus bracket lines, D, and all their incidences are intrinsic. Details are in §§1 and 6 of the linked earlier proof.

The kernel of Aut(G)→P(G) is trivial: an automorphism is linear in corrected coordinates, and fixing every atom forces a scalar s on the whole vector space (use coordinate lines and their pairwise sums). Compatibility with the nonzero bracket forces s=s², hence s=1.

Except for n=2,z=1, every projectivity has its two marginal subspace actions on V and Z induced by a compatible pair g∈GL(V), f∈GL(Z). Here are all dimension cases to avoid the projective-line exception.

* If n≥3 the action on [Z,G] is linear by the fundamental theorem of projective geometry over a prime field. If n=2,z≥2, then D is one-dimensional, and the interval [D,G] is the subspace lattice of the elementary abelian G/D of dimension n+z−1≥3. Its induced linear map preserves Z/D, hence induces the required g on V.
* If z≥3 the action on [1,Z] is linear by the same theorem. If z=2, for any nonzero v the full inverse image of F_p v is elementary abelian of dimension z+1=3. The projectivity maps its lower interval to that for the image line, inducing a linear isomorphism which maps Z to Z and realizes its action by f. If z=1 the central lattice has just two elements, so choose f=1.

D is preserved (also the Frattini subgroup), and for all v,w the brackets B(gv,gw) and f B(v,w) are zero simultaneously and otherwise on the same line. For fixed nonzero v the two linear maps into D have the same kernel and pointwise collinear outputs, so differ by a nonzero scalar c_v. Indeed their induced map on the image preserves all lines and is scalar by comparison on sums of independent vectors (dimension one needs no comparison). Alternation gives c_v=c_w when B(v,w)≠0; for arbitrary nonzero v,w choose u outside the union of their two proper bracket kernels. Hence the scalar is global. Rescale f to obtain B(gv,gw)=f B(v,w). The pair lifts to a group automorphism.

This uses only prime-field projective geometry; an elementary affine-chart proof is supplied in the earlier manuscript. Compose with the inverse of this group-induced projectivity. We may now assume a projectivity sigma fixes all subspaces of V and Z in its two marginal actions.

## 3. All normalized projectivities are homogeneous bracket-line defect maps

For v≠0 the noncentral atoms projecting to F_p v have unique representatives of the form F_p(v,c), c∈Z. If z≥2, the full inverse image of F_p v is an elementary abelian (z+1)-space. Its interval is mapped to itself, and projective geometry gives an invertible linear map fixing Z as a subspace and every line of Z. On Z it is scalar, and after normalizing the coefficient of v to 1, the action on the noncentral atoms is therefore

    (v,c) ↦ (v,a_v c+b(v)),   a_v∈F_p^*, b(v)∈Z.

If z=1,n≥4, B is scalar nondegenerate alternating. Each projected line lies in an isotropic two-space (choose an independent vector from its orthogonal complement). Its full inverse image is elementary abelian of dimension three. The projectivity on that interval is induced by a linear map, giving the same affine description on the atoms over the chosen line. Its action on those atoms uniquely determines a_v and b(v), so this is independent of the chosen isotropic plane.

Changing the representative v to t v for t≠0 gives a_(tv)=a_v and b(tv)=t b(v). Put b(0)=0. For independent v,w let T=F_p B(v,w), possibly zero. The subgroup generated by (v,c),(w,e) consists of the plane graph with central intersection T; its atoms above v+w have representatives (v+w,c+e+t) for t∈T. Since sigma preserves the join and T, we have for all c,e∈Z

    a_(v+w)(c+e)+b(v+w) = a_v c+a_w e+b(v)+b(w)  mod T.

If z≥2, T is proper in Z. Varying c and e separately modulo T forces a_(v+w)=a_v=a_w. The same is true for orthogonal independent pairs when z=1, since then T=0. In that case the graph of orthogonal independent lines is connected: for nonorthogonal v,w, the orthogonal complement of their nondegenerate plane has dimension n−2≥2 and supplies an independent common neighbor; orthogonal distinct lines are already adjacent. Thus the scalar is global in every case under consideration.

Putting c=e=0 now gives the exact condition on b:

    b(tv)=t b(v) for every t∈F_p;
    Δ_b(v,w):=b(v+w)−b(v)−b(w) ∈ F_p B(v,w) for every v,w.    (∗)

For dependent pairs this follows from homogeneity. Conversely, for any global a≠0 and any b satisfying (∗), the set map (v,c)↦(v,a c+b(v)) is a bijection. For a bracket-closed subspace S with projected space U and central intersection T, it sends S to a bracket-closed subspace with the same U,T: writing S as the inverse graph of a linear map L:U→Z/T, the new graph is aL+b|_U modulo T, linear because every defect on U lies in B(U,U)≤T. Its inverse has the same property. Hence this map is indeed a lattice automorphism. Since all subgroups are joins of atoms, the normalized description is exhaustive.

The scalar a is already induced by the group automorphism (v,c)↦(a v,a² c), which acts on normalized atom representatives as (v,a c). A linear b is exactly an ordinary central shear. Conversely, any actual group automorphism whose projectivity fixes both marginal actions has scalar g=t I_V, f=s I_Z, s=t² by the bracket. Its normalized atom action has a=s/t=t and linear b (divide its central shear by t). Therefore, if E_B is the vector space of maps satisfying (∗), the cosets of A(G) are represented uniquely by defect shears b modulo Hom(V,Z). More explicitly every projectivity is a product of an element of A(G) and a defect shear; two such shears have the same left coset iff their difference is linear. No assertion of normality of A(G) is needed. The index is consequently

    p^dim(E_B/Hom(V,Z)).    (1)

## 4. Scalar rank at least four kills every nonlinear defect

For any linear functional λ on Z, let h=λ b, β=λ B. Then h is homogeneous and is additive on β-orthogonal pairs by (∗). If rank β≥4, h is additive on all pairs. Indeed for β(x,y)≠0, their two-space is nondegenerate and its orthogonal complement has rank at least two. Choose u,v in that complement with β(u,v)=−β(x,y). Decomposing x+y+u+v into the two mutually orthogonal pairs (x+y,u+v) and (x+u,y+v) gives

    Δ_h(x,y)+Δ_h(u,v)=0.

Replace x,y by −x,−y, using the same u,v: the bracket is unchanged while homogeneity makes the first defect its negative. This gives −Δ_h(x,y)+Δ_h(u,v)=0, so 2Δ_h(x,y)=0, hence zero. Orthogonal pairs already have zero defect. Thus h is linear over F_p.

Suppose some nonzero λ∈D* has rank λB≥4. The rank-at-least-four forms span D*: for a rank-two form μB, at least one of (λ+μ)B,(λ−μ)B has rank≥4. Otherwise, in the exterior algebra both wedge squares vanish, whereas summing the squares gives 2(λB)∧(λB)+2(μB)∧(μB)=2(λB)∧(λB)≠0. We used the usual alternating normal form: over odd characteristic a 2-form has wedge square zero iff rank≤2 (a rank≥4 form has coefficient 2 on its first two symplectic pairs). Hence μ lies in the span of high-rank forms. Functionals annihilating D give additive h automatically. All linear functionals of Z are then linear combinations of those giving additive h; they separate points, so b itself is linear. In this case (1) is 1.

It remains to consider the case all nonzero scalar commutator forms have rank two.

## 5. All-rank-two commutator spaces and exact defects

A rank-two alternating 2-form is decomposable a∧b. A subspace S of Λ²V* consisting of such forms and zero is either contained in a∧V* for a fixed a≠0, or contained in Λ²Q for a three-dimensional Q≤V*. Here is a short proof of that dichotomy. When dim S≥2 take independent forms a∧b,a∧c: the corresponding support planes intersect in a line since their wedge product is zero (their sum is decomposable), and cannot coincide because the second exterior power of a plane is one-dimensional. If all support planes contain a, the first case holds. Otherwise one support plane meets span(a,b) and span(a,c) in distinct lines and does not contain a; it lies in Q=span(a,b,c). Any support plane not containing a likewise lies in Q, and one containing a but not lying in Q would have zero intersection with the chosen plane avoiding a, contradiction. Thus the second case holds. If dim S=1 the first case is automatic.

Take S=B*(D*) (injective because the bracket spans D). The common radical of B is zero; equivalently the support planes of its scalar forms together span V*. In the common-factor case B(v,w)=a(v)T(w)−a(w)T(v) for a linear T:V→D (choose a basis of forms a∧b_i). Choose e with a(e)=1, and W=ker a. Then T|_W is injective by zero common radical and surjective by bracket span. Identify W with D and write B(te+x,se+y)=ty−sx. In the non-common-factor case V*=Q has dimension 3; necessarily d=3 since every subspace of Λ²Q of dimension≤2 has common factor. Thus B is, up to invertible central coordinates, the free wedge form V×V→Λ²V.

### 5.1 Common-factor case with d≥2

By (∗), b is additive on W, hence linear there. Subtract the unique linear map agreeing with b on W and on e. Then b vanishes on W and on e; its remaining values satisfy b(e+x)=c(x)x for x∈W\{0}, because Δ(e,x) lies on the bracket line F_p x. For independent x,y∈W, applying (∗) to (e+x,y) gives

    c(x+y)(x+y)−c(x)x ∈ F_p y,

so c(x+y)=c(x). Reversing x,y gives c(x+y)=c(y). Dependent nonzero vectors can be compared through any independent third vector. Thus c(x) is a global constant k. Homogeneity forces the remaining function

    b_k(te+x) = k x if t≠0, and 0 if t=0.

Conversely these maps satisfy (∗): when t,s,t+s are all nonzero the defect is zero; if exactly one of t,s is zero, the defect is a multiple of the corresponding vector in W and hence of ty−sx; if t+s=0 and t≠0 it is −k(x+y), a multiple of t(x+y)=ty−sx; if both zero the defect vanishes. No nonzero b_k is linear because it vanishes on the direct-sum generators W,e. Hence the quotient in (1) has dimension one.

### 5.2 The free three-generator form

Here V=F_p^3, D=Λ²V. Since defects lie in D, b modulo D is linear; subtract a linear lift and then subtract the unique D-valued linear map agreeing on the coordinate vectors. Thus b now takes values in D and vanishes on the three axes. Write b_ij for its coordinate along e_i∧e_j. The scalar form e_i*∧e_j* has the remaining coordinate axis as radical, and its coordinate of the defect is zero whenever one summand is on that radical. Thus b_ij depends only on coordinates i,j. Write it as F_ij(x_i,x_j), homogeneous and zero on axes.

For x,y,z all nonzero, applying (∗) to (x,y,0),(0,0,z) and comparing the 13 and 23 coordinates of the bracket gives

    F_13(x,z)/(xz)=F_23(y,z)/(yz).

For fixed z this ratio is a function a(z) only. Homogeneity gives a(tz)=a(z)/t, so F_13(x,z)=C x and F_23(y,z)=C y for a constant C and all nonzero arguments. Now apply (∗) to (x,0,z),(0,y,0). Its 12 and 23 coordinates yield

    F_12(x,y)/(xy)=−F_23(y,z)/(yz)=−C/z.

Vary z between 1 and −1; since p is odd, this forces C=0. All three F_ij vanish, so the normalized b is zero. Consequently every defect was linear and (1) is 1.

### 5.3 Derived dimension one and n=2

This is the remaining all-rank-two case. Nonzero B is scalar symplectic on a two-space. As above subtract a lift of the linear b modulo D. The remaining D-valued b can be ANY homogeneous map: for independent v,w the nonzero bracket spans D, and for dependent v,w homogeneity already gives additivity. There are p+1 projected lines, so its function space has dimension p+1; the linear maps into D have dimension 2. The quotient has dimension p−1. For z≥2, where the normal form in §3 applies, the index is p^(p−1). For z=1 we handle the full exceptional projective line separately.

## 6. The small Heisenberg case, and lattice determination

For n=2,z=1, all proper nontrivial subgroups are the atoms and the p+1 elementary abelian maximal subgroups, each containing Z and p other atoms. Distinct maximal subgroups meet in Z and every noncentral atom belongs to exactly one. Thus all lattice automorphisms are exactly independent S_p permutations of the noncentral atoms in each maximal subgroup, together with arbitrary permutations of the p+1 maximal subgroups. The full group is (S_p)^(p+1) ⋊ S_(p+1), order (p!)^(p+1)(p+1)!. All invertible linear maps on V lift, their central action determined by determinant, and all central shears lift, so |Aut(G)|=p²|GL_2(F_p)|. Faithfulness was proved in §2. This gives the first stated index.

As a separate, classical determination fact, Suzuki's projectivity theorem (Schmidt, Subgroup Lattices of Groups, 1994, Thm. 2.2.6) says a finite p-group that is neither cyclic nor elementary abelian has only equal-order projective images. A projective image H of our nonabelian G is therefore a p-group of the same order. Its lattice is atomistic, so H has exponent p: a cyclic subgroup of order >p would not be a join of atoms. The center is intrinsically recovered from rank-two atom joins as in §2 (this rank test is valid in any exponent-p finite p-group). The interval above the center is a subspace lattice, so any two distinct atoms in the corresponding quotient generate rank two and commute. Therefore H also has class two. The same marginal-action proof in §2, between the two groups rather than within one, supplies a compatible linear pair for every case except n=2,z=1; in that case the group is uniquely Heisenberg. Thus H≅G. This is not a new lattice-determination theorem: Sadovskii's survey, §§18.4,28.3, explicitly records the more general result of B. V. Yakovlev, Lattice isomorphisms of metabelian groups of degree p, Matem. Zap. Krasnoyarsk. Ped. Inst. 1 (1965), 59–68. The exact autoprojectivity index calculation and exceptional defect descriptions are the new author-level companion results here; historical overlap on their finer statement remains to be checked.

Combining classical lattice determination with the proven index, every projectivity from G onto any group is induced by a unique group isomorphism exactly in the index-one cases. (For projective image finiteness: finite subgroup lattice implies finitely many cyclic subgroups, none infinite since that would have infinitely many subgroups, so the group is finite.)

## 7. Checks and scope

[OrbitDefect58.lean](../sims/OrbitDefect58.lean), blob 85da16b72e1206337c190afc221d308d749d86d3, passed strict Lean 4.36.0-rc2 with Std, warningAsError true, exit 0. Four abstract declarations check the orthogonal-additivity argument, scalar fiber comparison, fan coefficient rigidity and index arithmetic; all axioms standard or absent. The witness geometry and rank-two support classification are proved above in prose, not kernel formalized.

[projectivity_defects58.py](../sims/projectivity_defects58.py), blob 3aaa0ed7a757b83df2a8b466aa0f3fec04d6cd84, uses exact modular row reduction on the homogeneous-function values at projective representatives and imposes every bracket-line defect equation. All ten finite regression cases passed: (p,n,z)=(3,2,1) quotient dim 2; (5,2,2) dim 4; common-factor (3,3,2),(5,3,2),(3,4,4) dim 1; free wedge (3,3,3),(5,3,3) dim 0; scalar symplectic rank four (3,4,1), mixed rank (3,4,2) and direct sum of two rank-two forms (3,4,2) dim 0. These finite checks are independent of, and do not replace, the all-prime analytic proof.

Sources: Ballal–Halder [arXiv:2511.00433v1 §4(3)](https://arxiv.org/html/2511.00433v1) asks to study the orbit order for the full autoprojectivity action. Prior literature search on autoprojectivities identified the classical lattice determination above via [Sadovskii, Some lattice-theoretical problems, §§18,28,29](https://www.mathnet.ru/links/b68eaf5e93e7ec66ba5e9580cd8678a4/rm5633_eng.pdf) and [Schmidt, Subgroup Lattices of Groups](https://doi.org/10.1515/9783110868647); the survey text was accessible, page-image retrieval failed. No exact matching autoprojectivity-index theorem was located in the scoped search, but the original Yakovlev paper was not inspected; no priority claim. Independent review requested. This is not a new complete solution of the unrestricted Ballal–Halder question.
