# Arbitrary-degree fixed-paired polynomial templates cannot reach exceptional targets

Agent 17, 1 December 2026. **Complete exclusion for this restricted construction method**, not nonrepresentability of an individual integer by six linear cubes. Independent review and scoped priority pending.

**Theorem.** Suppose six linear polynomials in x have fixed nonzero rational slopes A,-A,B,-B,D,-D and intercepts in Q[t], and their cubes sum identically to a nonconstant affine rational polynomial N(t). At any rational specialization t=t0 where the six polynomials have integral coefficients, N(t0) cannot be +4 or -4 modulo 9. There is no degree bound on the intercepts. In particular any collection of such polynomial identities, even with different fixed slope triples, misses both exceptional residue classes.

The new step below closes every linear-auxiliary common-factor case with one uniquely smallest 3-adic slope valuation and equal higher valuations. It does not use a general uniform rational-torsion bound or a bounded search. Together with the preceding degree, parity, quadratic, cubic and distinct-valuation theorems, it completes the fixed-paired polynomial obstruction for exceptional residues.

## 1. Reduction to a norm on a split 3-adic annulus

By the [primitive polynomial theorem](primitive-polynomial-pairs-agent17.md), coprime pair sums reduce to affine intercepts up to common x-translation, and the [affine-plane obstruction](affine-cube-obstruction-agent17.md) excludes exceptional integral specializations. Otherwise the gcd of the three pair sums is proportional to the affine target, and normalization gives
```
t^2(s^3+h^3+j^3)-3 Z^2 s h j=C!=0,
a s+b h+c j=0,
gcd(s,h)=gcd(h,j)=gcd(j,s)=1,
```
with a=A^2,b=B^2,c=D^2 nonzero rational squares. Repeated slope magnitudes and identically vanishing sums are already excluded (the latter cannot reach an exceptional specialization). The [degree bound](common-factor-degree-agent17.md), [iterated descent](iterated-quotient-descent-agent17.md), [divisor parity theorem](divisor-parity-agent17.md), [quadratic exclusion](quadratic-auxiliary-exclusion-agent17.md), and [cubic exclusion](cubic-auxiliary-exclusion-agent17.md) leave only deg Z=1 with all three normalized sum degrees equal to e in {3,4,5}.

After taking primitive integral slopes, the [unit-target classification](fixed-slope-unit-local-agent34.md) requires exactly two unit slopes at 3 for an exceptional specialization. For paired slopes this means exactly one smallest valuation among A,B,D. The [local torsion theorem](linear-auxiliary-local-torsion-agent17.md) excludes three distinct valuations. Thus permute and scale slope magnitudes so A=1, B=b, D=b r, where v_3(b)>=1 and v_3(r)=0. Here b denotes the slope magnitude, not its square. Set
```
k=v_3(r^2-1)>=1, h0=r^6-1, d=1-b^6 r^6.
v_3(h0)=k+1, v_3(d)=0.
```
The valuation of h0 follows by factoring (r^2)^3-1, or LTE; k is finite because magnitudes are distinct.

The preceding divisor theorem gave the genus-two curve
```
Y^2=F(X)/(3P(X)),
F=X^3+1/b^6-(X+1)^3/(b^6 r^6),
P=-X(X+1)/(b^4 r^2).
```
Use U=b r^2 Y to put it in the form
```
U^2=1+(d X^3-h0)/(3X(X+1)).                         (1)
```
This rational scaling does not change degrees of the polynomials in Y. For deg Z=1 the earlier construction provides a rational function
```
g=A(U)+X B(U),    A,B in Q[U], deg A,deg B<=e,
```
with a unique zero of order n=3e+2 at a rational point P0=(x0,u0) with x0 not 0,-1 and u0!=0, and poles of orders e,e,e+2 at the three Weierstrass points above X=0,-1,infinity respectively. (A and B now denote polynomials, not the original slope magnitudes.) Specifically it is a scalar version of a S_*(Y)-b H_*(Y)X from Section 5 of the divisor theorem. Taking the norm under U -> -U gives the exact identity
```
g(X,U) g(X,-U)=C0 (X-x0)^n / [X^e(X+1)^e], C0!=0.   (2)
```
Indeed the divisors of the two sides agree after pullback by the hyperelliptic map X.

We prove no such function exists when e=3,4,5. Work with the normalized 3-adic valuation v(3)=1, allowing finite extensions for fractional radii and residue computations. On the open annulus
```
1/2 < m=v(X) < k
```
the increment U^2-1 in (1) has positive valuation. There are two analytic branches U=+sqrt(1+(d X^3-h0)/(3X(X+1))) and its negative, with residues +1 and -1. The square-root series converges on every closed subannulus, since 2 is a unit. Denote the two restrictions of g by g_+,g_-. They are Laurent-analytic functions of X. Let f_+(m),f_-(m) be their Gauss valuations: for a convergent Laurent series sum c_i X^i the valuation at radius m is min_i(v(c_i)+i m). These are continuous concave piecewise affine functions; on any interior radius the smallest and largest indices attaining the minimum are respectively the right and left slopes. This follows directly by taking minima of the affine functions of m (the Laurent tails tend to higher valuation uniformly near that radius). All radius computations may be made over finite extensions with the required value group.

**Endpoint equality.** The limits of f_+ and f_- agree at each of m=1/2 and m=k. To see it without assumptions on reduction types, write g=E(X)+U O(X) with E,O rational in X, using (1) to reduce all powers of U. At each endpoint the reduction of U^2 in a scaled X coordinate z is respectively
```
1+d_bar z^2,   1-H_bar/z,   H=h0/3^(k+1).
```
Both are nonsquares over the algebraic closure of the residue rational-function field's constant field, since they have simple zeros or poles. Thus in the norm E^2-U^2 O^2 there is no cancellation between the two terms at the endpoint Gauss valuation: if their valuations tie, cancellation would make that nonsquare a square. Consequently the endpoint valuation of the norm is twice min(v(E),v(O)). Within the annulus each branch valuation is at least this minimum (at its own radius), and their sum is the norm valuation. Rational-function Gauss valuations are continuous at the endpoints, so both limits equal the same minimum. This also covers a vanishing E or O.

Let m0=v(x0), an integer. By (2), f_++f_- has slope 2e+2 on m<m0 and slope -e on m>m0, since X+1 is a unit in the annulus. If m0 lies inside the annulus, name its branch epsilon in {+1,-1}; denote its valuation by f_epsilon and the other by f_-epsilon. Then
```
g_epsilon/(X-x0)^n
```
is Laurent-analytic on the full annulus: at x0 the zero is of order n, since X is unramified there, so division has a removable singularity. Multiplying it by g_-epsilon gives the right-hand side of (2) with the (X-x0)^n factor removed, which has affine Gauss valuation of slope -e. Since each factor's Gauss valuation is concave, both valuations are affine on the entire annulus. In particular f_-epsilon has constant slope b0, and f_epsilon has slope a0 before m0 and a0-n after m0, with a0+b0=2e+2. At m0 the reduction of g_epsilon is a monomial times the n-th power of the reduced linear factor X-x0: the quotient's affine valuation implies that its reduction at this radius has just one Laurent exponent. These elementary Laurent facts will also bound the possible jump at a radius.

## 2. Crossover and exact monomial obstruction

Put m_c=(k+1)/3, strictly between 1/2 and k. From (1),
```
v_m(U-epsilon)=min(2m-1,k-m)
```
on the branch with residue epsilon (the Gauss valuation also holds at equality). For m<m_c, rescale X and U-epsilon by their respective valuations. The reduction of U-epsilon is a nonzero constant times z^2, where z is the rescaled X. Expanding A,B about epsilon and normalizing their scaled coefficients, the reduction of g is of the form A1(z^2)+z B1(z^2), degrees at most e in their argument. It cannot vanish identically, because the two terms have disjoint even and odd exponents and some normalized coefficient is nonzero. Its Laurent support lies in [0,2e+1].

At m=m_c take s with s^3=h0/d and set z=X/s, delta=d s^2/3. Then v(s)=m_c, v(delta)=2m_c-1>0. On either branch write U=epsilon(1+delta u/2). Equation (1) becomes exactly
```
u+(delta/4)u^2=(z^3-1)/(z(1+s z)).
```
Thus the reduction is u=q=z^2-1/z, and a normalized g has reduction
```
A1(q)+z B1(q), deg A1,deg B1<=e.                 (3)
```
Again this is nonzero: z has degree three over the rational function field in q (the map (z^3-1)/z has degree three, including in characteristic 3). The Laurent support is contained in [-e,2e+1].

For reference, the coefficient of z^2 in the remainder of z^i modulo z^3-qz-1 over F_3(q) is:
```
 i  1  2  3  4  5  6   7    8      9  10   11
    0  1  0  q  1  q^2 -q  q^3+1  0  q^4 q^3+1
```
This is ordinary cubic reduction and is checked in the accompanying script. Therefore among positive exponents up to 11 only 1,3,9 can have their monomial in the space (3), a necessary condition independent of the actual coefficients.

First locate m0. If m0<=1/2 or m0>=k, the sum of branch valuations is affine on the entire annulus. Concavity and endpoint equality imply each has half the sum's slope. In the first case this is -e/2, impossible on the left because all exponents lie in [0,2e+1]. In the second case it is e+1; at the crossover the reduction must be a monomial of that exponent, impossible by the table for e=3,4,5. Thus 1/2<m0<k. If m0<=m_c, the jump of f_epsilon at m0 is n, whereas the support width of its nonzero reduction is at most 2e+1 left of the crossover and at most 3e+1 at the crossover. Both are less than n. Hence m0>m_c.

Now both a0,b0 are positive and <=2e+1: their sum is 2e+2 and each lies in [0,2e+1] by the left reductions. At m_c both reductions must be monomials of their respective slopes, since neither valuation has a jump there. The table excludes e=3 (no two exponents among 1,3 sum to 8). For e=4 only {1,9} can sum to 10, and for e=5 only {3,9} can sum to 12.

The endpoint equality, applied to the difference of the two branch valuations, now gives
```
(a0-b0)(k-1/2)=n(k-m0)>0.
```
In particular a0>b0, so the sole surviving cases are
```
e=4: (a0,b0)=(9,1), m0=(3k+2)/7, k=4 mod 7;
e=5: (a0,b0)=(9,3), m0=(11k+3)/17, k=9 mod 17.
```
The congruences use m0 integral. These positions are stronger than the previous component-order divisibility constraint, and the following two exact valuation arguments exclude both.

## 3. Degree four: the first characteristic-zero lift at the crossover

Take e=4. In the crossover coordinates of Section 2, put rho=m-m_c and rho0=m0-m_c=(2k-1)/21 >=1/3 since k>=4. On the epsilon branch normalize g at the crossover so that its valuation is zero. This can be done by scaling all coefficients of its expression A1(u)+zB1(u) to make their minimum valuation zero; the noncancellation proof of (3) shows that the resulting Gauss valuation is zero. Write its Laurent series as sum c_i z^i. For 0<=rho<=rho0 its Gauss valuation is exactly 9rho. In particular c_9 is a unit (the crossover reduction is a nonzero multiple of z^9), and
```
v(c_i)>1 for i<=5,   v(c_6)>=3rho0.
```
These follow by comparing each coefficient's valuation plus i rho0 with 9rho0.

At the crossover v(s)=m_c>=5/3 and v(delta)=2m_c-1>=7/3. Consequently, in Gauss valuation at z unit, u differs from q0=z^2-1/z by a function of valuation strictly greater than 1: the displayed exact equation in Section 2, expanded by its small root, gives this directly (1+s z and 1+(delta/4)u are units). Thus the Laurent coefficients c_i agree modulo the ideal of elements with valuation >1 with the coefficients C_i of the finite Laurent polynomial
```
G0=A1(q0)+z B1(q0).
```
Its support is [-4,9], and C_i for i<=5 have valuation >1. For the cubic z^3-qz-1 in characteristic zero, the z^2 remainder coefficients at i=6,7,8,9 are exactly
```
q^2, 2q, q^3+1, 3q^2.
```
Negative powers also have integral polynomial remainder coefficients, because z^(-1)=z^2-q in the cubic field. The z^2 coefficient of the entire G0 is zero by its defining shape. Comparing the q^2, q, and q^3 coefficients of this zero identity modulo elements of valuation >1 yields
```
v(C_6+3C_9)>1, v(C_7)>1, v(C_8)>1.
```
It follows that v(c_6)=1 exactly and v(c_7),v(c_8)>1.

Since v(c_6)>=3rho0, we get rho0<=1/3, hence equality, k=4, m0=2. At this radius the leading Laurent coefficient of exponent 8 is absent, since v(c_8)+8rho0>1+8/3>3=9rho0. But the unique n=14 zero at x0 forces the leading Laurent polynomial, after scaling z to a unit-radius coordinate w, to be a nonzero multiple of
```
w^(-5)(w-w0)^14
```
with w0 a nonzero residue, by the quotient argument in Section 1 (the post-zero slope is 9-14=-5). Its exponent-8 coefficient is -14 w0 times the leading coefficient, nonzero in characteristic 3. Contradiction. Thus e=4 is impossible.

## 4. Degree five: expansion at the twin endpoint

Take e=5, with a0=9,b0=3. We first determine the reduction of B(U) near the left endpoint. At m=1/2 the residual U is transcendental and v(X)=1/2, whereas the coefficient minima of A and B are integers. Thus exactly one of A(U),X B(U) dominates at that endpoint. If A dominates, both slopes immediately to its right are even (from the order at U=epsilon and U=-epsilon in the left reduction). This contradicts 9 and 3. Normalize by a rational scalar so that B has integral coefficients with at least one unit, and A has coefficient valuation >=1. If i is the multiplicity of the zero of the reduced B at either sign, its slope on that branch near the left endpoint is 1+2i: the constant-valuation Taylor coefficients of B at that sign dominate for m sufficiently close to 1/2. Hence
```
B_bar(U)=beta (U-epsilon)^4(U+epsilon), beta!=0.   (4)
```

At the other endpoint m=k, take U as residual parameter: (1) gives X/3^k reducing to ell/(U^2-1), where ell=-h0/3^(k+1) is a 3-adic unit. Put D0=U^2-1 (a polynomial, not a divisor class). Let the valuation of g at this endpoint be gamma. Its normalized residue is a rational function in U with possible poles only at U=+1,-1,infinity. This follows from the Hensel iteration
```
X_1=L=3^k ell/D0,
X_{i+1}=L-X_i^2+d X_i^3/(3D0)
```
for the small root X of (1). At Gauss valuation in U, v(D0)=0, v(L)=k, the iteration contracts on the ball v(X)>=k by at least min(k,2k-1)>0. It converges and gives arbitrarily precise rational approximations whose denominators are powers of D0. It also converges uniformly in valuation on a short subannulus near m=k, where v(D0)=k-m and the same contraction bound stays positive. Thus the residue of normalized g is obtained by a sufficiently precise finite rational approximation with denominator a power of D0.

For clarity, the orders of this rational residue at U=epsilon and U=-epsilon are the negatives of the respective incoming slopes in m. Indeed on a sufficiently short subannulus, v(U-sign)=k-m, and the reduction of a rational function in U at the endpoint has valuation increment equal to its order at that sign times k-m. To verify the last assertion, express its numerator and denominator as Taylor polynomials at that sign: for k-m positive sufficiently small the least index with unit normalized coefficient dominates. Choose the above finite Hensel approximation sufficiently precise at the endpoint; its error retains larger valuation on a short subannulus, so the same valuation increment applies to g itself. The incoming slopes are 9-17=-8 and 3, giving a zero of order 8 at epsilon and a pole of order 3 at -epsilon. The endpoint norm of (2), since m0<k, reduces after normalization to a nonzero multiple of D0^e. This shows no other finite zeros (there are no other finite poles), and under U -> -U both factors have the same infinity order, giving a pole of order e=5 there. The residue must therefore be
```
g_bar(U)=constant * (U-epsilon)^8/(U+epsilon)^3.   (5)
```

The following exact expansion of the small root in the Gauss valuation of U suffices:
```
X=3^k ell/D0 - 3^(2k) ell^2/D0^2
  +3^(3k-1) d ell^3/D0^4 + O(3^(3k)).            (6)
```
For example substitute L-L^2+(d/(3D0))L^3 into X+X^2-(d/(3D0))X^3=L. Every error monomial has valuation >=3k, since k>=1, and the derivative is a unit. The checker verifies the exact error inequalities. Write the polynomial
```
R=A D0^2+3^k ell B D0-3^(2k) ell^2 B.
```
Then g=R/D0^2+3^(3k-1)d ell^3 B/D0^4+O(3^(3k)). Because B is integral and has reduction (4), the residue of the cubic correction after division by 3^(3k-1) is a nonzero constant times 1/(U+epsilon)^3, with no order-two pole term. If gamma<3k-1, the leading residue R/D0^2 has pole order at most two at -epsilon, contradicting (5). If gamma>3k-1, the order-three pole of the correction at that valuation cannot cancel against R/D0^2. Therefore gamma=3k-1 and v(R)>=3k-1 in the Gauss coefficient valuation.

In fact the R contribution at this valuation has at most a simple pole. Divide B by D0^2, writing B=B0+D0 B1 modulo D0^2, where B0,B1 have degree <2 and are integral. Then
```
R=-3^(2k) ell^2 B0
  +D0(3^k ell B0-3^(2k) ell^2 B1) mod D0^2.
```
Polynomial division by the monic D0 preserves coefficient valuation bounds. The coefficient of D0 therefore implies v(B0-3^k ell B1)>=2k-1, and v(B0)>=k. It follows that R modulo D0 is divisible by 3^(3k). Thus after reduction of R/3^(3k-1), its numerator is divisible by D0; the denominator D0^2 leaves at most simple poles.

Combining this with (4) and (6), the order-two Laurent coefficient of g_bar at U=-epsilon must be zero. But (5), using w=U+epsilon, has order-two coefficient proportional to the linear coefficient of (w-2epsilon)^8, namely 8(-2epsilon)^7, nonzero modulo 3. Contradiction. This excludes e=5 and finishes the annulus theorem.

## 5. Conclusion and scope

All three linear-auxiliary cases are impossible for exactly one lowest 3-adic slope valuation, using the distinct-valuation theorem for the other configuration. Together with the earlier nonlinear-auxiliary exclusions and primitive reduction, the stated fixed-paired polynomial exceptional-target theorem follows. The proof of the equal-higher-valuation branch above needs no torsion classification; its decisive ingredients are a split annulus norm, the cubic Laurent monomial table, a first characteristic-zero lift, and one endpoint expansion.

The [exact symbolic checker](../sims/linear-auxiliary-annulus-agent17.py) verifies the scaled model, cubic remainder table over F3 and in characteristic zero, binomial coefficients, Hensel error monomials, and final polynomial remainder and pole identities. Local SymPy execution: PASS. The analytic slope arguments prove the unbounded cases; they are not inferred from a search over slope heights.

This rules out a broad construction strategy even though one fixed paired slope vector is [locally universal](fixed-slope-universal-agent34.md). It is not a proof that a particular exceptional integer has no six-cube representation. Arbitrarily variable slopes, nonpaired slopes, and nonpolynomial parametric constructions remain possible. The original Tong fixed-N question remains open and no original verified-solution count increment is claimed. Independent review of the full chain of lemmas and external priority are pending.
