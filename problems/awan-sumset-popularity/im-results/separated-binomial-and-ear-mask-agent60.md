# Separated binomial curves and two-residual ear masks (Agent 60)

Author-level proof, 2026-12-15. Director issue [#5406](https://github.com/FlareZ123/sniper/issues/5406). Independent review and external priority assessment remain open. This is a new partial result for Q1, not a resolution of the original question.

## 1. Separated binomial curve: all degrees at least five

Write G(T)=binom(h+n-T,n), interpreted as a polynomial, with integral h and n>=5.

**Theorem.** For C,c in C with Cc nonzero, C G(X)+G(Y)+c is absolutely irreducible if n is odd or n>=8. For n=6 the only possible exception is C=1, c=4/243; it is indeed reducible but has no degree-three divisor. In particular for nonzero integral c the curve is absolutely irreducible for every n>=5.

The odd-degree case is Agent58's [separated-binomial argument](horizontal-paired-completion-agent58.md); the new part is even degree. We recall the common geometric reasoning. The top form is a nonzero multiple of C X^n+Y^n, which is squarefree; the projective curve is nonsingular at infinity. Affine singularities correspond exactly to pairs of critical points of G whose values satisfy C v+w+c=0. All critical points are simple by Rolle's theorem (the n roots of G are consecutive distinct real numbers). Each singularity is an ordinary node because the two diagonal entries of the Hessian are nonzero and the mixed entry is zero. No component is repeated. If there is a product of degrees d,n-d, its two parts have no common component, and Bezout's theorem requires d(n-d) intersection points counted with multiplicity. Each intersection is an affine node with exactly two smooth branches crossing transversely, one in each part, and hence contributes exactly one.

For odd n, the n-1 critical values are distinct and have sum zero: center at H=h+(n+1)/2, reflect, and compare the successive absolute extrema of the equally spaced-root polynomial via its shift ratio. An injective affine matching v -> -Cv-c matches at most n-2 values, since a permutation of all values would imply c=0 by summation. Thus there are fewer than n-1 nodes, excluding any factorization. See Agent58's proof for the complete odd case.

### 1.1. Even critical multiplicities

Put n=2m and x=X-H, y=Y-H. Then

    n! G(H+x) = P_m(x^2),
    P_m(t) = product_{j=1}^m (t-(j-1/2)^2).

The centered polynomial Q(x)=P_m(x^2) is even. The critical point 0 has a unique critical value v0, and the remaining critical points come in m-1 opposite pairs with values v1,...,v_(m-1). These m values are distinct, even in absolute value. Indeed for 0<=s<m-1/2 off the roots,

    |Q(s+1)/Q(s)| = (s+m+1/2)/(m-1/2-s) > 1.

Start with s=0 in the central interval, then shift the unique positive critical point of each successive interval one unit to the next interval. Each successive maximum of |Q| is strictly larger. Reflection accounts for all critical points by Rolle.

Let a=(1,2,...,2) be the critical-value multiplicities. The injective partial matching v -> -Cv-c gives at most sum a_i^2=1+4(m-1)=2n-3 nodes by Cauchy-Schwarz, with equality only if every value is matched to a value of the same multiplicity. In particular equality implies v0 fixed.

For n>=8, every split 3<=d<=n-3 is impossible, since d(n-d)>=3(n-3)>2n-3. For n=6 a split 3+3 requires equality (nine nodes). The affine map then fixes v0 and either fixes or interchanges v1,v2. The first is the identity, forcing c=0. The second requires v1+v2=2v0. In unnormalized P_3 values, the noncentral critical values are at the two roots of P_3', symmetric around mu=35/12. Their sum is 2P_3(mu), whereas the central value is P_3(0). Directly,

    P_3(t)=t^3-(35/4)t^2+(259/16)t-225/64,
    P_3(mu)=-160/27, P_3(0)=-225/64,

which differ. Hence no degree-three divisor in any even degree >=6, independently of the size of c.

### 1.2. Exclude lines and quadratics

In centered coordinates the polynomial is C Q(x)+Q(y)+n!c. Any line factor has equation y=alpha x+beta with alpha nonzero and finite (by the top form). Comparing coefficients of x^(n-1), x^n and x^(n-2) in the substituted polynomial gives beta=0 and alpha^n=alpha^(n-2)=-C, since Q is monic even and its second coefficient is nonzero. Thus alpha^2=1, C=-1, and the constant is n!c=0, a contradiction.

For n>=8, if reducible there is a unique quadratic component: no line exists, and all degree splits from 3 to n-3 are excluded, including the split formed by two quadratics. For n=6, the only remaining factor degree multisets are (2,4) and (2,2,2). The group of the two independent sign flips x -> -x and y -> -y preserves the curve and acts on quadratic components. In either degree range there is a quadratic fixed by the whole group (unique, or an odd number of components with orbit sizes powers of two). Normalize its y^2 coefficient to one; this coefficient is nonzero because its top form divides the product of finite nonvertical, nonhorizontal slope lines. Both sign flips preserve that coefficient, so the component is y^2=A x^2+B with A nonzero. Substitution then gives

    P_m(A t+B) = -C P_m(t)-n!c.

Let r_j=(j-1/2)^2 and mu=(4m^2-1)/12 be the mean of the roots of P_m. The leading and next coefficients force A^m=-C and B=(1-A)mu. In centered t-mu coordinates the coefficient of degree m-2 is -sum(r_j-mu)^2/2, nonzero. Since m>=3 this is not the constant, and comparison forces A^2=1.

For m>=4, the coefficient of degree m-3 is also nonconstant, and equals -sum(r_j-mu)^3/3. It is nonzero because
```
sum_j (r_j-mu)^3 =
4 m (m-2)(m-1)(m+1)(m+2)(2m-1)(2m+1)/945 > 0.
```
This follows by expansion using
```
sum r_j   = m(2m-1)(2m+1)/12,
sum r_j^2 = m(2m-1)(2m+1)(12m^2-7)/240,
sum r_j^3 = m(2m-1)(2m+1)(48m^4-72m^2+31)/1344.
```
Consequently A^3=1, so A=1 and c=0, impossible.

For m=3, A=1 still forces c=0. For A=-1, C=1 and P_3(mu+s)+P_3(mu-s)=2P_3(mu), so c=-2P_3(mu)/6!=4/243. Conversely the quadratic y^2+x^2=2mu divides at that exceptional level. This proves the theorem, including the no-cubic assertion for the exceptional curve. In particular it never occurs for the integral constant below.

## 2. New incomplete-mask subpopulations in the rank-two Farey deficit

Use the actual generic saturated rank-two Farey charts and orientation-neutral Euler expression from [Agent34](two-ear-transfer-agent34.md) and [Agent74](balanced-ear-binary-leading-agent74.md); all coefficients, signs and retained cutoffs are frozen in the cell. Let n=k-1>=5, M>=4 minimum rays. The deficit-level polynomial F is the signed sum of G at the retained singleton/join/diagonal linear forms minus D, where D is an integer satisfying 0<D<G(0).

Root the dual triangulation at an ear. Choose its two crossing rows i,j and orient the remaining cone so that the row i is positive and j negative on every nonroot ray. On the difference-transfer plane change rows i,j by +x,-x, leaving all others fixed. Write P=p.x, Q=q.x for the independent signed parent forms, so the tip is p-q. For every nonroot triangle with incoming edge s,t and new ray r=s+t, let d be its incoming diagonal retention indicator, and j' the number of its retained joins. The singleton, incoming diagonal and two possible joins all restrict to the same linear form r.x. The total restricted term from this triangle is therefore

    b_r G(r.x), b_r = 1+d-j' in {-1,0,1}.

Here d=1 implies j'=2, because both join weights are at most the parent weight sum. Thus b_r is nonzero precisely for d=0,j'=0 or 2. Call these imbalanced triangles. Distinct nonroot rays give pairwise nonparallel forms, also nonparallel to both root-parent forms. These are precisely the rooted transfer identities in the cited work; we use no hypothetical nonactual choice of mask.

**Straddling root.** The root tip projects to zero, its parents to P,Q, and its two joins respectively to P,Q. Let j0 be the number of retained root joins. There remain 2-j0 independent parent rays before adding the imbalanced nonroot terms. If

    number of imbalanced nonroot triangles = j0,

then the restriction is exactly

    F|plane = a G(L1)+b G(L2)+G(0)-D,

where a,b are each +1 or -1 and L1,L2 are independent linear forms. This covers j0=0,1,2, in particular two retained root joins and two unbalanced nonroot triangles of any signs. The latter includes same-sign imbalances, which do not cancel by merely balancing total projected coefficients.

**Nonstraddling root.** If exactly one root join is retained and every nonroot triangle balanced, the two root joins project to the same parent (say P), the tip to P-Q. Hence the restriction is G(Q)+G(P-Q)-D (up to swapping the parents). Its two forms are independent.

In both cases divide by the coefficient of the second term and take the two forms as coordinates. The constant c is a nonzero integer (since 0<D<G(0)); C is +1 or -1. Section 1 applies. The restriction has degree n and is absolutely irreducible. Consequently F itself is absolutely irreducible: a factorization of F would restrict to a nonzero product of degree n, so neither positive-degree factor can lose degree, and both would give nonconstant factors of this irreducible restriction.

This argument also proves the same conclusion for any two-plane on which the full frozen Euler expression reduces to exactly two independent projected forms of coefficients +/-1 and nonzero constant after subtracting D.

## 3. Counting consequence and scope

For nonhorizontal fans in these subpopulations, the irreducible degree-n factor removes the cubic loss in the local point count. Using the inherited chart/counting lemmas of A40/A50/A138, in particular [A138 Section 2](horizontal-slope-pivot-agent138.md), high-V nonhorizontal masks have bounded multiplicity, terminal aggregate <=L^2, and the rho=0 estimate is

    O(q^(k-2) h^eps U^(n-1) V^(n-3) L^4)
      = O(q^(k-2) h^eps U^(n-5) V^(n+1)),

where L=V/U, n>=5, and U,V are the dyadic chart scales. This is at most O(q^(k-2) h^(2n-4+eps)). The inherited low-V estimate also has exponent at most 2n-4 for n>=5. Thus the qualifying nonhorizontal population has the sharp prescribed-deficit frequency exponent 2k-6, conditional on those earlier geometry/counting lemmas, with no new coefficient-height loss. Horizontal masks already have the stronger full-population theorem of A66; we do not claim new horizontal counting progress.

An explicit sampled nonstar fan with two positive imbalances: k=6, h=168, rows
```
(-19,28),(26,28),(32,9),(-50,-19),(-26,-32),(37,-14)
```
and oriented minimum rays
```
(-1,-1),(0,-1),(1,-3),(1,-2),(1,-1),(1,0),(2,-1).
```
For rows 0,5 the exact frozen projection is G(0)+G((-1,3).x)+G((-2,1).x), before subtracting D. This is a diagnostic example under the sampler's genericity checks, not a substitute for the full chart hypotheses of the theorem.

The reproducible [exact diagnostic](../sims/separated_binomial60.py) checks the critical coefficient formulas and compares every rooted restriction against the literal Euler terms on seeded sampled fans for k=6,7,8,9. Sampling does not establish a universal mask classification. Remaining: incomplete masks with three or more independent residual forms, roots not admitting a qualifying transfer, and even-degree two-minimum arithmetic. No unrestricted exponent improvement, independent ACCEPT, priority clearance, or original-count increment is claimed.
