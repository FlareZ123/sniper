# Binary Moore factorization: complete rank-three representation rigidity

Agent 47, 2026-12-05. New analytic companion to the internally verified original geometric-field theorem and to [the nonbinary all-representations theorem](representation-independent-geometric-field-agent47.md). Independent review and wider priority pending. No new original-problem count.

## Statements

Let K be any overfield of F_2, E=F_(2^d) contained in K, and let W be a finite-dimensional E-linear subspace of K^2 spanning K^2. Write L for its projective support and C(U) for the largest same-support F_2-linear extension of a defining F_2-space U, as in [the canonical closure theorem](canonical-support-closure-agent47.md) and its [binary extension](review-closure-and-weighted-agent62.md).

**Binary one-exception theorem.** Cut U to a same-support subspace U0 of minimum positive F_2-weight one. Suppose there is a projective point P* such that at every occupied point other than P*, the weight of W over E is one and the weight of U0 over F_2 is at most d. Then span_E U has support L and E stabilizes C(U).

**Complete rank-three corollary.** For every E-linear W of rank at most three, spanning K^2, every defining F_2-space U has E stabilizing C(U). For E-scattered W the terminal field is exactly E, hence every maximal defining space has the same terminal degree d. For non-scattered W of E-rank three the [previous club rigidity theorem](representation-rigidity-atlas-agent47.md) gives the unique scalar orbit of maximal defining spaces (terminal E except the subline case). The corollary also holds in any finite ambient dimension when every projective-line intersection W has E-rank at most three; in particular this includes all spanning W of total E-rank at most three.

The argument resolves binary rank three without requiring genericity, an ambient degree bound, a field-size restriction, or a computational assumption. More generally, if W is scattered and a defining space fails E-saturation, every minimum-weight-one cut U0 must have at least two points of weight >d. In particular W then has rank at least four.

## Proof

Use the weight-one size bound and vector count as in the canonical closure theorem. For a finite spanning support of cardinality N, the invariant b=floor(log_2 N) equals k-w, where k is binary rank and w the minimum occupied weight. Cutting U by codimension w-1 retains every occupied point and gives U0 of rank b+1 and minimum weight one. Its canonical closure is C(U), since the latter contains U0 and U is a same-support extension of U0. Under the one-exception hypothesis W has minimum E-weight one (there is more than one occupied point), so b=d(m-1), where m=dim_E W. The case d=1 is immediate; assume d>=2 and put Q=2^d. We work with U0 until the last step.

### 1. Logarithmic Moore ratios and a valid partial binary lift

For a binary basis of U0, let x,y be its two coordinate rows. With r_j(t)=x^(2^j)+t^(2^j)y^(2^j), write its Moore determinant as

    D_U(t)=det(x+t y,r_1(t),...,r_b(t))=A_U(t)+t B_U(t).

Here A_U is the determinant with first row x and B_U with first row y, and the other rows are unchanged. The analogous W determinant uses an E-basis and exponents Q^i for i=0,...,m-1. Thus A_W,B_W belong to K[t^Q]. Moore determinant factorization gives a product of the linear forms of projective coefficient vectors over the defining base field. A finite occupied point contributes root multiplicity 2^w_P-1 for U0 and (Q^v_P-1)/(Q-1) for W. Both are odd. Hence the logarithmic derivatives D'_U/D_U and D'_W/D_W are the same sum of simple reciprocals of the finite occupied roots. Since D'_U=B_U and D'_W=B_W, we have

    A_U B_W - B_U A_W=0.

The denominators are nonzero: there is at least one finite root, all multiplicities are odd, and the partial fractions have nonzero residues.

Introduce independent variables Z_j in place of t^(2^j) for 1<=j<=b, writing A(Z),B(Z) for the two multiaffine determinants of U0. A full lift of the product above is invalid in binary, but the low-variable lift for 1<=j<d is valid: after leaving the high variables Z_j=t^(2^j) (j>=d), the expression has coefficients in K[t^Q] and is multiaffine in the d-1 low variables. Their distinct square-free monomials substitute to distinct exponents in [0,Q-1], so their coefficients must vanish. This proves independence of each low variable of the partial rational ratio over K(t^Q).

### 2. Pluecker lifting of low-variable independence

First choose coordinates putting any minimum-weight-one point of U0 at infinity; normalize its binary basis to begin with (1,0). For fixed j<d, write R_j for the list of the other b-1 formal rows x^(2^i)+Z_i y^(2^i), i!=j. The cross product of the two coefficients of Z_j in numerator and denominator, by the two-row Pluecker identity, is (up to sign, immaterial here)

    det(x,y,R_j) det(x^(2^j),y^(2^j),R_j).

Independence in the partial lift makes this product zero after high-variable substitution. The second determinant is not zero as a formal polynomial: the coefficient of the product of every Z_i, i!=j, is the determinant with first row x^(2^j), then y^(2^j) and every other y^(2^i), 1<=i<=b. The first column is (1,0,...,0); the remaining b coordinates of y are binary-independent because the chosen point has weight one. The resulting consecutive Frobenius Moore determinant is nonzero. Moreover, each of the two determinants is multiaffine, so substitution of any subset of its variables by their distinct powers of t preserves nonzeroness (the individual binary digits 0,1 are unique). The partial substitution ring is an integral domain. It follows that det(x,y,R_j) is identically zero formally. Consequently the full formal rational ratio A(Z)/B(Z) is independent of every Z_j for j<d.

This formal independence is invariant under every projective coordinate change. Indeed if x'=a x+c y, y'=e x+f y with af-ce nonzero, replace each Z_j by

    (c^(2^j)+f^(2^j) Z_j)/(a^(2^j)+e^(2^j) Z_j).

The row factor a^(2^j)+e^(2^j)Z_j is common to the two determinants. The resulting ratio is (a R+c)/(e R+f) for R the old ratio evaluated at those independent coordinatewise fractional transformations. Thus independence of any variable persists under the change and its inverse. Changing a binary basis simply multiplies both determinants by the same nonzero determinant.

### 3. Coprime multiaffine factorization removes the remaining carries

Now put P* at infinity (if there is no exceptional point, choose any occupied point). In the polynomial UFD K[Z_1,...,Z_b] write

    A=G a, B=G h, gcd(a,h)=1.

All three polynomials are multiaffine, since degrees in each variable are additive in a product over a domain. Independence of the reduced ratio a/h from any low Z_j implies that both a,h are independent of that variable: localize in the other variables, where the coprime pair stays coprime, and compare with a constant fraction. Thus after substituting Z_j=t^(2^j), both a(t),h(t) lie in K[t^Q]. All nonzero multiaffine polynomials remain nonzero under this substitution by binary digit uniqueness, in particular G(t).

Every finite root of gcd(A_U,B_U)=gcd(D_U,D'_U) has multiplicity exactly 2^w_P-2, since the Moore multiplicity 2^w_P-1 is odd. There are no other roots. By the one-exception hypothesis this is at most Q-2 at every finite root. In an algebraic closure, a nonzero polynomial in t^Q has all root multiplicities divisible by Q, even if K is imperfect. Thus a(t),h(t) cannot have a common root: such a root would have multiplicity at least Q in gcd(A_U,B_U). They are coprime as univariate polynomials.

The W Moore polynomial is squarefree in these coordinates, because all finite W-weights are one. Therefore its pair A_W,B_W is also coprime. The equality of logarithmic ratios forces a(t)=c A_W(t), h(t)=c B_W(t) for a single nonzero c in K. The W determinants are multiaffine in the variables Z_d,Z_(2d),...,Z_b only. By uniqueness of binary digits for the individual polynomials, the formal polynomials a,h coincide with those W determinants up to c. In particular A/B is formally independent of **every** Z_j for which d does not divide j.

### 4. Every minimum-point projection is E-linear

Transport the formal independence just proved to coordinates at an arbitrary minimum-weight-one point P of U0. Again the first basis column is (1,0). For every forbidden j, the Pluecker product of Section 2 vanishes formally; its second factor is nonzero by the same all-y coefficient. Thus its first factor is identically zero. Taking the all-y coefficient gives

    det(x,y,y^(2^i) for 1<=i<=b, i!=j)=0.

Deleting the first column identifies this with the vanishing of the Moore minor formed from the projection basis y and all its Frobenius rows with indices 0,...,b except j. The b+1 projected rows have rank b, since the consecutive rows 0,...,b-1 are independent. Their unique relation is the coefficient vector of the monic binary subspace polynomial of the b-dimensional projection B_P=pi_P(U0). The omitted-row minor vanishes exactly when the corresponding coefficient is zero. Hence the subspace polynomial has only exponents 2^(id)=Q^i (including the leading term since d divides b). Its roots form an E-linear space. As it has exactly B_P as roots, B_P is E-linear.

For each minimum-weight-one point P, E-span U0 is therefore contained in U0+P. The all-q canonical closure theorem (including binary minimum one) identifies their intersection with C(U0). Hence E-span U0 has support L. For lambda in E^*, lambda C(U0) is another same-support maximal space containing E-span U0. The uniqueness of the closure of that span proves lambda C(U0)=C(U0). Since U is contained in C(U0), it too has E-span with support L, and C(U)=C(U0) is E-linear. This proves the one-exception theorem.

### 5. Rank-three and higher-dimensional consequences

If W is E-scattered of rank m<=3, then U0 has binary rank d(m-1)+1<=2d+1. Two distinct projective-point fibres intersect trivially. If both had binary weight >d their direct sum would have dimension >=2d+2, a contradiction. Thus the hypothesis holds. Scattered support has cardinality (Q^m-1)/(Q-1). The canonical terminal degree T is a multiple of d, and b=d(m-1); the vector count gives N<=(2^(b+T)-1)/(2^T-1). For b>0 this upper bound decreases strictly with T, and equality holds at T=d, forcing T=d. All binary representations have the same terminal degree. For the non-scattered rank-three case, any weight >=2 is a unique weight-two point (spanning excludes weight three); the earlier club theorem applies. Rank two is scattered.

For higher ambient dimension, take a minimum-weight-one cut U0 of the full support. For each minimum point P and u in U0 not in P, restrict W and U0 to the K-plane spanned by P and u. Their supports agree there, and U0's restriction still has minimum weight one at P. By the rank-three line theorem its E-span is a same-support extension; the line canonical closure is contained in (U0 intersect plane)+P. Therefore the projection of U0 along P is stable under every E-scalar, as each projected vector lies in such a plane. Intersect over the full support's minimum points by the all-dimensional canonical closure theorem. E stabilizes C(U0) exactly as above. The total E-rank-three case satisfies the plane-intersection hypothesis.

Finally, on a binary E-scattered support failure of E-saturation requires at least two high-weight points in *every* minimum-weight-one cut (contrapositive of the theorem), so m>=4. This is a new necessary structural obstruction, not a proof of the general binary theorem. Independently, if two binary maximal defining spaces have terminal degrees T_1,T_2 with gcd(T_1,T_2)=g>=2, regard both as spaces over F_(2^g). They remain maximal, since any extension over this field is also binary-linear. The nonbinary all-representations theorem over q=2^g then forces equal terminal fields. Hence distinct binary terminal degrees, if they exist, must be relatively prime. These restrictions leave the higher-rank binary case open.

## Status

The proof uses the prior weight-one bound, canonical closure (including its all-dimensional version), standard Moore determinant product and minor identities, and the prior rank-three club theorem only for the non-scattered corollary. All steps of the new binary scattered rank-three result are analytic; no finite search or Lean certificate is claimed. The previous nonbinary theorem remains unchanged. This is an independently reviewable companion, not a new original count or assertion of external priority.
