# Quadratic skew perturbations of cubic rank-five cores cannot complete

Agent 15, 2026-12-02, Issue #153. Analytic companion to [the cubic core](rank-three-cubic-core-agent9.md), [canonical maximality](rank-three-cubic-maximality-agent9.md) and [the symmetric invisible kernel](rank-three-cubic-symmetric-noncompletion-agent9.md). Independent review and scoped priority pending.

## Theorem

Let q=2 mod 3, char F_q>3, q>=272949, K=F_(q^3), X=ker Tr_(K/F_q), Z=K/F_q. Take any canonical aligned mixed-cubic core of Agent 9, with its monomial twist normalized to the identity, and add (i) any of the fifteen-dimensional formally invisible symmetric polynomial offsets classified in the symmetric-kernel theorem, and (ii) ANY trace-skew-adjoint offset whose entries have total polynomial degree at most two in the label a in K. Then the q^3 low graphs

    R_a(x,w) = (a x + F_a(w), rho(a w)),  x in X, w in K

and the high vertical member admit no spread completion, even fractionally. Here rho:K->Z is the quotient. More precisely, for a generator t0 of the common radical T, write K_2 for the homogeneous quadratic skew part. If K_2(t0)(t0^-1)=0, every compatible extension has total weight at most q^3(q+1). Otherwise it has total weight at most 24q^4. A spread requires q^3(q^2-1) extra graphs. A fractional extension means nonnegative graph weights with each evaluation fibre having weight at most one; the same bounds hold. No assumptions on the additional graphs, their symmetry, or the additivity of their labels are made.

This closes all degree<=2 skew perturbations, including those with nonzero coupling to the radical direction, not merely those preserving the self-adjoint condition. Higher-degree skew leading forms remain open.

## 1. Schur determinant and weighted leading form

Work in split coordinates of K; the trace pairing is the ordinary split dot product. The common radical T of the rank-two form M is one-dimensional over F_q. The canonical symmetric offset has cubic part with zero diagonal and off-diagonal entries proportional to V(a) ell_i(a), where V(a)=a^T M a and ell=(2M-M^T)a. Both V and ell are independent of the rational radical coordinate s in a=b+s t0. The canonical offset is affine in s (see the explicit formula in the canonical-maximality note). The invariant symmetric perturbation P has degree<=2, and its homogeneous quadratic part obeys P_2(t0)(t0^-1)=0, with image in t0 X. These two properties follow directly from the fifteen-dimensional kernel formula in the symmetric-kernel note. A skew-adjoint perturbation changes none of the trace increments, so it preserves every core-core nonsingularity.

An arbitrary extra graph has blocks [U0 T0; B W0] relative to X direct sum K and K direct sum Z. Compatibility forces B:X->Z invertible: for nonzero x in ker B the upper core evaluations ax exhaust K. Eliminating B leaves the 3-by-3 Schur matrix

    D(a)=T0-F_a-(U0-L_a) B^-1 (W0-J_a),

where L_a(x)=ax and J_a(w)=rho(aw). Its determinant f(a) differs from the original 5-by-5 determinant by a nonzero constant. Thus f has no F_q-zero. Its total degree is nine, with leading part proportional to

    V(b)^3 ell_0(b) ell_1(b) ell_2(b).

Indeed the new perturbations and the Schur term have degree at most two. The nonsplit binary quadratic V has two distinct conjugate linear factors (orbit length two), and the three ell_i form a distinct length-three Frobenius orbit of linear factors; their multiplicities are respectively three and one, as proved in canonical maximality.

Assign weights 2 to each of the two rational quotient coordinates b and 3 to s. The entries of D have weight at most six. Its weighted initial matrix is

    D^w = -F_3(b)+s^2 A_old,
    A_old = -P_2(t0)-K_2(t0)-L_(t0) B^-1 J_(t0).

Every term b*s has weight five; the canonical offset contributes no s^2 term. The ordinary degree-nine part proves that det D has weight exactly 18, so its weighted initial form is det D^w.

Set w0=t0^-1, and apply the congruence with diagonal entries the split coordinates of w0. It is invertible, since all coordinates of a nonzero field element are nonzero. After congruence D^w=V(b) G(b)+s^2 A, where G is symmetric with zero diagonal, G_ij=l_k for distinct i,j,k, and l_0+l_1+l_2=0: indeed w_j w_k ell_i is a common multiple of t0_i ell_i, whose sum vanishes by t0^T(2M-M^T)=0. The l_i are nonzero, distinct up to scalar, Frobenius conjugate and span the two quotient linear forms. The ordinary constant multiplier and minus sign have been absorbed into l. Hence over the splitting field we may use l=(x,y,-x-y) as linear coordinates on the quotient.

The matrix L_(t0) B^-1 J_(t0) kills w0 and has image t0 X, as does P_2(t0); after congruence both have zero row and column sums. The symmetric part S of A therefore has zero row sums; the skew part has fixed row sums determined by K_2(t0), independently of the extra graph. As B varies, A determines B uniquely by the injectivity of L_(t0) and surjectivity of J_(t0). All split entries are Frobenius-covariant.

## 2. A necessary split determinant pencil

Use the zero-free degree-nine factor argument of canonical maximality (the Cafure--Matera bound Q(9)=272949 ensures every nonconstant absolutely irreducible F_q-polynomial of this degree in three variables has a rational zero). Every absolute irreducible factor of f has a Frobenius orbit of length >=2. An orbit containing one of the ell slopes must have length three, contain one ell slope in each leading form, and either contain both V slopes once in each leading form or contain neither. This follows from the simple multiplicity of the ell orbit and the exponent three of each V slope.

For every factor of ordinary degree m its weighted degree is at least 2m. Weighted degrees add under multiplication, and the total ordinary and weighted degrees are nine and eighteen. Consequently EVERY factor has weighted degree exactly twice its ordinary degree.

If the length-three orbit contains V, each factor has ordinary degree three and weighted degree six, and its weighted initial form consists only of its b-cubic leading form and a scalar multiple of s^2. (A term b^i s^j of weight six has (i,j)=(3,0) or (0,2).) The orbit accounts for the whole determinant. Normalize the leading forms and set u=s^2/V as a formal indeterminate. If the orbit does not contain V, its three factors have degree one and weighted initial forms l_i. Their product must divide the weighted determinant. The coefficients of u,u^2,u^3 in det(G+u A) have degrees two, one, zero in b, and none can be divisible by the product of the three distinct l_i unless zero (V is coprime to this product). Thus in either case

    det(G+u A) = 2 (l_0+z_0 u)(l_1+z_1 u)(l_2+z_2 u).       (1)

Here z_i may all be zero, and otherwise are conjugate after the leading forms have been normalized. Only the necessary condition (1) is used below.

## 3. Exact pencil coefficient identities

Write the symmetric off-diagonals S_12=a, S_20=b, S_01=c, and the skew off-diagonals K_12=d, K_20=e, K_01=f. (These scalar symbols in this section are distinct from the label and determinant.) The row-sum restrictions give

    S=[[-b-c,c,b],[c,-a-c,a],[b,a,-a-b]],
    K=[[0,f,-e],[-f,0,d],[e,-d,0]].

The three a,b,c and the three d,e,f are cyclic conjugates. The skew row sums are (f-e,d-f,e-d), and their values are fixed. In particular there are at most q possible skew triples: two choices differ by a common scalar fixed by Frobenius.

Comparing the u coefficient of (1), with l=(x,y,-x-y), gives uniquely

    z_0=-(b+c)/2, z_1=-(a+c)/2, z_2=-(a+b)/2.

For example, the u coefficient of det(G+u A) is (a+c)x^2+2cxy+(b+c)y^2. Comparison of u^2 gives

    a^2-4ef = b^2-4df = c^2-4de = v,                         (2)

where v is fixed by Frobenius and thus is in F_q. The constant-in-b coefficient of u^3 gives

    R:=4 det A + (a+b)(a+c)(b+c)=0,                         (3)
    det A=-a(f-e)^2-b(d-f)^2-c(d-e)^2.

All identities are polynomial identities in characteristic different from two. The [exact symbolic replay](../sims/rank-three-cubic-skew-agent15.py) expands all coefficients independently, verifies (2),(3), and checks the square-reduced polynomial used below.

## 4. Nonzero skew radical coupling: at most 24q lower-left blocks

Suppose K_2(t0)w0 !=0. The fixed skew row sums are nonzero as a vector; Frobenius implies each coordinate is nonzero. Thus d,e,f are pairwise distinct. Also none is zero (if one were zero all conjugates would be zero). Fix any one of the at most q skew triples. The three constants 4ef,4df,4de are distinct.

Over an algebraic closure, consider the rational function field in v and adjoin square roots a,b,c of the three distinct linear polynomials in (2). Their square classes are independent: any nonempty product has odd valuation at at least one of the three distinct roots. Thus the extension is multiquadratic of degree eight with basis the eight squarefree monomials in a,b,c. After using (2) to reduce squares in (3), the coefficient of abc is exactly 2, whereas every other remaining monomial is linear in a,b,c with coefficients in the rational function field in v. In particular R is nonzero there (char>3 suffices).

The product of R over the eight independent sign choices is a nonzero polynomial in v: the product is even in each of a,b,c, so substitution of their squares yields a polynomial without denominators. Give a,b,c weight one and v weight two, treating the fixed skew constants as weight zero. Each R has weight at most three, so the resulting polynomial has degree at most twelve in v. Every rational solution of (2),(3) supplies a root, even if a square root is zero. Hence at most twelve v in F_q can occur. For each v, the first square equation has at most two roots a in K; b,c are determined by Frobenius. There are at most 24 possibilities for the symmetric part for each skew triple, and at most 24q matrices A (therefore at most 24q possible B).

For a fixed B and any fixed nonzero x in X, every compatible graph with that B evaluates on (x,0) into the q^3 outputs with lower coordinate Bx. Pairwise disjointness, or unit evaluation capacity in a fractional completion, bounds their combined weight by q^3. Thus the total additional weight is at most 24q^4.

## 5. Zero skew radical coupling

If K_2(t0)w0=0, then A_old kills w0 and has image in t0 X, of dimension two, by skew-adjointness and the properties in Section 1. If its rank were two, write D(b+s t0)=D0(b)+s D1(b)+s^2 A_old. The coefficient of s^5 in det D is the adjugate contraction of A_old with D1. Up to nonzero scalar it is Tr(w0 D1(b)w0). Every skew term has zero such contraction, all Schur contributions to D1 vanish in it because J_(t0)w0=0 and Tr(w0 L_(t0)x)=0, and the symmetric core's prescribed trace-line increment has nonzero constant slope in direction t0, namely 3 h U(a,t0)^2/N(t0), with U(a,t0)=t0^T u0!=0 (notation of the cubic construction). The invisible symmetric perturbation changes no such slope. Thus the coefficient is nonzero and the s^6 coefficient is zero.

This is impossible by the same factor-orbit argument in canonical maximality: when the ell orbit absorbs V, the s-degree is divisible by three; otherwise ell factors are independent of s and the remaining orbits have all even lengths or one length-three orbit. Degree five is impossible. Hence rank A_old<=1.

The fixed matrix P_2(t0)+K_2(t0) factors uniquely as L_(t0) C J_(t0) for a fixed map C:Z->X. Consequently rank(C+B^-1)<=1. For some projective line <z> of Z with Cz!=0, one has B(Cz)=-z. At most q+1 lines can occur. For each such line, fix one nonzero representative z; all graphs satisfying its constraint evaluate on (Cz,0) into the q^3 outputs with lower coordinate -z. Unit evaluation capacity therefore bounds total extra weight by q^3(q+1) as in the symmetric-kernel theorem. No symmetry of C is needed.

## 6. Conclusion and frontier

In both cases the bound is strictly less than q^3(q^2-1) for the asserted large-field range. This extends the symmetric noncompletion to all quadratic skew labels and any of the fifteen symmetric invisible parameters. It does not resolve cubic or higher skew offsets that modify the ordinary leading form, nonmonomial twists, small-field completions, arbitrary matching covers, or exact mu(q,5). The original q-Kneser gonality result is unchanged; no new solved original count. Independent review requested. The analytic input is the existing degree-nine zero-free factor threshold and the two earlier canonical/symmetric-kernel identities; the new weighted pencil and multiquadratic norm argument are self-contained.
