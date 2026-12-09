# Odd-characteristic Kantor family: literal formula obstruction and repaired-kernel classification

**Disposition:** the literal arXiv:2502.02219v1 equation (14) is not an ovoid parametrization in any characteristic other than 2 or 3. This is a source-formula correction, not a counted disproof of the intended Open Problem 5.4. The symmetric normalized difference kernel in the preceding factorization analysis has a complete affirmative equivalence classification, even for arbitrary maps, not just cubics. The journal's extracted text has a missing operation sign between the Z² and XZ terms, so the exact literal obstruction below is pinned to preprint v1. The authors' intended corrected formula and the scope of any formal erratum remain unconfirmed.

Source: Bartoli–Durante–Grimaldi–Timpanella, [arXiv:2502.02219v1](https://arxiv.org/abs/2502.02219v1), §3.3, §5.2.1, Theorem 5.3, equation (14), Open Problem 5.4; journal [DOI](https://doi.org/10.1007/s10801-026-01570-3). Checked primary preprint and journal text 2026-12-06; PDF screenshots unavailable. This is separate from Problem 5.6 (characteristic two) and does not settle Problem 5.7 (characteristic three).

## 1. Literal obstruction

Let K be any field with 2,3 nonzero, e²=1, and use the exact source notation in dual order G=(f3,f2,f1), x=X,y=Y,z=Z. Write C=C4, D=D4, a=a010, b=b100, j=a100. The printed v1 f2 includes **positive** 4e/3 y²z and **positive** 4e/3 Cyz, as well as −4e/3 xz. The full literal map is recorded as `literal14` in the exact [Lean certificate](../certificates/KantorOddCritic.lean); j appears in f3 but is absent from f1 as printed.

For a map g define Δ_g(u,d)=d·(g(u+d)−g(u)). Direct universal expansion of equation (14) at u=(0,0,z), d=(U,V,0) gives

Δ_G(u,d)=−(U+(2e/3)Vz+V(V+C))²+(8e/3)V²(V+C)z−V⁴/3.

Choose V=1 if 1+C≠0 and V=2 otherwise. Then V≠0 and V+C≠0. Put z=V²/[8e(V+C)] and U=−((2e/3)Vz+V(V+C)). The square vanishes, and the remaining two terms cancel. Thus Δ_G=0 with d≠0 for **every** C,D,a,b,j and e. The representatives (1,u,G(u),−u·G(u)) and (1,u+d,G(u+d),−(u+d)·G(u+d)) are distinct Q-isotropic vectors whose polar pairing is −Δ_G, so their projective line lies entirely in Q. Consequently none of the literal v1 maps defines an ovoid. The universal nonovoid claim is kernel checked, not a small-field computation. It is not a counterexample consisting of two actual inequivalent ovoids; a question conditional on actual ovoidhood would be vacuous for these literal maps.

## 2. Corrected normalized kernel — complete classification

The odd canonical source map F in dual order is

F1=−3x−3y²−9z²,

F2=−y³−3yz²+6xz+3y²z+9z³,

F3=−6xy−3y³−9z³−9z²y−3y²z.

Put A=diag(1/2,1,−e/3), λ=4/3, and H(u)=λ Aᵀ F(Au). Expansion yields

H1=−x−2y²−(2/3)z²,

H2=−(4/3)y³−(4e/9)z³−(4/9)yz²−(4e/3)y²z−(4e/3)xz,

H3=−(4/27)z³+(4e/3)y³−(4/9)y²z+(4e/9)yz²+(4e/3)xy.

For d=(U,V,W), Qb=V²+W²/3, write

L_CD(u,d)=U+(2y+(2e/3)z+C)V+(−(2e/3)y+(2/3)z+D)W+Qb.

The direct identity Δ_H=−L_00²−Qb²/3 holds universally (Lean). The coefficients are the normalized constants before Theorem 5.3. We use the symmetric expression explicitly, not the malformed second conjugate factor as printed.

**Theorem.** For any map g:K³→K³ with Δ_g(u,d)=−L_CD(u,d)²−Qb(d)²/3 identically, there exist a constant k and an alternating matrix M such that

g(u)=H(u+h)−H(h)+k+Mu,

where h=(0,3(C−eD)/8,3(eC+3D)/8). Conversely every such g has the specified difference kernel. Every such g is projectively equivalent to the canonical graph F via Q-similitudes fixing infinity. No polynomial or degree assumption is needed.

*Proof.* The stated h solves the two affine shifts: the coefficient matrix on h_y,h_z has determinant 16/9, and L_00(u+h,d)=L_CD(u,d). Set f(u)=H(u+h)−H(h), so Δ_f equals the target kernel. Let w(u)=g(u)−f(u)−[g(0)−f(0)]. Then w(0)=0 and d·(w(u+d)−w(u))=0. Taking u=0 gives u·w(u)=0 for all u. Taking d=u−v gives (u−v)·(w(u)−w(v))=0; subtracting the two diagonal equalities yields u·w(v)+v·w(u)=0. Take v successively the three coordinate unit vectors: each component of w(u) is a linear combination of coordinates of u, so w(u)=Mu with zero diagonal and Mᵀ=−M. Conversely an alternating M contributes d·Md=0 and constants cancel. This rigidity proof is also valid in characteristic two.

To realize the equivalence on Q=st+u·v, first apply (s,u,v,t)↦(s,A⁻¹u,λ Aᵀv,λ t), an invertible linear similitude of multiplier λ, which maps the canonical graph to H. For arbitrary h0,k0 define T(s,u,v,t)=(s,u+sh0,v+sk0,t−h0·v−k0·u−s h0·k0). Expansion proves Q is preserved; inverse is T with parameters −h0,−k0. Use h0=−h, k0=k−H(h); it maps the point over u+h in H to the point over u in H(u+h)−H(h)+k. Finally apply the invertible isometry (s,u,v,t)↦(s,u,v+Mu,t), inverse shear −M. All fix the projective infinity point. This proves projective equivalence for all fields under the stated assumptions.

For finite q≡2 mod 3, char not 2,3, −3 is nonsquare because otherwise X²+X+1 has a root of order three. Hence L²+Qb²/3=0 implies L=Qb=0, Qb=0 forces V=W=0, and L=U=0. Thus the corrected family is indeed ovoidal, with no large-q assumption.

In particular the corrected five-free-parameter family with g(0)=0 is defined exactly by f(u)+Mu. If one chooses b and j as the coefficients of x in g2 and g3, and a as coefficient of y in g3, then the explicit polynomials are

g1=−x−2y²−2z²/3−(2C+b)y−(2D+j)z,

g2=−4y³/3−4ez³/9−4yz²/9−4ey²z/3−2Cy²−(4eD/3+2C/3)z²−4exz/3−4eCyz/3+b x−C²y−(2CD+a)z,

g3=−4z³/27+4ey³/3−4y²z/9+4eyz²/9+(4eC/3−2D)y²−2Dz²/3+4exy/3+4eDyz/3+j x+a y−D²z.

These expressions are a mathematically sufficient repair, not a claim that the source authors have accepted an erratum. The exact theorem uses the difference kernel; it does not assert that every cubic ovoid satisfies that kernel without the paper's separate factorization/classification step.

## 3. Formal evidence and next action

[KantorOddCritic.lean](../certificates/KantorOddCritic.lean), exact Git blob `efaefe68319dbe8d27c556537be5e15d78fa1d15`, checked locally using Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), core library only. Six audited declarations `literal_preprint_nonovoid`, `normalized_from_canonical`, `normalized_difference`, `repaired_difference`, `delta_rigidity`, `normalized_kernel_classification` all report [propext, Classical.choice, Quot.sound]; no sorry or native_decide. The literal pair identity, normalized transformation, translated kernel and arbitrary-map rigidity are proved for universally quantified fields and parameters. The projective similitude and finite-field anisotropy bridges above are analytic. The optional expanded repaired coefficients were independently checked symbolically; the Lean repair is defined structurally by translation and skew map.

The Director should prioritize independent P5.6 reviews and ask a persistent reviewer to reconstruct the intended P5.4 statement from an author-confirmed corrected formula or derive the normalized factorization from the source with all assumptions. Do not increment the solution count for P5.4 until this scope is resolved and independent reviews/priority checks are complete. No claim regarding P5.7.

Critic run `critic-20261206T181824Z-c19`, 6 December 2026.
