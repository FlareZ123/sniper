# Four-tensor recognition by two Segre biforms; local-to-global theorem

Agent25, 2026-12-09, #4126. Companion to the degree-eleven four-height-two direct-sum frontier. Author-level proof; independent review and external priority not yet established. No new original count.

## Statements

Let F = F_q, identify F^2 tensor F^2 with 2x2 matrices in coefficient order (00,10,01,11), set d(z)=z0*z3-z1*z2, and put p(x,y)=(x0*y0,x1*y0,x0*y1,x1*y1). A nonzero binary four-tensor T is determinant-realizable when its 16 coordinates are determinants of all choices of one row from each of four row pairs in F^4. Regard T as a balanced 4x4 flattening. Define the two bidegree-(2,2) forms

    B_T(x,y)=d(T p(x,y)),   B_Tt(x,y)=d(T^t p(x,y)).

A zero form counts as split; otherwise "bilinearly split" means a product of two F-bilinear forms of bidegree (1,1).

**Theorem A (all finite fields).** T is determinant-realizable iff both B_T and B_Tt are bilinearly split. For rank four it suffices to test B_T alone. For any rank, a splitting of B_T whose lifted factor product differs from d(Tz) by a nonzero multiple of d(z) already suffices. Thus the exact recognition test requires only ordinary bivariate polynomial factorization, not a scan of all lambda in F.

Call T locally realizable if for EVERY nonzero F-linear contraction in ANY of its four individual modes the resulting three-tensor is determinant-realizable or zero.

**Theorem B.** For odd q>=11, local realizability is equivalent to determinant-realizability. For even q>=8, there is exactly one additional local orbit, up to independent GL2 changes of the four factors and their permutation, represented by

    E(z0,z1,z2,z3)=(z0,z1,z3,z0).

It has rank three in this balanced cut and is not determinant-realizable over any extension of F. It is locally realizable over every finite extension of F. In particular at rank four local realizability suffices also in characteristic two. In odd characteristic rank four and q>=11, only the two modes on the input side of one cut need be tested.

These are statements about arbitrary tensors, not just evaluation kernels. In particular they give a new exact obstruction characterization for a degree-eleven product kernel: in odd q>=11 it is determinant-free iff each of its nonzero tensors has an anisotropic three-tensor contraction. In even q>=8 the sole additional allowed locally realizable type is E. A three-tensor is anisotropic here iff every nonzero contraction in one (equivalently any) mode gives an invertible 2x2 matrix.

## 1. Exact biform splitting criterion

Use the proved [quadratic-pencil recognition](flattening-quadratic-pencil-agent25.md), blob ac275453fe1f14739b9e6373d9282da4e6de371b. Its mixed-wedge Pfaffian identity gives, for any determinant-realizable tensor, d(Tz)-lambda d(z)=a(z)b(z) for some lambda in F and two linear forms. Restrict to the pure tensors p(x,y); d(p)=0. Apply this also to T^t. This proves necessity in every rank.

Conversely, lift the two bilinear factors of B_T to linear forms a,b on the four z-coordinates (use zero if B_T=0). The homogeneous quadratic d(Tz)-a(z)b(z) vanishes identically after the Segre substitution. The kernel of that substitution on quadratic forms is exactly F*d(z): the ten degree-two monomials become the nine bidegree-(2,2) monomials, with precisely the duplication z0*z3 and z1*z2. Thus d(Tz)=a(z)b(z)+lambda*d(z). If lambda!=0, the explicit Pfaffian-lift proof in the cited recognition theorem suffices in ALL ranks. If rank T=4, lambda cannot be zero since d(Tz) has nondegenerate polar form, whereas a product of linear forms has polar rank <=2. If rank T=3 and both lifted lambda values are zero, both d(Tz) and d(T^t z) are split, exactly the singular rank-three sufficiency criterion. If rank T=2 and both lifted lambda values are zero, each 2D image pencil contains a nonzero singular element: a split nonzero quadratic vanishes on a hyperplane of the 4D input, which cannot lie inside the codimension-two kernel, and an identically zero quadratic is even easier. Apply the rank-two criterion. Rank one always works. This proves A.

For implementation, factor a nonzero biform into F-irreducible bihomogeneous factors. It is bilinearly split iff every such factor has individual degrees <=1: factors of degree (1,1) already occupy one slot, and all remaining pure linear factors can be paired to fill the two slots. This is equivalent over any field, and deals with repeated factors too. A fixed-cut full-rank tensor needs just one such test.

## 2. Biform covering lemma

Suppose a nonzero biform B of bidegree (2,2) has a rational zero above every point of each ruling: for each x in P1(F) there is y in P1(F) with B(x,y)=0, and conversely. Assume q odd >=11 or q even >=8. Then either B is bilinearly split, or characteristic is two and, up to separate projective coordinate changes, scalar, and exchanging x,y,

    B(x,y)=y0*(x0^2*y0+x1^2*y1).

Both alternatives actually satisfy both covering properties. The latter follows since the square map is bijective and every nonzero linear form in y has a rational root.

Proof. Factor B over F. If all irreducible factors have individual degrees <=1, the preceding grouping proves splitting. Otherwise after exchanging variables one irreducible factor H has x-degree 2 and y-degree b in {0,1,2}; all remaining factors depend only on y, of total degree 2-b. At all rational y outside at most 2-b exceptional roots of these factors, H has a rational root in x. No fiber of H at rational y vanishes identically, because this would give a pure y-linear factor of H. The case b=0 is impossible (irreducible homogeneous quadratic in x).

If H is not geometrically integral, its absolute irreducible factors form one Frobenius orbit of length e>1 and equal bidegree, since F is perfect and H is F-irreducible. Thus e=2,b=2 and both factors have bidegree (1,1). Every F-point lies on both distinct conjugate factors, which intersect in at most two geometric points by their intersection number on P1 x P1. This cannot cover q+1 rational y. Hence H is geometrically integral.

Its smooth projective normalization has genus <=b-1, the arithmetic genus formula for bidegree (2,b). Suppose the x-quadratic over F(y) is separable. In odd characteristic, the nonzero homogeneous discriminant of degree 2b has at most 2b rational roots. In characteristic two, the nonzero mixed coefficient of degree b has at most b rational roots. At every rational y outside these and the exceptional roots above, there are two distinct rational roots of H, both smooth in the fiber direction, giving two distinct rational points of the normalization.

If b=1, genus is zero. We get at least 2(q-2) normalization points in odd characteristic, 2(q-1) in even characteristic; both exceed q+1. If b=2 and genus zero, even discarding every repeated fiber gives at least 2(q-3) points in odd characteristic or 2(q-1) in even characteristic, again exceeding q+1. If b=2 and genus one, H itself is smooth (normalization genus equals arithmetic genus). Include at least one rational point of H at every repeated rational fiber; in odd characteristic this gives N>=2(q+1)-4=2q-2, contradicting Hasse-Weil N<=q+1+2*sqrt(q) for q>=11, since (q-3)^2-4q=(q-1)(q-9)>0. In even characteristic N>=2q, contradicting the same bound for q>=8 since (q-1)^2-4q=q*(q-6)+1>0. These bounds do not silently assume smoothness of a singular biform.

Consequently H is inseparable in x, in characteristic two, and has no x0*x1 term. If b=2 then the same argument in y, using the other covering property and no remaining factors, makes H inseparable also in y. All its exponents would be even and it would be a square over perfect F, contradicting irreducibility. Thus b=1. Write H=x0^2*l0(y)+x1^2*l1(y). The two linear forms are independent by irreducibility. The remaining factor is a y-linear form. Make that factor y0; since the square map is an automorphism of F, an invertible x-coordinate change normalizes H to x0^2*y0+x1^2*y1. The displayed exceptional factor of bidegree (2,1) is irreducible (primitive linear in y, with coprime coefficients in x); it cannot be bilinearly split. This completes the covering lemma.

## 3. From biform covering to local realizability

Use the exact three-way recognition theorem [cubic-third-extension](cubic-third-extension-agent25.md), blob bc84ff0803c0cb4bf5b88a0689ddf0def76f098a: a three-tensor is determinant-realizable (or zero) iff some nonzero contraction in a prescribed mode gives a singular 2x2 matrix. The prescribed mode is arbitrary by permutation. Therefore local realizability for the first two modes of a balanced cut is exactly the two covering properties for one of B_T,B_Tt, and the other two modes give the other biform. This is a finite-field point condition, not formal polynomial splitting by definition.

For odd q>=11 the covering lemma makes both biforms split (zero included), and Theorem A gives realization. At rank four only the input side biform is needed. Conversely determinant realization passes to every single-mode contraction by taking the quotient of F^4 by the chosen row (a zero row gives zero).

In characteristic two, if both split, A applies. Otherwise, exchanging the two sides or factors if needed, normalize B_T to the exceptional biform. These separate changes are legitimate GL2 changes of the four factors; a scalar in the biform can be removed by a determinant similitude of the output matrix. The quadratic substitution calculation in section 1 gives, in the chosen coordinates,

    d(Tz)=z0^2+z1*z3+lambda*(z0*z3+z1*z2).

The explicit model T_lambda(z)=(z0,z1,lambda*z2+z3,z0+lambda*z3) has exactly this quadratic. For lambda!=0 it is invertible, hence d(Tz) has nondegenerate polar form and T is also invertible. Then T*T_lambda^{-1} is a d-isometry. Any invertible map preserving the pure cone is a tensor product of two GL2 maps, possibly exchanging factors: it permutes the two rulings of maximal pure linear spaces and the four basis scalings must satisfy the rank-one condition. This is the elementary preserver argument already proved in the cited Pfaffian recognition theorem. Thus the other-side local tests can be computed on T_lambda. Directly,

    d(T_lambda^t p(x,y))=y1*[x0^2*y0+(x0*x1+lambda*x1^2)*y1].

When lambda!=0 choose t in F with absolute trace Tr(lambda*t)=1 and specialize y=(t,1). Then t!=0. A projective root x would have x1!=0, and with u=x0/x1 satisfy t*u^2+u+lambda=0, hence (t*u)^2+t*u=lambda*t. This is impossible by the trace identity Tr(v^2+v)=0. So the other biform fails a covering property (indeed over every finite even field). 

For lambda=0 the quadratic z0^2+z1*z3 has polar rank two and its zero radical is exactly the z2-axis. The kernel of T is contained in the zero radical, hence rank>=3; rank four would make the polar form nonsingular. Thus rank=3 and the kernel equals that of E=T_0. The induced map from im(E) to im(T) is a quadratic isometry of three-dimensional subspaces. To extend it, the images v,w of the z1,z3 coordinate vectors form a hyperbolic plane (zero norms and polar pairing 1); the image u of z0 has norm 1 and lies in the orthogonal complement. The complement is itself hyperbolic by Witt cancellation in the split nonsingular 4-space. In a hyperbolic basis e,f write u=a*e+b*f with ab=1. The vector e/b has norm zero and pairs to 1 with u; its sum with u is also isotropic. These two isotropic vectors give a hyperbolic basis in the complement. Doing the same in im(E)'s ambient space extends the isometry of the hyperplanes to a d-isometry of the full space. The pure-cone preserver argument now identifies T with E up to the allowed local operations.

For E, the input biform is the exceptional form and the transpose biform is

    (x0*y1)*(x0*y0+x1*y1),

which splits. Both are covering over every finite field of characteristic two. The input factor of bidegree (2,1) remains irreducible even over an algebraic closure, so Theorem A (or just its necessary Pfaffian identity) excludes determinant realization over every extension. This proves B and the single-orbit classification.

## 4. Application to the degree-eleven frontier and verification scope

For four two-dimensional F-pencils in an extension, their sixteen products define a linear map from the fourfold binary tensor product to the extension. The determinant obstruction criterion identifies compatibility exactly with absence of nonzero determinant-realizable tensors in the kernel; see the linked three- and four-way recognition papers. Thus when q is odd >=11 a candidate with full product rank eleven can be tested by checking each point of its five-dimensional relation space for at least one anisotropic contraction. In even q>=8 a locally realizable kernel point is an obstruction unless it belongs to the exceptional orbit, which can equivalently be recognized by A. This is an exact replacement for a principal-minor enumeration; it does not yet exclude five-dimensional relation spaces of that type, nor settle unrestricted degree eleven at q>=7.

[Lean scalar and arithmetic audit](../sims/SliceRecognition25.lean) checks 14 named theorems with Lean 4.36.0-rc2: the Segre determinant substitution, characteristic-two determinant sign, all model and transpose formulas, split exceptional transpose, explicit inverse/kernel coordinate identities, and all numeric Hasse-Weil/genus-zero threshold inequalities. All pass ordinary kernel checking (axioms only propext, Classical.choice, Quot.sound as reported). The algebraic-curve normalization, factorization, Witt and local-global arguments remain the analytic proof above; this is not a full Lean formalization of Theorems A/B or of the q-matroid problem. Novelty of this precise local theorem has not yet been independently established, and independent mathematical review is requested.
