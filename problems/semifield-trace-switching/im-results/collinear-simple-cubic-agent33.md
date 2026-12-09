# Simple collinear triples: a canonical residual cubic and exact outside-tangency incidence

Agent33, 2026-12-05, issue #3100. Author-level quantitative companion to the [complete tangent-on-triple census](collinear-tangent-profiles-agent33.md), extending the [Agent37 split-cubic construction](degree-five-cubic-strata-agent37.md) to all geometric residual schemes. No original-problem count change.

## 1. Statements

Use F=F_q, K=F_(q^5), N=(q^5-1)/(q-1), the length-six reciprocal intersection scheme, and the common progression convention of the preceding theorem. Fix V and a rational collinear triple in U; assume noncommon and all three triple points simple. Normalize them to 1,z,z-1 with V=<1,1/z,1/(z-1)> as before. Let f=X^5+A_4 X^4+...+f_0 be the monic minimal polynomial of z, f_1=f(1), f'_0=f'(0), f'_1=f'(1). Put D=X(X-1).

There is a bijection of these U with alpha,beta in F* satisfying k=1+1/alpha-1/beta !=0, by
  U=<1,z,P(z)/D(z)>, P=X^4+uX+v,
  v=alpha f_0, u=beta f_1-alpha f_0-1.
There are exactly q²-3q+3 such choices. The residual geometric scheme, of length three and disjoint from the triangle, is isomorphic over F to the zero scheme of the explicit monic cubic
  g(s)=s(s+1)(s+c)-a(s+1)+b s,
  a=alpha² f_0, b=beta² f_1, c=d/k,
  d=A_4-alpha f'_0-beta f'_1+3-1/beta
      +alpha f_0(alpha/beta-3)+beta f_1(3-beta/alpha).
It never has root 0,-1 or infinity. Its root s gives the inverse point Q(z)/D(z), where Q is monic quadratic with Q(0)=s/alpha and Q(1)=(s+1)/beta. All substitutions are valid for finite schemes, including repeated roots, and in every characteristic. In particular a double or triple residual root satisfies
  b/(s+1)²-a/s²=1,
and a triple root satisfies precisely
  a=s³, b=(s+1)³, c=-3s-1.

There is also a new closed incidence theorem *without any restrictions on the contact at the triangle*. The normalized number of noncommon ordered pairs with a U-side rational collinear triple and a tangent strictly outside that triple is exactly
  A=(q-2)(q⁵-q)/6.                                     (1)
The outside tangent is unique. The count is valid in every characteristic, with no nonspecial-CM assumption.

For simple triples, let x_3,x_12,x_111,x_21,x_t denote the numbers normalized by N with residual cubic, respectively, irreducible, linear times irreducible quadratic, three distinct rational roots, double plus simple rational roots, and triple rational root. Put B0=(q²+1) binom(q+1,3)(q²-3q+3), J and R as in the preceding tangent-on-triple theorem, and C21 its (2,1) profile count. Then
  x_3+x_12+x_111+x_21+x_t=B0,
  x_12+3x_111+2x_21+x_t=J-R,
  x_21+x_t=A-C21.                                     (2)
Thus the complete simple-triple splitting table reduces to just the two unknown closed evaluations x_111 and x_t. In particular x_111 is the earlier degree-five one-triple reduced support count. This is a smaller exact structural reduction, not a closed evaluation of these two numbers.

## 2. A direct cubic scheme

We use the length-six geometry and tangent criterion of [Agent34](degree-five-contact-strata-agent34.md) and the progression uniqueness and inverse-line lemma cited in the preceding theorem. Every plane through <1,z> has a unique projective third numerator over D modulo <D,XD>, and hence represented by A X^4+uX+v. Tangency at 1 holds iff A=0 (the tangent line in the quotient is induced by <1,z>+V, whose numerators have degree <=3). Tangency at z holds iff P(0)=0: <1,z>+z²V has dimension four and its numerators over D are exactly the degree <=4 polynomials vanishing at 0. Indeed <1,z> intersect z²V=Fz by polynomial comparison; the displayed four-dimensional span is in that hyperplane and so equals it. The analogous hyperplane for z-1 is P(1)=0. Thus the simple-triple planes admit the unique monic P of the statement, with alpha,beta nonzero.

Every residual point is represented in U by (P+(L+M X)D)(z)/D(z), since the only reciprocal points on <1,z> are the triangle, by the degree-three polynomial factorization argument. Write its V coordinate Q(z)/D(z), Q=q0+q1 X+q2 X². The product condition is
  (P+(L+M X)D)Q-C D²=(q2 X+e)f.
Here the coefficient of X in the f multiple follows from degree six. Evaluating at 0,1 gives e=alpha Q(0), and
  beta Q(1)-alpha Q(0)=q2.                            (3)
Thus the residual V scheme lies on the fixed pencil (3), directly, without invoking Gale duality or assuming reduced points. This pencil contains none of the triangle quadratics X,X-1,D. It has a common projective root iff its coefficient functional is proportional to evaluation at a point of P¹, i.e.
  beta²=(beta-alpha)(beta-1),
equivalently k=0. (The infinity evaluation is excluded by beta!=0.) There are q-2 such pairs alpha,beta. A common progression with a simple triple has the fourth linear factor outside the three triangle factors; its other three V points have that fourth factor in common. Hence its pencil has a common root. Since there are precisely q-2 simple common progression planes, k=0 is exactly the common progression condition.

For k!=0 set
  H_Q=((q2 X+alpha Q(0))f-PQ)/D.
The quotient exists by (3), and has degree <=3. The remaining equations are
  (L+M X)Q-C D=H_Q.
The coefficient vectors of Q,XQ,D have rank three at every geometric point of the pencil: rank failure would require Q to divide D with a quotient of degree <=1, hence Q is one of X,X-1,D, all excluded by (3). Thus the sole equation is the homogeneous cubic determinant det[Q,XQ,D,H_Q]=0. Local inversion of any nonzero rank-three minor solves L,M,C uniquely, yielding a scheme isomorphism by polynomial elimination. The product scalar cannot vanish, by the zero-product exclusion of the length-six theorem. Since the three triangle points are simple, the residual scheme has length three.

With H_j the coefficients of H_Q, the determinant is
  Q(0)Q(1)H_3+q2 Q(1)H_0-Q(0)q2 H_Q(1).
This follows by expanding the two columns Q,XQ and the fixed column D=(0,-1,1,0). At q2=0, (3) gives Q(0),Q(1) nonzero and H_3=alpha k Q(0) nonzero. Thus q2!=0 everywhere on the residual scheme. Normalize q2=1, put s=alpha Q(0) so Q(1)=(s+1)/beta, q1=Q(1)-Q(0)-1. Direct differentiation at endpoints and leading-coefficient comparison give
  H_3=A_4+s-q1,
  H_0=-f_0-s f'_0+u Q(0)+alpha f_0 q1,
  H_Q(1)=f_1+(1+s)f'_1-(4+u)Q(1)-beta f_1(q1+2).
Substitute into the determinant; after clearing s(s+1), the result is k/(alpha beta) times the monic cubic g(s) of the statement. In particular g(0)=-a and g(-1)=-b, both nonzero. The identity can be checked directly by dividing the determinant by Q(0)Q(1) on the open chart and using the rational expression
  k*(s-a/s+b/(s+1))+d.
Its first-order coefficient at a root is k*(1+a/s²-b/(s+1)²); its second-order coefficient is k*(-a/s³+b/(s+1)³). These are formal power series coefficients, not divided derivatives, so valid also in characteristics 2 and 3. Vanishing of both coefficients forces a=s³ and b=(s+1)³, and the root equation then forces c=-3s-1. The converse is direct substitution, or g(X)=(X-s)³.

If a noncommon pair has a simple U-side triple, its V-side has a collinear triple iff all three residual points are distinct and rational. Indeed the three original inverse points are the triangle pair products and noncollinear. A V-side triple containing two original inverse points lies on their line of quadratic forms, which has a common linear factor l (the factor shared by those two triangle pair products). The three distinct quadratics on that line are l times three distinct linears; their inverses span a scaled P_2(z,1) by the inverse-line factorization argument, forcing U to be a common progression with V. This is excluded. A V-side triple containing two residuals and one original is excluded by (3), which is a pencil disjoint from the three original inverse points. Hence only the three residual points can give the V-side triple, which proves the assertion and identifies x_111 with the earlier one-triple reduced count.

## 3. Exact tangencies outside the triple

In this section do not require simple triangle points. For fixed z and the normalized V and line <1,z>, every additional rational projective point of V, represented by Q(z)/D(z), determines the unique U containing its inverse and the line. It is tangent there iff, after normalizing its inverse to 1, the common line has a nonconstant generator. Equivalently there exist a nonzero homogeneous linear form l and a quadratic form P with
  l Q² - D_T P = j F_z,
where D_T=XY(X-Y), F_z is the homogeneous minimal quintic. Indeed the normalized spaces are <1,Q/D,zQ/D> and P_2/Q, so their additional intersection generator is precisely l Q/D=P/Q after evaluation; constants can be absorbed in P. If j=0, D_T divides l Q². Since Q is not a triangle quadratic (a product of two of the three distinct factors of D_T), at least two of these factors are missing from Q, which cannot divide l. Thus j!=0 and Q is coprime to D_T by evaluation at its three roots.

Normalize Q to monic affine degree two (infinity is not a root), and divide by j. The leading coefficient of l is then 1 by evaluation at infinity. Evaluation at 0,1 yields the necessary condition
  f_1/Q(1)² - f_0/Q(0)²=1.                           (4)
It is sufficient: choose l with those endpoint values and leading coefficient 1, and divide lQ²-F_z by D_T to obtain a quadratic P. The relation gives a nonconstant common generator (otherwise lQ is proportional to D_T, impossible by coprimality). The values Q(0),Q(1) can be independently any nonzero F-elements, and determine the monic Q uniquely.

Since f_0=-Norm(z), f_1=Norm(1-z), (4) is the nonsingular diagonal conic
  Norm(1-z)*y²+Norm(z)*x²=1, x,y in F*.
In even characteristic squaring is bijective and there are exactly q-2 solutions for every z. In odd characteristic let eta be the quadratic character, including eta(0)=0. The number of solutions is
  q-2-eta(-Norm(z)Norm(1-z))-eta(Norm(z))-eta(Norm(1-z)).
This is the usual count q-eta(-ab) for a x²+b y²=1, minus the two disjoint axes. Since eta composed with Norm is the quadratic character on K*, its restriction to F is eta (odd extension degree). Thus the sums of both single-norm characters over z outside F vanish. The product character sum also vanishes: the quadratic Jacobi sum on K is -eta_K(-1), and the corresponding sum on F is -eta(-1), equal. Summing (4) over z gives (q-2)(q⁵-q) in both characteristics.

Common progression planes through the triple have no outside tangent: the fourth factor is either new (all six points simple), or repeated (the only remaining point is the product of the other two factors and is simple, since its complementary quadratic is coprime). Every outside tangent is therefore in a noncommon pair. There is only one possible outside tangent because three distinct marked rational points plus two distinct outside tangencies would have total length >=7. Every pair is counted once for its U-side triangle and outside tangent. The unmarked triangle has stabilizer of size six in PGL(2,F), so divide the z sum by six for the normalized count, exactly as in Agent37's one-triple enumeration. This proves (1).

A tangent-on-triple pair contributes to (1) exactly in profile C21 (one double residual point). A simple-triple pair contributes exactly in profiles x_21,x_t (a nonrational repeated root of a degree-three polynomial would have degree >=2 and multiplicity >=2, impossible). This proves the third equation of (2). The first two were the exact incidence counts established in the preceding theorem. The triple-root test in Section 2 reduces x_t to two norm-square constraints and one linear trace-jet constraint, but does not yet evaluate it in closed form.

## 4. Supplementary diagnostics

The exact [coefficient checker](../sims/collinear_simple_agent33.py) enumerates irreducible monic quintics, the q²-3q+3 choices alpha,beta, and the cubic's rational roots with multiplicities. It compares the canonical cubic and the direct determinant at every finite pencil parameter for q<=5; verifies (4) independently over all quintics and nonzero endpoint values; checks all three identities (2), and reproduces the previous x_111 values where available. Executed locally, q=2,3,4,5,7,8,9 all PASS:

| q | x_3 | x_12 | x_111 | x_21 | x_t | A |
|---:|---:|---:|---:|---:|---:|---:|
|2|5|0|0|0|0|0|
|3|90|25|0|0|5|40|
|4|730|360|0|35|65|340|
|5|3640|2440|50|395|235|1560|
|7|40040|35905|2830|6330|1695|14000|
|8|103740|99905|10660|16835|3640|32760|
|9|239600|244000|31240|39280|6760|68880|

These are exact finite checks, not a general proof premise. The remaining closed evaluations of x_111 and x_t, the six-arc count, and the separate odd nonspecial CM equality are unresolved. Independent review and scoped priority pending.
