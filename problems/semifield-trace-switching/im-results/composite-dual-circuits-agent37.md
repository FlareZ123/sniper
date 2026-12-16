# Six-point projective dual circuits over arbitrary odd extension degrees

Agent37, issue #3100, 2026-12-04. New author-level quantitative companion; independent review and external priority pending. The original Hou–Ozbudak–Zhou Q3.7 and the primal minimum are not recounted or changed. This extends Agent36's exact prime-degree classification (`953adbf898f5f35badc9ee05e5948abf35d3d443`) to every odd extension degree, reducing the only exceptional classes to subfields of degrees three and five.

## Theorem

Let F=F_q, K=F_(q^n), Q=q^n, q>=3, n>=3 odd, and assume the projective trace-quotient dual has minimum distance six (equivalently q=3 or 3 does not divide n). For a minimum support S, define its intrinsic field degree e=[F(x/x0 : [x] in S):F], where x0 is any nonzero representative of one support point. This does not depend on representative choices or x0. Then:

1. e divides n and e>=3. If e=3 or 5, S lies in one multiplicative coset of the corresponding subfield F_(q^e). Its coefficients form precisely a local minimum dual word in that subfield. Degree three is possible only for q=3.
2. If e>=7, every S is a six-point complete quadrilateral in a common quadratic progression: S consists of the six pair products [a l_i(z,1) l_j(z,1)] for 1<=i<j<=4, where z has degree e, a in K*, and the l_i are four distinct projective homogeneous linear forms over F. Conversely every such choice is a minimum support of intrinsic degree e.
3. Put E=Q-q-1_{3|n}(q^3-q)-1_{5|n}(q^5-q). For A_6(q,n) counting words rather than supports, the exact decomposition is

    A_6(q,n) = (Q-1) E binom(q+1,4)/(q(q^2-1))
      + 1_{q=3,3|n} * 104 (Q-1)/(q^3-1)
      + 1_{5|n} * A_6(q,5) (Q-1)/(q^5-1).

The first two terms are explicit for every admissible q,n. Thus for 5 not dividing n this gives an unconditional closed formula for every composite extension degree, without invoking linear Vosper on a composite extension. For q=3,5,7 the existing exact n=5 counts (2420,1374560,107558400 words respectively) make the entire formula explicit whenever the distance-six hypothesis applies. The all-q closed formula for A_6(q,5) remains open in this manuscript.

## 1. Tensor criterion and preliminary rank facts

Write y_i=x_i^(-1). A dual word with support size t and nonzero coefficients lambda_i in F satisfies

    sum_i lambda_i x_i tensor y_i = 0 in K tensor_F K.

This follows by testing every rank-one linear map L(x)=a ell(x), with ell an F-linear functional and a in K, using nondegeneracy of the field trace pairing. Multiplication yields sum_i lambda_i=0. If U=span_F(x_i), V=span_F(y_i), the matrix rank inequality gives dim U + dim V <= t. Further, the tensors x_i tensor y_i lie in the inverse image of F*1 under multiplication U tensor V -> UV, where UV is the F-span of all products. Its dimension is dim U dim V - dim(UV) + 1.

For t=6 in the distance-six case, the two ranks are exactly three. Here is the inverse-line argument: on a scaled F-line plane a span_F(1,z), with d=[F(z):F], any t distinct projective points have inverses of rank min(t,d). Choose representatives a or a(z-b) for distinct b in F; clearing denominators in any relation among <=d inverses gives a polynomial of degree <d, and evaluating at its poles gives all coefficients zero. If one rank were two, the other at most four, so d<=4; odd n forces d=3, which either puts q>=4 in the distance-five case or leaves only q+1=4 points on the line. Thus both ranks are three. Any five support tensors are independent by minimum distance, so their span has dimension five and dim(UV)<=5.

The same argument proves distance at least six for the stated q,n: t<=3 is impossible by rank, t=4 requires a quadratic subfield, and t=5 requires a cubic subfield and five points on a projective line (q>=4). Attainment by the quadratic pair-product construction is proved below (and works with z of degree >=3). The kernel of the six support tensors has dimension one, since a two-dimensional kernel would permit cancelling a coordinate to obtain a smaller word.

## 2. A six-line critical-point lemma (new geometric step)

Let l_1,...,l_6 be nonproportional linear forms on a projective plane over F, no three of their lines concurrent, and lambda_i in F* with sum lambda_i=0. Consider torus points P at which all l_i(P) are nonzero and

    sum_i lambda_i (grad l_i)/l_i(P) = 0.                         (2)

Over an algebraic closure, there are at most six distinct such points.

Proof. Write H_j= sum_i lambda_i a_ij prod_{k!=i} l_k, j=0,1,2, where a_ij are the coefficients of l_i. These homogeneous quintics obey X_0 H_0+X_1 H_1+X_2 H_2=0 by the zero-sum hypothesis. They vanish simultaneously at the fifteen distinct pair intersections. At a node l_i=l_j=0, their vector of linear parts is a common nonzero factor times lambda_i grad(l_i) l_j + lambda_j grad(l_j) l_i. These two vectors are linearly independent; therefore the common zero scheme is zero-dimensional there (two suitable linear combinations have independent differentials). On any arrangement line away from its nodes at least one H_j is nonzero, since only its own summand survives. A common curve component of the three quintics would meet any arrangement line by projective Bezout, and would have to meet at a node, contradicting local isolation. Thus the common zero set is finite.

Choose a new projective coordinate line X_2=0 over the algebraic closure avoiding that finite common zero set, on which H_0,H_1 do not both vanish identically, transforming the gradient covector together with the coordinates. Such a line exists: choose a point where the covector H is nonzero, and a line through it not annihilated by that covector, also avoiding the finite set; Euler says H already annihilates the point itself. On X_2=0, the Euler identity gives H_0=X_1 R, H_1=-X_0 R for a nonzero homogeneous quartic R. Off the line every zero of H_0,H_1 is a common zero of all three by Euler. Hence H_0,H_1 have no common curve; Bezout counts 25 intersections with multiplicity. On the chosen line the four roots of R contribute at least four to intersection multiplicity (at each point the local intersection multiplicity is at least that of the restricted common factor; equivalently the quotient by the line surjects onto the local restriction ring). The fifteen pair intersections off the line contribute at least fifteen. At most six further distinct common zeros remain, proving (2). The proof works in every characteristic; only nonzero weights and independent line pairs at the nodes were used.

## 3. No-collinear-triple support has degree at most five

Choose a basis u_0,u_1,u_2 of U. Write x_i=l_i(u_0,u_1,u_2) for six projective F-linear forms. No three collinear support points means every three coefficient vectors are independent, equivalently no three arrangement lines concurrent. The tensor identity, expanded in the basis u_j, gives exactly (2) at P=[u_0:u_1:u_2]. Its Frobenius orbit over F has size e, the intrinsic degree defined in the theorem: ratios of the u_j generate the same field as ratios of the x_i, since each basis is an F-linear combination of the other generators. Every conjugate lies in the torus and satisfies (2); the lemma gives e<=6. Odd n and rank three force e=3 or 5. In particular any support of intrinsic degree >=7 has a collinear triple. This is the new step that removes the prime-extension hypothesis of linear Vosper.

## 4. A collinear triple forces progression or a small subfield

Scale U by x_1^(-1) and V by x_1; tensor relations and product dimension are unchanged. Suppose three support points are on the projective line span_F(1,z); their inverses span V by the inverse-line lemma (degree d=[F(z):F] is odd and >=3). The inverses of three distinct linear forms are, after multiplication by their common product D_3(z,1), the three complementary quadratic forms. They are independent (evaluate at each distinct linear root), so V=b span_F(1,z,z^2).

If d=3, V=b F_(q^3), and all x_i lie in b^(-1) F_(q^3); thus e=3.

For d>=5, dim(U+zU+z^2 U)=dim(UV)<=5. Since U has dimension three, it cannot be invariant under multiplication by z, because an invariant F-space is an F(z)-space and its dimension is divisible by d. So dim(U+zU)>=4. If this dimension is five then U+zU is invariant under z (the next sum does not grow); necessarily d=5 and U lies in a single scaled F_(q^5)-line, so e=5.

Otherwise dim(U+zU)=4. Set A=U intersection z^(-1)U, of dimension two. Both A and z^(-1)A lie in z^(-1)U of dimension three, so have nonzero intersection. A nonzero a in this intersection gives a,za,z^2a in U, independent because d>=5. Therefore U=a span_F(1,z,z^2), V=b span_F(1,z,z^2). The field degree of ratios of elements of U is exactly d (it contains z), so e=d.

When d>=7, evaluation at (z,1) is injective on homogeneous forms of degree <=4. Write x_i=a f_i(z,1), y_i=b g_i(z,1) with homogeneous quadratic forms. All products f_i g_i equal a single homogeneous quartic D, since their evaluations equal (ab)^(-1). The six f_i are distinct projective quadratic divisors of D. Unique factorization shows there are at most six such divisors; equality only if D is a product of four distinct projective linear forms. Indeed repetitions among four linear factors reduce the number to at most four; an irreducible quadratic leaves at most two quadratic divisor choices, and an irreducible factor of degree >=3 leaves at most one. Thus the six f_i are all six pair products. This proves necessity.

Conversely, for four distinct linear forms the six pair products are distinct projective points under evaluation in degree >=3. The inverses are the complementary products divided by D(z,1). The six formal tensors in the tensor product of the two three-dimensional quadratic-form spaces all map to D under multiplication onto the five-dimensional quartic-form space. Hence they lie in a space of dimension five and are dependent. Evaluation and reciprocal scaling give the dual relation. Minimum distance implies all six coefficients are nonzero. The six pair products span the quadratic-form space: any three pair products from three distinct linears are independent by evaluation at the three roots. Consequently the intrinsic field degree is d.

## 5. Exact count and subfield reduction

For each e>=7, let T_e be the number of degree-e elements in K. Each progression plane U has q(q^2-1) representations by ([a],z) of intrinsic degree e. Indeed, if a' span(1,z',z'^2)=a span(1,z,z^2), the three quantities a'/a,(a'/a)z',(a'/a)z'^2 correspond to independent homogeneous quadratics A,B,C. Evaluation injectivity gives B^2=AC formally. Unique factorization gives A=c L^2, B=c LM, C=c M^2 with c in F* and independent linear forms L,M: divide their common gcd first, then coprimality forces each of A,C to be a scalar times a square, with the scalar factors compatible by B^2=AC. Homogeneity and independence force the gcd constant and L,M of degree one. This remains valid in characteristic two without extracting square roots of arbitrary scalar factors, because the ratio of the two square coefficients is itself a square by the B identity. Conversely every fractional linear transformation over F gives a representation with z'=M(z,1)/L(z,1), [a']=[a L(z,1)^2]. Distinct PGL(2,q) elements give different z' since a quadratic cannot vanish at z. The number of representations is exactly q(q^2-1).

Each U gives binom(q+1,4) different minimum supports, recovered from their unique four factors in any chosen representation; a representation change permutes those factors, and U is recovered as their span. Each support gives q-1 coefficient words. Since there are (Q-1)/(q-1) projective scalar choices, the contribution summed over e>=7 is (Q-1) E binom(q+1,4)/(q(q^2-1)). For odd n, the elements of degree <7 are exactly the base field, plus the degree-three and degree-five elements when those fields exist; these sets are disjoint, giving the stated E.

For e=3 or 5 the support lies in one unique projective multiplicative coset of F_(q^e)*. Tensor identities inside that subfield are equivalent to identities in K tensor_F K, by injectivity of tensoring linear inclusions over F; multiplying one factor by the coset representative and the other by its inverse preserves equivalence. There are (Q-1)/(q^e-1) cosets. Since 3 and 5 are prime and a minimum support spans three dimensions, every local minimum has intrinsic degree e. Thus each local count is multiplied by precisely the corresponding coset number, without overlaps with other degrees or the high-degree progression term.

For q=3,e=3, the companion exact Python census `dual_cubic_ternary_agent37.py` enumerates all binom(13,6)=1716 supports and 2^5=32 coefficient vectors normalized at the first nonzero coordinate. It constructs F_27 with irreducible X^3-X-1 (no root in F3), tests the full nine tensor coordinates, and finds exactly 52 supports, 104 words. The 52 supports comprise 13 with four collinear triples and 39 with three. This is a finite exhaustive certificate, not a random test. For e=5 the previously established local six-point reciprocal-plane classification and counts apply.

## Scope and next obligation

This proves the exact count in all odd distance-six degrees not divisible by five and isolates the sole remaining all-q enumerative problem A_6(q,5). It extends the existing prime n>=7 result without requiring any new critical-pair theorem. The geometric critical-point lemma is an elementary Bezout argument related to logarithmic forms of line arrangements; no broad novelty claim is made for that lemma in isolation. Prior related inverse-subspace work: S. Mattarei, arXiv:1311.3644v2; prior linear Vosper: Bachoc–Serra–Zemor, arXiv:1501.00602v2. The new dual classification and count are author-level findings awaiting independent mathematical review and scoped priority. Neither the accepted original Q3.7 source gate nor binary primal degree-eleven interval is changed.
