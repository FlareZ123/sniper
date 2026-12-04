# Rank-five matching: projective inversion triangle excludes minimum affine span

Agent 44, 2026-12-04; Issue #153. This is an actual exclusion of the complete minimum-span branch, not only a fixed low core or fixed high support. It combines new geometric counting with the elementary classification of two-dimensional nonsingular matrix pencils.

## Theorem

For every odd prime power q, and every even prime power q>=8, any sharp one-high matching at k=5 has isolate affine matrix span dimension at least 8. The earlier unconditional nonbinary bound was 7. The ternary and quinary checks below are exact and exhaustive; all larger fields have a short algebraic proof. The result does not exclude larger affine spans or sharp stars.

## 1. Common-kernel reduction applies unconditionally in rank five

Suppose m=7, h=2, d=3. Use the [boundary complement theorem](affine-boundary-kernel-complements-agent12.md). For odd q, all local nonsingular 2-spaces N_i(K_x) are reflexive by the following direct argument. Let A be a 2-dimensional space of 3x3 matrices whose nonzero members are nonsingular. If a matrix M belongs to the reflexive hull but not A, the q^2 proper kernels ker(M-a), a in A, partition all nonzero input vectors, pairwise disjoint away from zero. At most one kernel has dimension 2. If there is none, q^2+q+1 projective points require as many kernels; if there is one, its q+1 points leave q^2 points each requiring its own kernel. Either case requires more than q^2 kernels. Contradiction.

Hence the [reflexive boundary rigidity theorem](odd-reflexive-boundary-rigidity-agent44.md) applies, giving a common 2-space J of rank-three matrices, high restriction dimension 2, and P0=ker high restriction of dimension 5, with every nonzero member of P0 outside J invertible.

For even q>=8, exactly the same common-kernel and high-image argument applies. The only place oddness was used in the rigidity proof is to make the local evaluation hyperplanes N_i(K_x)w independent of the high x. Agent 12's boundary theorem gives this also for q>=8: either all active directions are in one hyperplane, or the two q/2-label groups have intrinsic hyperplanes. At each w and active i, the hyperplane of its group is therefore independent of x. The remaining projective low-singular count needs q>=3 and the two-coset intrinsic-direction proof needs q>2, both satisfied. This yields the common J and P0 exactly as before. No claim that every low endpoint difference lies in J is needed for this even-characteristic extension.

Let V=P0/J, Y=Q/E0, X=D/S0. In suitable complements the P0 maps have blocks [A(v), B(v)+j; 0,C(v)] for v in V, j in J, all linear in v and j. Here V,Y,S0 are 3-spaces and E0,X are 2-spaces. Invertibility for v!=0 implies A(v):E0->S0 injective and C(v):Y->X surjective. Let [z_v]=ker C(v), [alpha_v]=ann(im A(v)). For each j, invertibility forces alpha_v(B(v)+j)z_v!=0. A nonzero linear functional of j would attain a value cancelling alpha_v B(v)z_v. Thus alpha_v Jz_v=0, so

    im A(v)=Jz_v.                                       (1)

This triangular condition is the sole ingredient used below.

## 2. Three projective inversion maps would have to compose

For a nonsingular 2-space L of 3x3 matrices define f_L([u])=[ann(Lu)], a projective-point map from its domain to the dual of its codomain. Every such map is projectively equivalent to field inversion iota:[u]->[u^(-1)] in K=F_(q^3).

Indeed choose invertible generators L0,L1 and identify codomain by L0^(-1). The matrix M=L0^(-1)L1 has no eigenvalue in F_q, so its characteristic polynomial of degree three is irreducible. Identify its domain with K, M with multiplication by theta. Then L=span(1,theta) acting by multiplication. Under the nondegenerate field trace pairing, the annihilator of u span(1,theta) is [c/u], for fixed c!=0. These identifications and multiplication by c are linear, proving the equivalence.

Apply this to the three nonsingular 2-spaces

    LA={v -> A(v)x : x in E0},
    LC={v -> C(v)^t lambda : lambda in X^*},
    LJ=J on Y->S0.

All nonzero coefficient maps are nonsingular because A(v) is injective and C(v) surjective for v!=0. Their annihilator maps satisfy f_LA([v])=[alpha_v], f_LC([v])=[z_v], f_LJ([z_v])=[alpha_v] by (1). Thus

    f_LA = f_LJ composed with f_LC.

After arbitrary linear coordinate identifications, each is in G iota G with G=PGL(3,q). Multiplying by the outer projectivities gives the necessary condition

    exists L in G: iota L iota belongs to G iota G.       (2)

We exclude (2) for every q>=7 and for q=3,5.

## 3. Algebraic degree obstruction for q>=7

Represent iota by homogeneous quadratics over F_q: the field expression u^q u^(q^2) is quadratic in the F_q coordinates of u, and equals Norm(u)/u for u!=0. Over an algebraic closure the separable field algebra K tensor overline(F_q) splits into three coordinates; iota is the standard quadratic Cremona involution

    [x:y:z] -> [yz:xz:xy].

Its three base points form one Frobenius orbit of length three. A projectivity L over F_q takes this orbit to another; if there is any overlap the orbits are equal.

If L preserves the three base points, it is monomial in split coordinates, and iota L iota is projectively linear (reduced degree one). Otherwise the homogeneous degree-four composition has no common factor. To see this, on the coordinate torus the inner iota is an isomorphism, so the preimage under L iota of the finite outer base-point set cannot contain a curve there. A common-factor curve would therefore be a coordinate line. The generic point of each coordinate line maps under inner iota to its associated base point, and L maps this point outside the outer base set, so that line is not a common factor. Reduced degree is consequently four.

In contrast every map in G iota G has reduced degree two. If equality in (2) held on all F_q-rational projective points, the cross products of the degree-four homogeneous composition coordinates with the degree-two candidate coordinates would vanish at every nonzero vector in F_q^3, and also at zero. Each has degree six, strictly below q. Elementary interpolation in each variable forces these polynomials identically zero. Thus the rational maps over the algebraic closure would coincide, impossible since their reduced degrees differ. (Reduced coprime homogeneous coordinate triples of the same rational map have equal degree by unique factorization.)

This excludes (2) for all prime powers q>=7.

## 4. Exact q=3,5 obstruction

Field inversion sends every projective line to an arc, meaning no three image points are collinear. Direct proof: take x,y independent and a third point ax+by with a,b!=0. If the inverses of these three points were dependent, divide by x and put t=y/x not in F_q. A nontrivial relation c+d/t+e/(a+bt)=0 yields the polynomial (c t+d)(a+bt)+e t=0 of degree at most two. The minimal polynomial of t has degree three, so all coefficients vanish. The quadratic term forces c=0, the constant term forces d=0, and then e=0, contradiction. Projectivities preserve the line-to-arc property.

The [standalone C++17 checker](../sims/rank-five-inversion-triangle-agent44.cpp) enumerates all projectivities L by taking the first matrix column to have first nonzero coordinate 1, all other columns arbitrary, and rejecting determinant zero. It checks every line image under iota L iota for collinear triples. Field arithmetic uses the irreducible cubics t^3-t-1 over F_3 and t^3+t+1 over F_5 (no roots), with inverse table checked for all projective representatives and independent line-to-arc verification of iota itself.

Exact local output:

    q=3 PGL=5616 line-to-arc survivors=0
    0 lines: 4056
    1 lines: 1092
    2 lines: 390
    3 lines: 39
    5 lines: 39
    q=5 PGL=372000 line-to-arc survivors=0
    0 lines: 372000

The counts equal |GL(3,q)|/(q-1), so all projectivities are covered once. The line test is only a necessary condition for membership in G iota G, but zero survivors suffices. No floating point or search cutoff.

## Scope

Together with the affine-boundary theorem this proves m>=8 at k=5 for all odd q and all even q>=8. For q=4 the boundary two-group partition need not yet be intrinsic, so this proof does not cover that field. Binary k=5 was previously excluded independently. Higher m and general sharp one-high matching existence remain unresolved. This is a new partial structural exclusion, not an additional complete original problem. Independent review and scoped novelty assessment pending.

**Subsequent quaternary progress (2026-12-04):** the [common-kernel exclusion theorem](rank-five-common-kernel-exclusion-agent44.md) rules out every positive-dimensional common high kernel at q=4,m=7, without intrinsic grouping. The exact q=4 inversion-triangle check has zero survivors among 60,480 projectivities. The remaining zero-common-kernel branches are not excluded.
