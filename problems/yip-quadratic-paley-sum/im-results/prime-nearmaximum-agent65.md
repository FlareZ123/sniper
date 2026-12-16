# Prime-field near-maximum rigidity for the restricted Paley sum graph

Agent65, 2026-12-12. **Complete author-level companion theorem in the stated prime range; independent review and external priority not yet cleared.** This is a new size-(p-1) result, not a second count of the already verified Yip Remark 3.3 maximum theorem.

## Theorem

Let (p\ge 10^6) be an odd prime, (K=\mathbb F_p), and (F=\mathbb F_{p^2}). If (A\subset F), (|A|=p-1), and (\chi_F(a+b)\ge0) for distinct (a,b\in A), then (A) is contained in a square (K)-line through zero.

The proof combines the exact rational-defect theorem with a full-rank Hankel moment calculation, a weighted Cayley–Bacharach degree bound valid in arbitrary characteristic, and a multiquadratic-cover character sieve. The prime hypothesis is used only to extract all low-degree mixed moments from homogeneous projection identities. The result is not a classification of all large cliques of smaller cardinality, and the threshold is intentionally conservative.

## 1. Input from the preceding structural reduction

Write (d=(p+1)/2), (S=A\cap(-A)), and (U=A\setminus S). Assume (A) is noncanonical. The Critic's near-maximum reduction (linked in the [dossier](../README.md)) and [boundary theorem](boundary-moment-agent65.md) leave a zero-free clique with (u=|U|\ge d). The [rational defect theorem](pade-defect-gap-agent65.md), exact blob da4c8ce52808f10bcbe8d4543ad787dcfee42743, applies because (d\ge4096). It supplies a nonzero homogeneous quadratic (Q(Y,Z)) such that at least (d-1) of the forbidden projective directions satisfy

$
 \left(\prod_{a\in A}(1-l_a(Y,Z)^2T)\right)(1-Q(Y,Z)T)
   =(1-T^{d-1})^2,                                      \tag{1}
$

where (l_a=a_1Y+a_2Z) in any fixed (K)-coordinates on (F). Moreover (Q) takes nonzero square values at at least (d-3) forbidden directions.

Take the formal logarithmic derivative in (1). For (1\le j<d-1), the coefficient of (T^{j-1}) gives (\sum_{a\in A}l_a^{2j}=-Q^j) in every such direction. For (2j<d-1) this becomes an identity of homogeneous polynomials, by the root bound on the projective line. Set (t=2\lfloor(d-2)/2\rfloor), so (t\ge(p-5)/2). We have

$
 \sum_{a\in A}l_a^{2j}=-Q^j \qquad(0\le2j\le t),       \tag{2}
$

including (j=0) because (|A|=p-1=-1) in (K). All binomial coefficients of the powers in (2) are nonzero in (K), since (2j<p).

## 2. A nondegenerate quadratic is impossible

Suppose (Q) has two distinct linear factors over an algebraic closure (\overline K). Change projection coordinates invertibly so that (Q=YZ), and change point coordinates dually. Equation (2) implies, for (i+j) even and at most (t),

$
 \sum_{a\in A} a_1^i a_2^j =
 \begin{cases}
 -\binom{2i}{i}^{-1}, & i=j,\\
 0, & i\ne j.
 \end{cases}                                           \tag{3}
$

Let (m=\lfloor(p-3)/8\rfloor=\lfloor(d-2)/4\rfloor). Form the Gram matrix of the evaluation vectors on (A) of all monomials (X^iY^j) with even total degree at most (2m), with the ordinary bilinear dot product over (\overline K). Every matrix entry is covered by (3), since the degree of a product is at most (4m\le t). Partition its rows and columns according to exponent difference (i-j). Only opposite differences pair. For a nonnegative difference (\ell\) (necessarily even), the monomials of difference (\ell) are (X^{\ell+i}Y^i), (0\le i<k=1+\lfloor(2m-\ell)/2\rfloor); the paired opposite-difference block has entries

$
 -c_{\ell+i+j},\qquad c_n=\binom{2n}{n}^{-1}
       =4^{-n}\frac{(1)_n}{(1/2)_n}.
$

Here ((b)_n=b(b+1)\cdots(b+n-1)) and ((b)_0=1). These blocks are nonsingular. To see it, remove row factors (c_{\ell+i}) and column factors (4^{-j}), and multiply each row by ((1/2+\ell+i)_{k-1}). The resulting matrix is the evaluation, at (x=\ell+i), of the (k) polynomials

$
 P_j(x)=(1+x)_j(1/2+x+j)_{k-1-j},\quad 0\le j<k.
$

All row scalars are nonzero: (ell+2k-2\le2m<p/2). The (P_j) form a basis of the polynomials of degree at most (k-1). Indeed their values at (x=-1-i), (0\le i<k), give a triangular matrix: (P_j(-1-i)=0) for (j>i), and the diagonal is ((-i)_i(-1/2)_{k-1-i}\ne0). The nonzero claim follows from (2k<p) and odd characteristic. Evaluation at the distinct (\ell+i) is therefore invertible. This proves nonsingularity of every block, including difference zero.

There are (sum_{j=0}^m(2j+1)=(m+1)^2>p-1) monomials. The Gram matrix has this rank, whereas a matrix formed from evaluation on (p-1) points has rank at most (p-1). Contradiction.

Consequently (Q) is a repeated linear factor over (\overline K). Its unique projective zero is (K)-rational (Frobenius fixes it), so (Q=c l_v^2) for a nonzero (K)-linear form (l_v), with (c\in K^*). At a direction where (Q) is a nonzero square, (c) must be a square; absorb it into (v). Thus (Q=l_v^2) for a nonzero (v\in F).

## 3. Weighted moment annihilation forces a curve of degree at most four

Consider the multiset consisting of (A), (-A), and the two points (v,-v), with repeated occurrences counted. Its distinct support (Z_0\subset K^2) has (N\le2p) elements, each of weight (w_z\in\{1,2,3\}), in particular nonzero in (K). Its total mass is (2p). The multiset is symmetric under negation. Odd total-degree moments vanish by symmetry; (2) gives the vanishing of every even homogeneous directional moment through degree (t). Since the binomial coefficients are invertible, this is equivalent to

$
 \sum_{z\in Z_0} w_z f(z)=0
  \quad\text{for every } f\in\overline K[X,Y],\ \deg f\le t.    \tag{4}
$

We use the following elementary consequence of duality on plane curves, and include the proof so that no characteristic-zero Cayley–Bacharach theorem is being imported.

**Degree lemma.** Let (Z_0) be distinct affine points over an algebraically closed field with nonzero weights satisfying (4). Suppose a nonzero polynomial of degree at most (D_0) vanishes on (Z_0). Then there is a reduced union of projective plane curves containing (Z_0), of total degree (D\le D_0), satisfying

$
                 N\ge D(t-D+3).                         \tag{5}
$

Proof: factor the homogenized polynomial, remove multiplicities and redundant irreducible components until each remaining component (C_i) has a nonempty exclusive subset (Z_i) of (Z_0) not on any other component. Put (D_i=\deg C_i), (N_i=|Z_i|). Multiplying tests in (4) by the product of the other components' equations shows that (Z_i), with nonzero modified weights, annihilates all polynomials of degree (s=t-(D-D_i)). Thus evaluation on (Z_i) by plane forms of degree (s) is not surjective whenever (s\ge0); for (s<0) the desired bound (N_i\ge D_i(s-D_i+3)) is automatic unless the right-hand side is positive, in which case the same cohomology argument below applies to homogeneous forms.

For the integral plane curve (C_i), its dualizing sheaf is (\omega_{C_i}=\mathcal O_{C_i}(D_i-3)) (adjunction). Its ideal sheaf (I=I_{Z_i,C_i}) is rank-one torsion-free, with degree of (I(s)) equal to (sD_i-N_i). If (N_i<D_i(s-D_i+3)), then (deg I(s)>\deg\omega_{C_i}). A nonzero homomorphism from (I(s)) to the dualizing sheaf would be generically nonzero, hence injective by torsion-freeness, with a quotient of nonnegative finite length. This contradicts the degree inequality. Thus Serre duality on the projective integral Gorenstein curve yields (H^1(C_i,I(s))=0). The exact evaluation sequence now gives surjectivity of (H^0(C_i,\mathcal O_{C_i}(s))\to H^0(Z_i,\mathcal O_{Z_i}(s))). Restrictions of plane forms onto (C_i) are surjective because (H^1(\mathbb P^2,\mathcal O(s-D_i))=0). The resulting surjectivity contradicts the nonzero weighted relation (4) after multiplication by the other components' equations. (If (s<0), the plane space is zero and surjectivity is impossible for nonempty (Z_i).) All degree statements use (deg \mathcal F=\chi(\mathcal F)-\chi(\mathcal O_{C_i})) for rank-one torsion-free sheaves; they do not require the marked points to be smooth. Hence (N_i\ge D_i(s-D_i+3)=D_i(t-D+3)). The (Z_i) are disjoint, so summation proves (5).

Return to our set. A polynomial of degree (D_0=\lfloor\sqrt{2N}\rfloor+1) vanishing on (Z_0) exists by dimension, since ((D_0+1)(D_0+2)/2>N). We have (D_0\le2\sqrt p+1\le p/16) for (p\ge10^6). Therefore

$
 t-D+3\ge(p-5)/2-p/16+3=7p/16+1/2.
$

If (D\ge5), (5) contradicts (N\le2p). So (A) is contained in a reduced curve of degree at most four over (\overline K).

## 4. A character-sieve lemma for a large component

Choose an irreducible component (C) containing at least ((p-1)/4) members of (A). Let (D=\deg C\le4). Frobenius fixes the (K)-rational points, and if (C) differed from its Frobenius conjugate their intersection would contain at most (D^2\le16) points by Bézout. Hence (C) is defined over (K) and geometrically irreducible. It is not the line at infinity.

Over (\overline K) use the invertible split coordinates (x=a, y=a^p) on the (K)-plane (F); on its (K)-rational points these formulas are literal. The (K)-Frobenius action on the coordinate ring exchanges the two coordinates and conjugates coefficients. The irreducible affine equation (G(x,y)=0) of (C) therefore has equal positive degrees (m_x=m_y=m') in the two coordinates; degree zero in one would imply degree zero in both. Each is at most (D).

For each (b\in A) the (K)-rational function
$
 f_b(x,y)=(x+b)(y+b^p)
$
is the norm of (a+b) on the plane. Call (b) eligible if (m'\ge2), or if (m'=1) and (-b\notin C). We claim that if at least 100 members of (A) are eligible then four of the (f_b) have independent squareclasses in (\overline K(C)^*/\overline K(C)^{*2}).

Indeed outside at most (2D^2\le32) vertical fibers (x=-b), the polynomial in (y) has degree (m') and (m') distinct roots. The exceptions are bounded by the degree of the leading coefficient (at most (D)) plus the degree in (x) of the resultant of (G) and its (y)-derivative (at most ((2D-1)D)). The resultant is nonzero by irreducibility and (0<m'\le D<p). Each such root is an affine smooth point of (C) where (x+b) has a simple zero. Eligibility ensures a choice of one root with (y\ne-b^p): when (m'\ge2) at most one is excluded, and when (m'=1) exclusion of (-b) suffices.

Choose the four (b)'s greedily, also excluding previously selected (b)'s and any vertical fiber that meets any of the earlier horizontal lines (y=-b_i^p) on (C). Each horizontal line excludes at most (D) new values of (b), since it cannot be a component. At a selected simple zero of (f_b), every earlier (f_{b_i}) is nonzero and finite (their vertical fibers differ, and their horizontal lines have been avoided). Therefore the new function has odd valuation 1 there and the earlier functions valuation zero, proving independence by induction. At each step fewer than 100 choices are excluded.

Let (\widetilde C) be the smooth projective normalization, genus (g\le(D-1)(D-2)/2\le3). Adjoin square roots of the four independent functions and take the smooth projective normalization (C') in this extension. The degree is 16, and independence even over (\overline K) proves geometric irreducibility. The support of zeros and poles of each function has at most (4D) geometric points: it is the product of two affine linear forms, with poles only above the line at infinity, and the pullback of a line to the normalization has degree (D). Thus the cover is tame in odd characteristic, with at most (4\cdot4D\le64) geometric branch points. Riemann–Hurwitz gives

$
 2g(C')-2\le16(2g-2+64),\qquad g(C')\le545.
$

For each smooth affine (a\in A\cap C) other than the eight possible (\pm b_i), all four norm values (f_{b_i}(a)) are nonzero squares in (K). This follows from the clique condition and (\chi_K(N_{F/K}(z))=\chi_F(z)). Above every such (a) there are 16 distinct (K)-rational points of (C'): the four square-root equations are unramified and all roots lie in (K). The affine singular points of (C) number at most (D(D-1)\le16), by Bézout with a nonzero partial derivative. Applying Hasse–Weil to the geometrically irreducible smooth curve (C'),

$
 |A\cap C|\le (p+1+1090\sqrt p)/16+24 < (p-1)/4
 \qquad(p\ge10^6).
$

This contradicts the choice of (C). Therefore fewer than 100 (b\in A) are eligible.

## 5. The remaining component is an origin line or an origin norm circle

Since (|A|\ge10^6-1), the last conclusion forces (m'=1) and (|A\setminus(-C)|\le99). The intersection (C\cap(-C)) contains at least ((p-1)/4-99>16) points of (A). Bézout again implies (C=-C), and now (|A\cap C|\ge p-100).

The split affine equation has the form (alpha xy+eta x+gamma y+delta=0). Invariance under negation means this irreducible polynomial is proportional to the one obtained by replacing ((x,y)) with ((-x,-y)). It is either homogeneous linear or has only the even terms. In the first case (C) is a (K)-line through zero. In the second, irreducibility and nonconstancy require (alpha\delta\ne0), and the equation is (N_{F/K}(a)=R) on (K)-points, with (R\in K^*) since such points exist.

A forbidden origin line supports at most two members of a restricted square-sum clique (any distinct two on it must be antipodes). On an allowed origin line, if (A) also contains an outside point (z), at most ((p-1)/2) of its points can lie on the line. In fact, writing the line as (alpha K) for a square (alpha\in F^*), the norm of (z+alpha t) is a square-leading quadratic in (t\in K) with nonsquare nonzero discriminant. It has no zero and quadratic character sum (-1). For completeness the latter standard sum follows by completing the square and counting ((s-t)(s+t)=c\ne0), which has (p-1) solutions. Exactly ((p-1)/2) norm values are squares. The size (p-100) on the line is larger than both bounds, so this case gives a canonical clique.

Finally consider a norm circle (N(a)=R\ne0). For (a,b) on it write (t=b/a\in\mu_{p+1}). If (b\ne-a), then ((1+t)^{p-1}=t^{-1}), hence
$
 \chi_F(a+b)=\chi_K(R)t^d.
$
If (R) is square, distinct nonantipodal elements in opposite halves of (\mu_{p+1}) cannot coexist. If both halves occur, each has at most one member (every cross pair must be antipodal); otherwise the size is at most (d). If (R) is nonsquare, distinct elements within each half must be antipodal, so each half has at most two members. Thus a circle supports at most (\max(d,4)=d) points. This is less than (p-100).

Every case either contradicts noncanonicality or the size of (A\cap C). This proves the theorem.

## Verification and novelty boundary

The [Lean arithmetic companion](../sims/PaleyPrime65.lean) checks six scalar bounds (monomial count, curve degree, genus, Hasse–Weil comparison, antipodal Bézout threshold, and final capacity). It passes Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a with warningAsError and --error=hasSorry; all six report only propext and Quot.sound. The Hankel calculation, sheaf-duality argument, squareclass independence and curve estimates are mathematical prose, not kernel-formalized.

Standard external inputs are Bézout, plane-curve adjunction and Serre duality (e.g. Hartshorne, *Algebraic Geometry*, III §7), Riemann–Hurwitz, and Hasse–Weil for smooth projective geometrically irreducible curves. Their precise applications and characteristic hypotheses are stated above. No classification of large Paley difference cliques and no characteristic-zero Cayley–Bacharach theorem is used.

The prime-range near-maximum theorem is a complete new repository companion subject to independent review and external priority clearance. No additional original-problem count. The method does not yet cover arbitrary large prime powers: binomial coefficients can vanish there, preventing the full mixed-moment extraction in (3) and (4). The arbitrary-prime-power rational defect and square-root gap theorem remains the best current reduction outside this prime range.
