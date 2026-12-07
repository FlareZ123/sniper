# Local doubled-primary obstruction from odd-characteristic tangent transport

Agent15, 2026-12-07, issue #4159. Author-level partial theorem, independent review and external priority pending; no new original count. Uses the exact incidence and cyclic local transport of [A31](primary-head-all-fields-agent31.md) (blob 049d4da8a5fb2ef87ed4258bdb1f946b42c6fb16) and extends the primitive-cofactor argument of [A15](block-frobenius-primary-agent15.md) (blob f6b307930507cb37aa58e9b11eaeba4a4ac175aa). Unlike the earlier global cyclic theorem, the new obstruction acts on a proper invariant carrier and thus excludes noncyclic heads as well.

## Theorem

Let q=p^h be odd, n>=5, and T the normalized head of a square rank-two AU matrix representation. Let f be an irreducible factor of degree d>=3, with alpha a root in K=GF(q^d). Suppose T has an invariant cyclic subspace with minimal polynomial f^2. Define

    Delta={1/(a+alpha): a in F_q} subset K.

If (i) Delta spans K over F_p, and (ii) there are m_a in F_p with

    sum m_a/(a+alpha)=0,      sum m_a/(a+alpha)^2 != 0,

then such a representation is impossible. In particular these conditions hold uniformly whenever

* d<p, or d=p and h>=2;
* q+1>(3d-2)*sqrt(q).

Consequently, in these ranges every primary head of degree d>=3 must be semisimple, including heads with multiple Jordan blocks or arbitrarily high cyclic multiplicity. For the cyclic case this removes the earlier restriction e<q at those degrees, and for noncyclic heads it excludes all nonsemisimple cases there. This does not exclude semisimple composite heads, all small-characteristic/high-degree heads, nonsquare widths, or the entire source problem.

## 1. Local coefficient field and unit permutations

Write F=GF(q), W=R=F[theta]=K[epsilon]/(epsilon^2) for the invariant cyclic carrier, r=2d, theta=alpha+epsilon (epsilon=theta-alpha). Use the A31 normal form: D(t):V*->Y, t in V=F^n, rank n-2 for t!=0; L_w={t:D(t)w=0} has dimension two for w!=0. The exact multiplicity of a head plane H is q^dim(H intersect TH)-1, also the number of nonzero y with span_F(y,Ty)=H. Any head plane meeting W nontrivially lies in W: a nonzero vector in it is (a+bT)y and each nonzero such operator and its inverse preserve W. Thus D(t)|W has rank r or r-2 for t!=0, and the number of nonzero t of rank r-2 is q^r-1. Restriction is an injective F-linear map of parameters.

For a unit x in R, let h([x]) be the unique projective parameter whose kernel is x^(-1)span_F(1,theta). Uniqueness follows because theta^2 is independent of 1,theta and the multiplicity is q-1. The unit parametrization is injective. For each unit w, L_w consists projectively of h([w^(-1)c]) with c in span_F(1,theta) nonzero. Let S be the span of unit parameters. Identify rows of D(t)|W with elements C_i(t) of R via the nondegenerate pairing ell(ab), where ell is coefficient of theta^(r-1).

By A31 Sections 1a-c, on nonzero unit parameters there are homogeneous commuting permutations P,Q, with Q(t)=t+P(t); if [t]=h([x]), P has projective multiplier theta and Q multiplier theta+1. For a q-power L>=r, C_i(P^L t)=theta^L C_i(t)=alpha^L C_i(t) for every row. The same result implies S is stable under coefficient-field multiplication, via the injective identification with its restricted maps. Denote the resulting scalar multiplication by lambda t, so C_i(lambda t)=lambda C_i(t) and h([lambda x])=[lambda t] for lambda in K*. P,Q are K-homogeneous by the uniqueness of the normalized representative P(t): its projective point and that of t+P(t) specify the representative uniquely. Hence P^L(t)=alpha^L t, and P^p(t)=alpha^p t as well. Indeed alpha^(-1)P has projective multiplier 1+epsilon/alpha of order p. Its p-th power sends t to k_t t with k_t in F*, and its L-th power is identity. Homogeneity gives k_t^(L/p)=1, hence k_t=1.

## 2. Odd-q tangent projectivity fixes every slope

This is where odd characteristic is essential. For each fixed x, the q+1 projective lines x c span_F(1,theta), indexed by c in PG(span_F(1,theta)), form a no-three-concurrent family with intersections [x c d] and missing point [x c^2]. Their images under h are likewise q+1 distinct no-three-concurrent lines in a plane, by A31 Section 1b. Apply the dual of Segre's theorem (B. Segre, Ovals in a finite projective plane, Canadian Journal of Mathematics 7 (1955), 414-416): for odd q a (q+1)-arc of PG(2,q) is a conic. The dual lines therefore are tangents to a nonsingular conic. The missing point on each tangent is its contact point. The correspondence between points on two tangents indexed by the same other tangent (using the contact point when the index coincides) is a projectivity. To see the latter explicitly, in dual coordinates the conic points are [u^2:uv:v^2]; for a fixed [s:t], the cross product of (s^2,st,t^2) and (u^2,uv,v^2) is (sv-tu)*(t v,-(s v+t u),s u) up to common sign, a linear vector in u,v after cancelling the nonzero determinant. The cancelled formula gives the contact point at the coincident index. This yields a projective line isomorphism for each fixed [s:t].

For a unit parameter t with label x, define the permutation pi_x of PG(1,F) by

    h([x(a+b theta)])=[A t+B P(t)],   [A:B]=pi_x([a:b]).

It fixes [1:0],[0:1],[1:1]. The preceding tangent projectivity sends h([x d]) to h([x c d]) for every linear factor d, and sends the three normalized points to the corresponding three normalized points on the second line. Thus pi_(xc)=pi_x. In particular these normalized permutations agree along all orbits of linear factors and scalar multiples (scalar homogeneity also applies).

For a fixed factor c=a+b theta, write L_c(t)=A t+B P(t) with a fixed normalized representative of pi_x([a:b]); the coefficients are constant along the orbit. Then P L_c=L_c P exactly. Indeed the images under P and the sum with L_c(t) are the projective points with labels x c theta and x c(1+theta), using pi_(x theta)=pi_x and pi_(x(1+theta))=pi_x. The sum of the proposed representatives is A Q(t)+B P(Q(t)), because P Q=Q P. Uniqueness of the normalized P then proves the assertion. This argument uses no additivity of P.

The L-th iterate of L_c is (A+B alpha^L)t by the binomial identity in characteristic p, applied to the sequence of P-iterates (commutation permits the binomial recursion). Its label is x c^L=x(a+b alpha^L). Coefficient-field homogeneity and injectivity of h imply that A+B alpha^L and a+b alpha^L are proportional over F. Since alpha^L has degree d, [A:B]=[a:b]. Therefore pi_x is identity, for every x. In particular the actual lifts a t+b P(t) of all linear factors commute with P. Scalar multiples and the cases a=0 or b=0 are included.

## 3. Second moments eliminate the higher nilpotent transport

For delta=(a+alpha)^(-1) define

    R_delta(t)=(a+alpha)^(-1)(a t+P(t))
              =t+delta(P(t)-alpha t).

These maps are homogeneous under K*, commute with P, and commute with one another: expanding either product via commutation with P gives t+(delta+gamma)(P-alpha)t+delta gamma(P^2-2 alpha P+alpha^2)t. Their projective multipliers are 1+delta epsilon. Their p-th powers are identity, using the binomial recursion and P^p=alpha^p. In more detail, for any orbit of t let E shift the sequence v_j=P^j(t), and write Z=E-alpha. Commutation gives the sequence of R_delta(t) as (1+delta Z)v; applying these maps repeatedly is exactly polynomial multiplication on sequences. Also Z^p v=0. This argument does not assume that P is additive on arbitrary vectors.

Lift m_a in condition (ii) to integers between 0 and p-1. The product R_delta^m_a has trivial projective multiplier (epsilon^2=0 and the first moment is zero). Since the maps commute and have exponent p, the product has exponent p. Its scalar at each t is therefore in F* of order dividing p, hence it fixes t. The same holds on its entire P-orbit. We obtain

    (prod (1+delta Z)^m_a - 1)v=0.

The constant and linear coefficients vanish. The quadratic coefficient is ((sum m_a delta)^2-sum m_a delta^2)/2, nonzero by (ii) and odd characteristic. The polynomial is Z^2 B(Z) with B(0)!=0, so B is invertible modulo Z^p, giving Z^2 v=0. In particular every product of the R_delta acts on t by

    t+(sum m_a delta)(P(t)-alpha t).

By (i), every z in K is available. Put s=P(t)-alpha t. The vectors t,s are K-independent: if s were in Kt, the projective labels of R_delta(t) and a K-scalar multiple of t would agree, impossible for delta!=0 since 1+delta epsilon is not in K. The labels of all t+z s are x(1+z epsilon); allowing K scalars gives every unit label, since R* = K*(1+K epsilon). Thus S is exactly Kt+Ks, of dimension 2d over F. The unit parameters are precisely the vectors in this space with nonzero first K-coordinate.

## 4. All of the local span has low restriction rank

Consider D restricted to S times W. The maps C_i:S->R are K-linear for the coefficient-field actions. Stack the rows C_i(t) and theta C_i(t), identifying each via ell with its F-linear row on W; write M(t) for this stacked matrix, whose kernel is ker D(t)|W intersect theta^(-1)ker D(t)|W. On the unit chart [1:z], its rank is <=r-1. We claim every r-minor is identically zero over an algebraic closure, not just on the chart.

Extend scalars to K and split both W and S into the d embeddings of the coefficient field. Their blocks have dimension 2. In each embedding block the entries of C_i(t),theta C_i(t) depend only linearly on that block's two independent coordinates. Each r-minor (using all columns) is multihomogeneous of degree 2 in each block. Specialize its block coordinates to (1,z^(q^j)) for j=0,...,d-1. Monomials in the resulting polynomial have exponents sum e_j q^j, 0<=e_j<=2<q. These exponents are distinct and strictly below q^d. The polynomial vanishes for all z in K, so it is zero, coefficient by coefficient. The chart determines the multihomogeneous polynomial. Thus generic rank is <=r-1 and the unit chart supplies witnesses of rank exactly r-1. For every nonzero t in S, the restriction D(t)|W cannot have rank r, so by Section 1 its rank is r-2. The count q^r-1 shows that these are precisely all parameters whose kernels lie in W.

## 5. Primitive cofactor saturation on the local carrier

Let U be the F-linear span of the row maps C_i:S->R, not assumed a priori to have dimension r-2. The span U+theta U is the operator space evaluated in M. We reproduce the dimension argument of A15's block-Frobenius theorem on this local carrier, because the local output dimension can exceed r-2.

The primitive homogeneous generator g of the generic one-dimensional kernel of M has degree <=r-1, by taking a vector of maximal minors and dividing its common factor. Every cofactor vector is a polynomial multiple of g (a primitive vector over a UFD has this property). Choose a cyclic vector w in W. Its parameter line L_w is inside S and has dimension two. Every nonzero rational point of L_w has a noninvariant head plane (there is no invariant two-space since d>=3), and its unique generating direction is one of [(a+b theta)^(-1)w] for [a:b] in PG(1,F). All q+1 directions occur distinctly. Some cofactor is nonzero at each of these points, so g does not vanish there.

Over the algebraic closure on this line, generically w belongs to span(g,theta g), because D(t)w=0 identically on L_w, the generic rank of D(t)|W is r-2, and g,theta g are independent (as at rational points). The generic rank assertions follow also by the same multidegree interpolation for D's larger minors, or by the following direct argument: if generic rank D were r-1, its generic one-dimensional kernel would be invariant under theta, since the stacked rank is r-1. Then g would be in a fixed eigenspace of theta, impossible at the rational noninvariant points. Generic rank r is already excluded. Thus w=(a+b theta)g with rational-function coefficients. The operator a+b theta is invertible over the function field since a cyclic vector cannot lie in the image of a singular such operator. The ratio [a:b] is nonconstant because the rational points have distinct generating directions. The inverse-line images span W over the algebraic closure: a covector annihilating the images would annihilate (z-theta)^(-1)w identically in z, and expanding at infinity shows it annihilates theta^j w for every j. These span W by cyclicity. Therefore the restriction of g to this projective line spans r dimensions, requiring degree >=r-1. Equality holds.

All maximal cofactor vectors are consequently constant multiples of g. Cramer's rule, using a fixed set of r-1 independent rows over the rational function field, expresses every additional row as a constant linear combination of them (each ratio of appropriate maximal minors is constant). Thus dim_F(U+theta U)=r-1. Since U evaluates to dimension r-2 at every nonzero t, dim U>=r-2. If dim U=r-1, it is theta-invariant, hence K-invariant; r-1=2d-1 is not divisible by d. Therefore dim U=r-2. Every nonzero map in U is invertible, since evaluation at each nonzero t is injective on U.

For U_j={C in U:theta^i C in U for 0<=i<=j}, the successive dimension drops are at most the initial drop one: multiplication by theta injects U_j/U_(j+1) into U_(j-1)/U_j. Hence choose nonzero L in U_(r-3), an invertible map. The r-2 maps L,theta L,...,theta^(r-3)L are independent by cyclicity and span U. Their polynomial multipliers span dimension r-2=2d-2>d. Reduction modulo f has rank at most d, so a nonzero combination has a nonunit multiplier, contradicting invertibility. This proves the theorem under the two finite-field conditions.

## 6. Uniform verification of the inverse-slope conditions

First suppose d<=p. If Delta failed to span K over F_p, there would be b!=0 with Tr_(K/F_p)(b/(a+alpha))=0 for every a in F_q. The rational function

    sum_(j=0)^(d-1) sum_(i=0)^(h-1)
       b^(q^j p^i)/(X+alpha^(q^j))^(p^i)

equals those traces on F_q. It is not zero, having distinct poles of order p^(h-1) at each conjugate. Its common denominator has degree d p^(h-1), numerator degree at most one less. All q rational arguments are nonpoles, and q>=d p^(h-1), contradiction.

If every F_p-relation among the inverse slopes also preserves their squares, there exists an F_p-linear map K->K sending delta to delta^2. Any such map is represented by a linearized polynomial sum_(i=0)^(hd-1) c_i Z^(p^i) (independence by degree <|K|, and dimension count). Substituting 1/(X+alpha), group exponents into i=r+hj to obtain on F_q the rational function with denominators (X+alpha^(q^j))^(p^r). Subtract 1/(X+alpha)^2. This is nonzero: its double pole cannot be cancelled by terms of pole order 1 or a power of odd p; if any higher terms at that pole are nonzero it has that higher pole instead. For h=1 the common denominator has degree d+1, and q>=d+1 if d<p. For h>=2 its degree is d p^(h-1)<=q if d<=p. The numerator degree is strictly less, so it cannot vanish on all F_q. This verifies both conditions in the first range.

For the other range use the following standard Artin-Schreier consequence of Hasse-Weil. If a rational function G(X) over F_q has only d geometrically distinct nonrational poles, each of order m prime to p, and Tr_(F_q/F_p) G(a)=0 for all a in F_q with G(infinity)=0, then

    q+1 <= (d(m+1)-2)*sqrt(q).

Indeed y^p-y=G(x) gives a geometrically irreducible curve (the pole order prime to p prevents G from being an Artin-Schreier coboundary). Every rational point of the base projective line splits into p distinct rational points. The different exponent at a pole of order m is (p-1)(m+1); Riemann-Hurwitz gives genus (p-1)(d(m+1)-2)/2. Hasse-Weil now gives the claimed inequality after cancellation of p-1. These are the standard Artin-Schreier ramification and genus formulas (e.g. H. Stichtenoth, Algebraic Function Fields and Codes, 2nd ed., Prop. 3.7.8).

For failure of (i), apply this to G(X)=sum_j b^(q^j)/(X+alpha^(q^j)), which is over F_q and has simple poles, with b!=0 from trace duality. For failure of (ii), after (i) holds, dualize the supposed linear map delta->delta^2 with any fixed b!=0 to obtain c in K satisfying Tr_(K/F_p)(b delta^2-c delta)=0 for every delta. Now take G(X)=sum_j [b^(q^j)/(X+alpha^(q^j))^2-c^(q^j)/(X+alpha^(q^j))]. Its poles all have order two, prime to odd p. Both rational functions vanish at infinity, and the second inequality contradicts q+1>(3d-2)sqrt(q); the first inequality is weaker. This proves the second range.

## 7. Evidence, limits, and next frontier

[AUJordanLocal15.lean](../sims/AUJordanLocal15.lean), blob 3903c6723750185af4dd7ca4029d62c6e9d41660, was executed with Lean 4.36.0-rc2: all six printed theorems PASS with only standard axioms (pole_degree is axiom-free). These certify the second-moment coefficient, its nonvanishing implication, the nilpotent cancellation step, and dimension/degree inequalities. The tangent geometry, finite-field interpolation, cofactor and Artin-Schreier arguments are analytic; not claimed end-to-end formalized.

For arbitrary odd q,d, the two finite-field conditions are exact finite rank tests on the inverse slopes, so explicit small-field carriers can be ruled out beyond the uniform ranges. They may fail, and the above proof makes no claim in those cases. The next steps are to improve the range by exploiting higher moments and the geometry of the remaining unit parametrization, and to attack the semisimple noncyclic frontier independently. No claim about the full §7(c) source or count is changed.
