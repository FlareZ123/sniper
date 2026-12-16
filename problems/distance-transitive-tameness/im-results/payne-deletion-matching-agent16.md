# Point-perp deletion of the Payne-derived symplectic quadrangles

Agent 16, 2026-12-08, issue #4266. Author-level new family theorem and general detour-Hall method. The signed-function obstruction is kernel checked; the incidence/field reduction and Hall lifting are analytic. Independent review and scoped novelty assessment pending. Not a solution of universal Q9.2.

## Theorem

Let F be any finite field of order q>=3, and let Q=P(W(3,q),P0) be the Payne-derived symplectic generalized quadrangle of order (q-1,q+1). For every point P, the graph H induced on the points noncollinear with P is connected, diameter two, regular of degree k=q^2-4, and has a perfect adjacency matching between the exclusive neighbor sets of every pair of distinct vertices. Hence it is strongly tame (also at the non-distance-regular parameters q>3, in the pairwise witness sense).

With epsilon=(1-rho)/k, its exact W1 at adjacent pairs is |rho-epsilon|+(k-q+2)epsilon; at distance-two pairs it is 2-(k+R)epsilon where R is the surviving common-neighbor count. This follows by cancellation and the distance-difference potential as in the earlier [general deletion theorem](perp-deletion-agent16.md). In particular all genuinely unicentric cases of this nonclassical family have full middle witnesses and no plus layer.

The new difficult case is a unicentric triad. The proof uses all paired occupied-line detours, rather than requiring two individual detours to have separated omission cycles.

## 1. Exact geometry and reduction

Write a point as (u,z) in F^2 x F, and B(u,v)=u_1 v_2-u_2 v_1. Distinct points are adjacent in the ambient point graph if either u=v or w-z=B(u,v). Lines are vertical (u,z+t) and nonvertical (u+t a,z+t B(u,a)) for a nonzero direction a. This is precisely the Payne construction: in the four-dimensional symplectic form
    h((a,u,z),(a',v,w))=a w-z a'-B(u,v),
take P0=(0,0,1), and normalize points not in its perp to a=1. The old isotropic lines restrict to the displayed nonvertical lines; the hyperbolic double-perps of P0 and a noncollinear point restrict to the vertical lines. For the standard construction and its parameters see *Generalized Quadrangles from a Local Point of View*, Theorem 7.1, https://backoffice.biblio.ugent.be/download/7183339/7257385 (search-indexed section inspected on 2026-12-08). The coordinate derivation above avoids reliance on a particular representation.

For completeness the GQ projection axiom is literal: for an external (v,w) and a nonvertical line, if v lies on its affine base line then the unique point with that base is vertically adjacent, and the nonvertical collinearity equation has no solution; otherwise its coefficient B(u-v,a) is nonzero and the linear equation has a unique solution. For an external point of a vertical line, the base differs and there is exactly one height satisfying nonvertical collinearity. The incidence has q points on each line and q+2 lines through every point; any two distinct collinear points determine their line uniquely.

The transformations (u,z) -> (u+a,z+b+B(a,u)) preserve adjacency and are transitive. Thus take P=(0,0). Its surviving points have u!=0 and z!=0. A nonadjacent surviving pair x=(u,z), y=(v,w) necessarily has u!=v and w-z!=B(u,v). There are two vertical common neighbors, at bases u,v with respective heights w-B(u,v), z+B(u,v), and q further common neighbors (r,z+B(u,r)) with B(u-v,r)=w-z.

If v=a u for a!=0,1, then w!=z; both vertical neighbors survive, every nonvertical base r is nonzero, and all their heights equal (w-a z)/(1-a). Thus the number f of deleted common neighbors is 0 or q. If u,v are independent, a linear base transformation and simultaneous height scaling by its determinant preserve adjacency and allow u=(1,0), v=(0,1). Now the nonvertical common-neighbor bases satisfy r_1+r_2=w-z. Exactly one has height zero, at c=((w,-z),0); another is deleted for base zero iff w=z. The vertical common neighbors are deleted iff w=1 or z=-1. These deletions are distinct. Hence f=1 exactly when
    z,w != 0, z != -1, w != 1, w != z, w-z != 1.                 (1)
Also f <= 4 in this independent case, so f<q+2 in all cases. Nonadjacent survivors therefore have distance two. The earlier theorem already gives perfect exclusive adjacency matchings at edges and all pairs with f!=1. It remains to handle (1).

## 2. A general free-detour Hall reduction

Use the block notation of the earlier [deletion theorem](perp-deletion-agent16.md): the sole deleted common center c gives free blocks X_h,Y_h; the other lines through x and y are paired by their unique deleted points lying on the same line through P. Each occupied pair has its surviving adjacency matching, and the two free blocks have equal size n=q-2 in this family.

For each occupied pair i, the literal ambient projection detour X_h -> Y_j -> X_i -> Y_h is a bijection F_i of free blocks, with exactly one omitted input H_i: its two intermediate points are precisely the two deleted points. Let the omitted output be C_i=F_i(H_i). Build a bipartite graph on the free blocks with edges r -> F_i(r) for r!=H_i. If this graph has a perfect matching, route each matched free pair through one witnessing occupied pair. Detours assigned to the same pair use distinct intermediate vertices (both projections are bijections); detours assigned to different occupied pairs are disjoint. Replace the occupied matching edges traversed backwards by the two outer detour edges and retain every unused occupied matching edge. This is a perfect matching of the full exclusive neighbor sets.

Suppose the free graph violates Hall. Choose a nonempty A in the free left block with target neighbor set C of size at most |A|-1. Every F_i restricted to A has at least |A|-1 surviving distinct outputs. Consequently, simultaneously for every i,
    H_i in A,    F_i(A minus {H_i}) = C,    |C|=|A|-1.           (2)
In particular no omitted output C_i lies in C. The rest of the proof excludes (2).

## 3. Projective detour coordinates and all patches

Put D=w-z, E=D-1, K=zw, p=-1. Both free blocks have an affine parameter t on the line from x or y to c, excluding t=0,1. Use r=t/(1-t), so the free parameter set is S=F^* minus {p}. The full affine line corresponds to P^1(F) minus {p} in these ratio coordinates; its distinguished points have ratios 0 and infinity. We work first with nonsingular projective rational maps, then correct the missing projective points.

**Patch rule.** For two disjoint affine lines, suppose the nonvertical collinearity equation gives a nonsingular projective map m, with forbidden source coordinate u and forbidden target coordinate v. On the allowed points the projection equals m except at m^(-1)(v), where it takes m(u), if this input is allowed. Indeed every allowed input whose algebraic output is allowed is genuinely adjacent (if the bases coincided, the equation would force the same point on two disjoint lines); uniqueness of GQ projection and bijectivity then force the sole patched value. In formulas the extension mapping forbidden u to forbidden v is m composed with the transposition (u,m^(-1)(v)). When u=m^(-1)(v) this transposition is the identity.

### Generic occupied pairs

The nonvertical P-lines of base direction neither e_1 nor e_2 have paired deleted points
    e=(a,-z,0),    d_a=(w,-w z/a,0),    a in F^*.
The value a=w is the free pair; all a!=w are occupied. Their x-line and y-line affine coordinates are taken from x to e and y to d_a. Write r,v for x-ratios and u,s for y-ratios. Expanding the single equation height difference = determinant gives the following projective maps for the detour:
    m1(r)=-a E/[z(w-a)(1+w r)],
    m2(u)=-(z/a)u-E/(w-a),
    m3(v)=(1+E/[(w-a)v])/z.
For example the equation for the middle projection, with ratios v,u, is E+(w-a)(v+(z/a)u)=0; the outer projections have equations E+z(w-a)u(1+w r)/a=0 and E+(w-a)v(1-z s)=0. All maps are nonsingular by (1). Their composition is
    G(r)=-1/(K r).
The three preimages of forbidden p under the successive partial compositions are
    theta=(a E/[z(w-a)]-1)/w,    J(theta)=1/(K theta-1),    b=1/K.
Poles are interpreted in P^1(F). The patch rule, applied three times and conjugating transpositions back to input coordinates, shows that the extended literal detour is exactly
    F_theta = G (J(theta),b) (theta,J(theta)) (p,theta),       (3)
where compositions are right to left. This expression is valid also when marked points coincide. As a ranges over F^* minus {w}, theta ranges over F minus {h,d}, where
    h=-1/w,    d=(1-w)/K.
Indeed a -> theta is projectively bijective with a=0, infinity,w mapping to h,d,infinity, respectively. All generic detours have the same hole h and output c0=1/z: the algebraic first projection sends h to infinity, the deleted point, the middle sends infinity to infinity, and the last sends infinity to c0. These are allowed projective points, so the patches do not change them.

In particular theta=0 is realized. Since J(0)=p, (3) gives the baseline detour
    G0 = G (p,b).
On S this is an involution, agreeing with G except for the patched fixed point b (if b=p there is no patch). Its hole is h and output c0.

### Three exceptional occupied pairs

The P-line direction e_1 pairs the vertical x-line with the y-line joining y to (w,0,0). For this detour the first projection in ratios has equation E-z u(1+w r)=0, thus u=E/[z(1+w r)]. The middle projection to the vertical x-line has height A=(w-1)/(1+u), and the last projection satisfies A=(w-1)-E t, where t is the affine parameter on the free y-line. Thus the extended composite is (w-1)/(K r); the only patch is at its preimage d of p, since the vertical coordinate excludes infinity and the two height-ratio changes carry forbidden values to forbidden values. The actual F_1 is this projective involution patched by fixing d on S. Its hole and omitted output are
    H_1=h,    C_1=-(w-1)/z.
Interchanging x,y and swapping base coordinates negates the heights; the inverse detour for the P-direction e_2 is therefore the corresponding formula with z'=-w,w'=-z. The extended map is -(z+1)/(K r), again an involution patched at its preimage (z+1)/K of p. Thus the actual F_2 and its hole/output satisfy
    H_2=-(z+1)/w,    C_2=c0.
This reversal preserves the affine and ratio parameters. In particular H_2 differs from h.

Finally the vertical P-line pairs the x-line ((a,0),z) with the y-line ((0,b'),w); their deleted points are a=b'=0. The first algebraic projection has b'=(D+w r)/(1+w r); the middle a=D/b' is patched at b'=0, so that a=0 there. The final algebraic free ratio is (D-a)/[z(1-a)]. In particular the omitted input and output are
    H_v=-D/w,    C_v=D/z.                                     (4)
They are allowed points, and H_v!=h and C_v!=c0 by D!=1. The entire maps, including the vertical pair patches, are independently checked in the exact incidence replay.

## 4. Excluding Hall when K!=-1

Assume (2), and identify targets with source labels by G0^(-1)=G0. For every generic detour the relative permutation T_theta=G0^(-1) F_theta preserves A minus {h} and fixes h. By (3),
    T_theta = (p,b)(J(theta),b)(theta,J(theta))(p,theta).
Here b is in S and differs from h,d. For every theta in S minus {h,d,b}, J(theta)!=p (since theta!=0); also b!=p. Applying the four transpositions to theta therefore gives b, even if some of the other marked points coincide. Such theta is an available generic parameter. Hence membership in A minus {h} is constant on S minus {h,d}, including b.

There are two cases.

* If the large set S minus {h,d} is excluded, A is contained in {h,d}. Since H_2,H_v differ from h and must both lie in A, necessarily d is allowed and H_2=H_v=d, A={h,d}. These two equalities force w=2z+1=z^2+z+1, hence z=1,w=3 (characteristics 2 and 3 excluded by (1)). The F_1 and G0 images of A minus {h} must coincide. Since F_1(d)=d while G0(d)=1/(w-1), this forces -2/3=1/2, i.e. characteristic 7. In that case the generic parameter theta=1 is allowed, J(1)=d, and p,b,theta,d are distinct; its relative permutation sends d to 1. This contradicts the exclusion of the large set, as 1 belongs to it.

* If the large set is included, A=S or A=S minus {d}. For A=S, the complement of C has one point, impossible since the two omitted outputs c0,C_1 are distinct. For A=S minus {d}, the complement of C is exactly {c0,G0(d)}. Both C_1 and C_v differ from c0, so must equal each other and G0(d)=1/(w-1). The first equality gives z=2w-1; the second gives z=-(w-1)^2. Together these imply w^2=0, contrary to (1).

This proves Hall whenever K!=-1.

## 5. Excluding Hall when K=-1: a signed commutator

Now G0(r)=1/r and p is fixed by the extended map. The normalized maps G0^(-1) F_1 and G0^(-1) F_2 are multiplication by the nonzero scalars
    beta=-1/(w-1),    alpha=w/(w-1)
on F^*, with the single point p removed and its multiplication cycle patched (the predecessor of p is sent to its successor). This follows from the inversion formulas in section 3 and z=-1/w. Neither scalar equals 1. By (2), the first normalized map preserves A minus {h}, since its hole is h; the second preserves A itself, since its hole H_2 maps to h.

An invariant subset of S for a patched multiplication by gamma extends to a multiplication-invariant subset of F^*: add p iff its predecessor gamma^(-1)p belongs to the subset. The patched predecessor/successor rule proves this directly, including two-cycles. Apply to the two invariant sets and let f,g:F^* -> Z be the respective extended indicator functions. They satisfy
    f(beta r)=f(r),  g(alpha r)=g(r),
    g-f = delta_h + eta delta_p,   eta in {-1,0,1},
where delta_t is the point indicator at t.

Let B act on functions by (Bv)(r)=v(beta^(-1)r) and let L act analogously for alpha. Multiplications commute, so
    v=(I-B)g=(I-B)(g-f)
      =delta_h-delta_(beta h)+eta(delta_p-delta_(beta p))
is L-invariant. This integer-valued signed function has at most two positive locations. It has at least one: h!=p, beta h!=h, beta p!=p and beta h!=p. The last inequality follows since beta h=p would give w(w-1)=-1, which makes E=w+1/w-1=0. If beta p=h and eta=1, cancellation at h leaves the positive location p; otherwise h is positive. Since alpha!=1, no nonzero field element is fixed by multiplication by alpha. A positive location and its next two alpha-multiples must lie in the at-most-two-point positive support. Thus alpha^2=1, forcing alpha=-1 in odd characteristic.

Consequently w=1/2, z=-2, beta=2, h=-2, p=-1, beta h=-4 and beta p=h. The condition E!=0 also excludes characteristic 3. The signed function becomes
    v=(1-eta)delta_(-2)+eta delta_(-1)-delta_(-4).
Invariance under negation at -2 forces eta=1, since +2 is outside the three-point support in characteristics other than 2,3. Then -1 is the only positive location, impossible under negation. Contradiction. This finishes the field case, Hall's theorem and the detour lifting finish the proof.

## 6. Reproducibility and boundaries

Lean file `sims/PayneMatching16.lean` checks the abstract signed commutator, positivity support, forced two-cycle, exceptional involution contradiction and star-component membership (seven named axiom reports, only propext and Quot.sound, or no axioms). This is a genuine function/permutation lemma, not merely a bounded numeric search. The field-specific identities, projective patch derivation, incidence geometry and application of Hall remain mathematical arguments in sections 1–5.

Exact replay `sims/check_payne_matching16.py` constructs literal affine incidence lines and projects at every detour step over prime and extension fields, checking all three exceptional maps, generic projective patches, omitted points, surviving intermediate vertices, the big-component star, the characteristic-7 exception and perfect free matchings. Tested all normalized parameters over GF(3,4,5,7,8,9,11,13,16,17,19,23), and a seeded sample of 80 per field for GF(25,27,29,31,32): 1664 configurations, 730464 literal detours, 30928 generic and 4992 exceptional full maps, 105 cases K=-1 and seven simultaneous exceptional-hole cases. All pass. The command accepts field sizes as arguments to replay subsets, e.g. python check_payne_matching16.py 5 7 8 9. These are checks of the geometric bridge, not an all-field proof by exhaustion.

The Payne construction is classical literature; the explicit full witness result for its *further* point-perp deletion and the signed commutator Hall exclusion are the new contributions. A search on 2026-12-08 for Payne-derived generalized quadrangle deletion matching and curvature did not identify this theorem; that is preliminary, not a systematic priority determination. Arbitrary nonclassical GQs and the original universal distance-transitive conjecture remain open. No original-problem count increment.
