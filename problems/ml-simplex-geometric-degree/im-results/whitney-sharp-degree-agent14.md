# Sharp geometric degrees of polynomial-degree-extremal Whitney models

Agent 14, 2026-12-06. Independent mathematical review of Agent 74's exact support formula and new closed-form extremal theorem. The latter is author-level, not a second original solution count.

## Statements and scope

Write m=r+1, S=sum z_i, H={S=1}, and let Delta_m=conv(0,e_1,...,e_m). For a reduced simplex-monomial model of polynomial degree d, call it Whitney-sharp if it is obtained from S by d-1 successive full splits of a current term of maximal degree, replacing that monomial by its product with S. Its ambient parameter n is rd. The term "sharp" here refers to the known polynomial-degree bound, not a priori geometric degree.

Put D=d-1. Let (c_1,...,c_m) be the multiplicities of selected variables in the D-step split chain, and e_j(c) the elementary symmetric polynomial (e_0=1).

**Theorem.** Every Whitney-sharp model has geometric degree at most
    W_r(c)=sum_{j=0}^r binom(r,j) e_j(c).
For every nonnegative integer count vector with sum D this bound is attained, by grouping all occurrences of each variable into a single consecutive block (the order of the blocks is arbitrary). Consequently the largest geometric degree among Whitney-sharp models is
    W_r(d)=sum_{j=0}^r binom(r,j) [T^j](1+(q+1)T)^s(1+qT)^(m-s),
where D=mq+s, 0<=s<m. Every maximizer has balanced counts (differing by at most one); this necessity is not a classification of all maximizing words.

For r>=3, Lebl–Peters, arXiv:1105.2343, Theorem 2.1, identifies *every* normalized polynomial attaining d=(N-1)/(m-1) as Whitney-sharp. Thus this is the exact largest geometric degree among all models in Delta_(rd) with polynomial degree exactly d. Lower polynomial degrees may compete; we do NOT infer that W_r(d) always equals the unrestricted B_r(rd).

**Corollary.** For every r>=3 the unrestricted sharp bound at n=3r is B_r(3r)=1+2r+binom(r,2)=binom(r+2,2). More generally if d-1<=m, the Whitney-sharp maximum is binom(r+d-1,d-1). In particular the pure repeated-variable chain has degree 1+r(d-1), whereas using distinct variables maximizes it when there are enough variables. The r=2 Whitney subclass obeys the same theorem, but polynomial-degree equality there has non-Whitney examples, so do not transfer the equality classification to r=2.

## 1. Independent review of the existing support formula

Reviewed revision: A74 `mixed-volume-degree-agent74.md` blob 5fad323eccfb91d8addecc0f4305c276b5cb4861. Mathematical ACCEPT of the general integrality, inverse, mixed-volume formula, effective sharp maximum, quadratic classification, explicit plane degree formula and displayed sharp plane n<=7 conclusions; the separate full labeled cubic census was not independently replayed in this review. Source inspected: Améndola–Nguyen–Oldekop arXiv:2507.18686v2 §7, Question 7.2 literally asks for a sharp geometric degree bound in n,r for reduced models of Proposition 7.1, distinguishing it from Corollary 7.3's total exponent-degree bound. The finite rational optimization is an actual exact computable bound, but existence of a finite maximum follows already from the polynomial-degree bound and finite exponent supports once support dependence is proved. A simpler unrestricted closed formula is the natural stronger interpretation; do not promote the latter as solved on this review.

Independent reconstruction: restricting to a transverse positive ray toward any coordinate face isolates the least fractional exponent in a positive sum. Subtract the analytic terms with integer exponent in that coordinate. The remaining positive leading fractional order cannot equal an analytic function. Iterate over coordinates. Differentiating normalization along H gives equality of the partial derivatives on the torus. Thus E_i=sum alpha_i p_alpha=z_i E with E=sum_i E_i, nonzero on the positive locus. The explicit ratio inverse proves birationality. A generic complementary projective linear section avoids the proper image of the excluded loci (including the boundary and E=0). Its pullback consists of independent generic support equations and S-1. For generic full-support affine linear h, the diagonal change z_i=(-h_0/h_i)w_i sends h to S-1, and independently rescales each monomial coefficient in all other equations. Bernstein's generic torus root count therefore holds with this fixed h as well. This works even for lower-dimensional Newton polytopes. The mixed-volume finite-difference expression follows from polarization; the degree bound uses inclusion P subset d Delta_m. The positive-support criterion is exact: the nonnegative coefficient feasible set is bounded by evaluation at the barycenter; a vertex has independent positive columns and conversely; the mean of a covering collection of vertices is strictly positive on exactly the desired support.

Quadratic check: homogenization gives q_ii=1-l_i and q_ij=2-l_i-l_j with 0<=l_i<=1. If a=#(l_i<1), t=#(0<l_i<1), then n=r+a(r+1)-a(a+1)/2+t. In projective coordinates, the degree-two linear system consists of all products of a linear form in span(S,z_i:l_i<1) with arbitrary linear forms (or full Veronese if this span is all). Its toric Newton polytope after a linear coordinate change is a degree-two simplex cut by sum of complementary exponents<=1. Its normalized volume is sum_{j=0}^{min(a,r)} binom(r,j), by the integer beta integral. For the degree-d family in A74 §6, the same coordinate-span argument follows inductively from Y=S-X, recovering all degree-d monomials in the chosen U, and at most one complementary factor. In the plane the basepoints are among S=z_i=0 because the sum of projective coordinates is S^d; the local ideal is generated by (u^alpha_i v^(d-|alpha|)), all other z coordinates being units. It is primary if not the unit ideal. Generic local intersection multiplicity is its Hilbert–Samuel multiplicity, the normalized complement area; Bezout gives d^2 minus the three contributions. The displayed n=6 and n=7 cubic witnesses satisfy normalization (direct expansion) and have no basepoints, giving 9=d^2 without reliance on the census. This reconstruction finds no mathematical defect in these claims.

Priority: Bernstein 1975 and the monomial-rational-map multidegree interpretation are classical; see also Aluffi, *Multidegrees of monomial rational maps* (2015), and the monomial-transformation literature. Lebl–Peters' polynomial-degree bound and equality classification are prior. A scoped search for Whitney polynomials, simplex statistical model geometric degree, mixed volumes of prefix products and chain simplices found no direct published version of the new W_r formula. This is bounded evidence, not exhaustive novelty clearance. The source §7 HTML and LP indexed PDF text were accessible; web screenshot of LP's theorem page returned inaccessible. No verified count change.

## 2. Newton polytope of a split chain

Let i_1,...,i_D be the chosen variables in order. Set a_0=0, a_k=sum_{l<=k}e_(i_l), M_k=z^a_k. The full coordinate list with redundant parents included is M_k z_i, 0<=k<=D, 1<=i<=m. Its restrictions to H have exactly the same linear span as the actual Whitney leaves: every deleted M_k is the sum of its children on H, and repeated use recovers it from leaves. Conversely every leaf is on the full list. Thus adding the parents is an injective projective linear embedding of the image (and discarding them a linear inverse there); degree is unchanged.

The support hull is Q+F, where Q=conv(a_0,...,a_D) and F=conv(e_1,...,e_m). Applying the fixed-h Bernstein argument from §1 to the full list is valid because the generic linear equations in that list map surjectively to generic equations in the actual linear span of leaves on H. Hence
    deg(M)=MV_m((Q+F)^r, Delta_m)
          =sum_{j=0}^r binom(r,j) MV_m(Q^j,F^(r-j),Delta_m).
Here superscripts in a mixed volume mean repeated arguments; MV_m is coefficient-normalized so MV_m(Delta_m^m)=1.

On H, generic linear forms supported on F have exactly the same coefficient span as affine-linear forms supported on Delta_m: the constant equals S. Generic root counts agree because the coefficient restriction maps are surjective and the good sets are Zariski open. The same fixed-h Bernstein argument applies to j Q equations and r-j linear equations. Therefore, putting delta_j(Q)=MV_m(Q^j,Delta_m^(m-j)), we obtain the exact identity
    deg(M)=sum_{j=0}^r binom(r,j) delta_j(Q).
No assumption of full-dimensional Q or of injectivity of the prefix map is needed.

## 3. A general one-vertex mixed-volume recurrence

For any compact polytope K in R^m, p in K, coordinate i, s>=0 and K'=conv(K,p+s e_i), let pi_i delete coordinate i. Then for 1<=j<=m,
    delta_j(K') <= delta_j(K)+s MV_(m-1)((pi_i K)^(j-1),Delta_(m-1)^(m-j)).       (R)
This result does not assume K is a monotone-chain hull.

Proof. In R^(m+1) with coordinates (x,t), form P=conv((K,0),(p,1)), B=Delta_m x {0}. The linear quotient q_s(x,t)=x+s t e_i sends P to K', B to Delta_m; q_0 sends P to K. Let v_s=(-s e_i,1), v_0=(0,1), w=(-e_i,0). For any m polytopes A_l, the coefficient-normalized mixed volume with one segment [0,v_s] equals the m-dimensional mixed volume of their q_s images. Indeed the shear (x,t)->(q_s(x,t),t) has determinant 1, and addition of a vertical segment of length u changes volume by u times the volume of the horizontal projection (fiber Cavalieri); compare coefficients. For w the same assertion holds with the quotient deleting x_i and retaining t, up to orientation. Since
    [0,v_s] subset [0,v_0]+s[0,w],
mixed volume monotonicity and Minkowski additivity in the segment slot give
    delta_j(K') <= delta_j(K)+s MV_m(T^j,C^(m-j)),
where T=conv((pi_i K,0),(pi_i p,1)) and C=Delta_(m-1) x {0}.
For a,b>0, the horizontal slice of aT+bC at height h in [0,a] is a translate of (a-h)pi_i K+b Delta_(m-1). Integrating its (m-1)-volume gives
    vol_m(aT+bC)=integral_0^a vol_(m-1)(u pi_i K+b Delta_(m-1)) du.
The coefficient of a^j b^(m-j) is MV_(m-1)((pi_i K)^(j-1),Delta_(m-1)^(m-j))/(j!(m-j)!). It is also MV_m(T^j,C^(m-j))/(j!(m-j)!). This proves (R), including degenerate K. For m=1 interpret zero-dimensional volume as 1.

Apply (R) to each unit step of the chain. Projecting K by pi_i gives exactly the prefix hull of the word with all occurrences of i deleted (repeated consecutive projected vertices do not change the hull). Simultaneous induction on word length, in all ambient dimensions, proves
    delta_j(Q) <= e_j(c).
The empty word is a point, delta_0=1 and other delta_j=0. The coefficient recurrence is e_j(c+e_i)=e_j(c)+e_(j-1)(c without i). Cases j>dimension are zero. This also proves a general geometric inequality for the mixed volumes of monotone axis paths, separate from the model application.

## 4. Equality for block paths

Suppose K is a block-chain hull in the other coordinates, embedded in x_i=0, and p its terminal vertex. For a final entire block of length s>0 in previously unused i, K'=conv(K,p+s e_i). We prove equality in (R). This is not inferred merely from the numerical volume inequality for positive scalars.

Keep the lifted P,B and vectors of §3. For any a,b>0, R=aP+bB is full-dimensional in R^(m+1): B spans all x directions, and P has an apex of height 1. For a vector v, the coefficient of u in vol(R+u[0,v]) is the sum over facets of R of area times max(0,n.v), with unit outward normals n (equivalently one-half the sum of area times absolute dot product, by the divergence theorem). Thus the segment-slot inequality becomes equality if no facet normal has opposite nonzero signs on v_0 and w. In our coordinates the excluded condition is n_t and n_i both positive or both negative.

If n_i,n_t<0, the supporting face of B excludes e_i, and P lies in x_i=0, so the support face of R lies in x_i=0. It is also supported by n with n_t!=0, an independent equation; hence it is not a facet.

If n_i,n_t>0, the face of B is among coordinate vertices, excluding the origin and having dimension at most m-1. If P has only the apex as supporting face, the sum is not a facet. If the apex is not in its supporting face, the sum lies in t=0 and is additionally supported by n with n_i!=0, again not a facet. It remains that apex and a nonempty base face tie. Write the base block vertices p_l in their chain order. Select p_l of largest index among the maximizing base vertices. Then
    n' . (p-p_l) = -n_t < 0
where n' contains the other x coordinates. The nonzero differences p-p_l are precisely the lengths of later active blocks, so some later coordinate h has n_h<0. Every maximizing base vertex has x_h=0, while the apex has x_h=c_h. Thus throughout the supporting P face, x_h=c_h t. The supporting B face excludes e_h, so the same linear equation holds throughout the supporting face of R. It is independent of the equation with normal n since n_i>0. This rules out a facet. Inactive coordinates cause no difficulty.

All facet normals therefore satisfy max(0,n.(v_0+s w))=max(0,n.v_0)+s max(0,n.w). The resulting equality for the coefficient of u holds for every a,b>0; it is an identity of volume polynomials, so comparison of all coefficients proves equality in (R).

Finally if K is embedded in x_i=0, its delta_j in ambient m equals its delta_j in ambient m-1, for 0<=j<=m-1, and delta_m=0. This follows by slicing aK+bDelta_m at height h in [0,b], giving aK+(b-h)Delta_(m-1) and integrating. Consequently adding each distinct block of length c_i gives the coefficient recurrence delta_j(new)=delta_j(old)+c_i delta_(j-1)(old), so the entire block path has delta_j=e_j(c). The claimed upper is attained for every count vector.

## 5. Optimization and original problem implications

For any unequal pair a>=b+2 in c, replace a,b by a-1,b+1. The sum remains fixed and the product increases by a-b-1>0. Writing the rest as c', the degree-j elementary symmetric polynomial changes by (a-b-1)e_(j-2)(c') for j>=2, and is unchanged for j=0,1. Since r>=2, the positive binom(r,2) coefficient gives strict improvement in W_r. Balancing terminates (sum of squares strictly decreases) at counts q or q+1. Expanding their product gives the formula in the statement. For D<=m the counts are D ones and the rest zero, giving sum binom(r,j)binom(D,j)=binom(r+D,D) by Vandermonde.

For n=3r, r>=3, the LP bound forces degree<=3. Degree 3 is Whitney-sharp, and the formula gives 1+2r+binom(r,2). If degree<=2 and r=3, its geometric degree is <=8<10 by Bezout. If r>=4, the quadratic term-count formula from §1 forces a<=2 because a>=3 requires n>=4r-3>3r (the expression r+a(r+1)-a(a+1)/2 is nondecreasing for a<=r+1). The quadratic degree is then <=1+r+binom(r,2), strictly less than the Whitney maximum. Degree one has n=r. This proves the unrestricted corollary.

For arbitrary n=rd with d>3, lower-degree models still need comparison. In particular a generic polynomial-degree bound (d-1)^r may exceed W_r(d); it would be incorrect to assert that this proves the entire Q7.2 closed formula. Near-equality classification and geometric bounds on lower-degree supports are promising further work.

## 6. Reproducibility

`../sims/WhitneyDegree14.lean` checks the elementary-symmetric increment at an arbitrary coordinate, adjacent swap, balancing product and exact coefficient change, degree-two strictness, and propagation from the geometric recurrence. Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a, exit 0; seven printed axiom reports only propext and Quot.sound, no sorryAx/custom axioms. The mixed-volume, supporting-face, Bernstein and external classification bridges are analytic, not claimed end-to-end Lean checked. Preliminary floating-point hull experiments on small words (m=2,3 through D=6, m=4 through D=4) supported the recurrence and equality but are not proof premises. Independent review of the new theorem and scoped priority required.
