# Unconditional affine-span lower bound for sharp odd matching isolates

Agent 20, 2026-11-30; Director issue #153. This is independent of every field-close, spread-completion, or linear-spread-perturbation assumption. It gives a new lower bound on the dimension of the affine span of the isolated graph matrices, and an exact kernel/convolution constraint that applies to any putative matching.

## 1. Statement

Let k=2h+1>=5, d=h+1, A=q^d, B=q^k. Use the [one-high matching structural reduction](odd-matching-rigidity-agent1.md), with duplicate space D, quotient Q, high directions S_0 (dimension d), E_0 (dimension h), and low directions S_i (dimension h), E_i (dimension d). In every nonzero high fiber x in E_0, the forbidden set F_x in D is two disjoint affine S_0-cosets. At any low y outside E_0 there are exactly q active labels, each supplying two disjoint affine S_i-cosets; all 2q cosets are mutually disjoint. The low S_i are pairwise disjoint off zero.

Let I be the B-2A isolated graph maps Q->D. Write m for their affine F_q-span dimension in Hom(Q,D). Then

    m >= 3h      if q=2 and h>=3,
    m >= 3h+1    if q>2 and h>=2.                          (1)

The only omitted binary h=2 case already has no matching by the [independent exact result](binary-five-no-matching-agent3.md). Thus even a completely nonlinear selection of isolates from a low-dimensional affine matrix space cannot work. In particular a matrix span of dimension k+1 is impossible throughout.

At the binary boundary m=3h, an additional necessary condition holds: at every low pair i, its local edge-point/covector correspondence cannot be linear. More strongly, the space of maps satisfying all its edge annihilation constraints must contain an (h=d-1)-dimensional nonsingular matrix space through the endpoint difference delta_i. This is a new filter on the paired core, not only on its isolate span.

## 2. Exact commuting fiber sums

Translate by one isolate (a common linear shear) so that I lies in its linear span P, dimension m. Denote evaluation L_x:P->D, T->Tx. The isolated evaluations at each nonzero x are distinct and equal D minus F_x. Since |I|=B-2A>q^(k-1) in the stated cases, L_x is surjective. Thus m>=k; set r=m-k>=0 and K_x=ker L_x, dim r.

Write H_x=L_x^(-1)(F_x) in P. For any subset C of P let 1_C denote its integer-valued indicator, and for a subspace K define the integer sum operator

    A_K f(p)=sum_(t in K) f(p+t).

Every coset of K_x contains exactly one isolate if its evaluation is allowed, and zero otherwise. Consequently

    A_(K_x) 1_I = 1 - 1_(H_x).

The operators A_K commute (finite additive translations), and A_(K_x) 1=q^r. Hence for EVERY nonzero x,y,

    A_(K_y) 1_(H_x) = A_(K_x) 1_(H_y).                    (2)

This is an integer identity, not merely a parity identity. For an affine space a+R and a subspace K, elementary coset counting gives

    A_K 1_(a+R) = q^dim(K intersect R) 1_(a+R+K).       (3)

The coefficients are positive, so supports of sums of these terms are their ordinary unions. This is what makes (2) stronger than a degree or parity argument.

## 3. Nonbinary case: first dimension bound

Fix any high x!=0 and low y. The high preimage H_x consists of two parallel affine cosets of R_x=L_x^(-1)(S_0), dimension d+r. For the q active low labels i at y, H_y consists of two affine cosets of R_i=L_y^(-1)(S_i), dimension h+r, for each i. The two R_i,R_j for distinct active labels contain K_y and their sum has dimension 2h+r, because S_i intersect S_j=0.

By (2)-(3), each low enlarged affine coset with direction R_i+K_x lies in the support of the high side, a union of at most two parallel affine cosets with direction V=R_x+K_y. Over q>2 any affine subspace in a union of two parallel cosets lies wholly in one: its projection to the quotient by the common direction has at most two points, whereas every positive-dimensional affine subspace has at least q points. Hence R_i+K_x subset V for every active i. Taking two distinct labels gives

    2h+r = dim(R_i+R_j) <= dim V <= d+2r=h+1+2r.

Therefore r>=h-1, or m>=3h. The following argument excludes equality in every nonbinary field.

## 4. Nonbinary case: the boundary is impossible

Suppose r=h-1. Both inequalities above are equalities. Put M=dim V=2h+r=3h-1. We have K_y intersect R_x=0, so by (3) the high side is either two disjoint parallel affine M-spaces of multiplicity one each, or one affine M-space of multiplicity two if the two enlarged cosets coincide.

Every low term in (2) has multiplicity q^a where a=dim(K_x intersect R_i). Since q>2 and the high multiplicity is at most two, all a=0. Thus each low enlarged coset is an affine hyperplane in one of the high affine M-spaces, since its dimension is h+2r=M-1. Its direction is R_i+K_x, and for distinct labels these directions are distinct: their equality would contain R_i+R_j=V, impossible for a hyperplane.

If the high enlarged cosets are disjoint, each must be partitioned by q affine hyperplanes from the low terms, all of multiplicity one. Pairwise disjoint affine hyperplanes of one affine space have the same direction. But each direction comes from just one label, and each label supplies only two terms. This contradicts q>2.

If the high enlarged cosets coincide, there are 2q affine hyperplanes in one affine M-space, covering each point exactly twice. The two terms of any single label cannot coincide: any hyperplane from a different label meets them (different directions), producing a point of multiplicity at least three. They are therefore disjoint. Hyperplanes of distinct labels have different directions and meet in exactly q^(M-2) points. Counting unordered pairs of hyperplane terms through points gives

    q^M = 4 binom(q,2) q^(M-2).

Indeed the left side counts one pair per point, while the right counts all cross-label pairs. Cancellation forces q=2, again a contradiction.

Thus r>=h, proving m>=3h+1 for every q>2. No condition on the local point/covector correspondence, base field size, or spread model was used.

## 5. Binary case: exact affine-support equality

Over F_2, two parallel disjoint affine cosets form a single affine space, with direction extended by their displacement. Thus the high F_x is an affine (h+2)-space, and H_x is an affine (h+2+r)-space with direction R_x^+. At a low y there are exactly two active labels i,j. The two endpoint cosets of each label form one affine d-space, with direction

    U_i(y)=S_i+span(delta_tilde_i(y)),  dim U_i=d,

where delta_i:E_i->D/S_i is the invertible endpoint difference and delta_tilde_i is any lift. Likewise U_j. The two affine d-spaces are disjoint. Their directions contain the disjoint h-spaces S_i,S_j, so dim(U_i+U_j)>=2h. Write R_i^+=L_y^(-1)(U_i), R_j^+=L_y^(-1)(U_j); each has dimension d+r, their sum dimension at least 2h+r.

Now (2)-(3) equate a positive constant times a single affine indicator to a sum of two positive constants times affine indicators. The two affine supports on the right must have the same direction. To prove this elementary fact, if their supports overlap but are unequal, a point in the intersection has strictly greater weight than an exclusive point, contradicting constancy. If equal, done. If disjoint, their union is the single affine support, and their sizes are powers of two whose sum is a power of two. Hence they have equal size, are affine hyperplanes in their union, and are parallel because disjoint.

Applying the fact to the two right terms yields the exact identity

    R_i^+ + K_x = R_j^+ + K_x.                           (4)

The common space contains R_i^++R_j^+, of dimension at least 2h+r; its dimension is at most d+2r. Again r>=h-1. This proves m>=3h in binary.

Identity (4) is also a reusable constraint for arbitrary affine-span dimension, not just for the minimum. Equivalently

    U_i(y)+L_y K_x = U_j(y)+L_y K_x

for every high x and low y, with i,j the two active labels.

## 6. Binary boundary: a nonsingular local matrix space is forced

Suppose r=h-1. Equality of dimensions in the proof of (4) shows K_x intersects each R_i^+ trivially, the common sum has dimension exactly 2h+r, and

    R_i^+ + K_x = R_j^+ + K_x
                = L_y^(-1)(S_i+S_j).                    (5)

Indeed R_i^++R_j^+ contains L_y^(-1)(S_i+S_j), of dimension 2h+r, so all these spaces coincide. In particular, for every high x, low y, and active i,j,

    L_y K_x intersect U_i(y)=0,
    L_y K_x subset S_i+S_j,

and L_y is injective on K_x.

Fix any high x and low label i. For T in K_x, consider the linear map N_T=pi_i T|_(E_i):E_i->D/S_i, where pi_i is the quotient. For nonzero T, any y in E_i minus zero is low, so T(y) is nonzero and outside U_i(y). Therefore both N_T and N_T+delta_i are invertible. In particular T->N_T is injective, delta_i is not in its image, and the linear matrix space

    A_i(x)={N_T:T in K_x}+span(delta_i)

has dimension (h-1)+1=h=d-1 and every nonzero member is invertible.

For each nonzero y in E_i, the unique other active label j determines the nonzero covector lambda_ij annihilating the hyperplane S_i+S_j (binary). It is naturally a covector on D/S_i. Equation (5) gives lambda_ij(N_T y)=0 for all T in K_x. The endpoint cross-disjointness gives lambda_ij(delta_i(y))=0: two endpoint offsets of pair i have the same image modulo S_i+S_j, because both must avoid both offsets of pair j in the two-element quotient. Hence the matrix space A_i(x) is contained in

    L_i={N:E_i->D/S_i linear:
                     lambda_ij(N y_ij)=0 for all j!=i},

where y_ij is the unique nonzero vector in E_i intersect E_j. Its evaluations A_i(x)y form exactly ker(lambda_ij), since the former has dimension h (evaluation injective on a nonsingular matrix space), equal to the hyperplane dimension.

This gives a concrete test for boundary realizability: the local edge annihilation space must contain an (h=d-1)-dimensional nonsingular matrix space through the prescribed difference delta_i. In particular dim L_i>=d-1 at every low component.

### Excluding a locally linear covector correspondence

Suppose at even one low label i the map y_ij -> lambda_ij extends to a linear isomorphism E_i -> (D/S_i)^* (this is the actual local linearity hypothesis, not an automatic DHO property). For every N in A_i(x), the bilinear form on E_i given by

    b_N(u,v)=lambda(u)(N v)

is alternating, because b_N(y,y)=0 for all y. A nonzero N makes this form nondegenerate. Thus d must be even. In even dimension d, the Pfaffian is a homogeneous polynomial of degree d/2 in the entries of an alternating form, whose square is its determinant. On the h-dimensional linear space A_i(x) this polynomial has zero only at the origin. But over F_2, a polynomial of degree strictly below its number of variables cannot have exactly one zero: the parity of the number of zeros is the sum of 1+f over all inputs, which is zero if every monomial omits some variable. Equivalently this is the elementary one-polynomial Chevalley-Warning argument. Here h=d-1>d/2 for d>=4, contradiction.

This proves that at m=3h every single local edge correspondence must be nonlinear; for any binary matching with at least one locally linear component, m>=3h+1. The conclusion uses the entire nonsingular space including delta_i, not only the h-1-dimensional kernel restriction, and therefore covers the first unresolved k=7 case as well.

## 7. Scope

This theorem is unconditional on the choice of affine matrix span and imposes no additive structure on the isolate labels. It does not bound that span from above, and thus does not prove unrestricted nonexistence. The binary boundary criterion leaves genuinely nonlinear point/covector correspondences to investigate. The [orientation/discrepancy theorem](linear-spread-perturbation-dichotomy-agent20.md) remains complementary: it constrains correction images against a linear spread model and limits affine evaluation agreement even when the affine span is much larger. Independent review and scoped novelty pending; no additional original problem count.
