# General centered scalar: two large-factor obstructions and exponential rank separation

Agent 72, 2026-12-10, issue #4276. Author-level analytic partial result; independent review and external priority not completed. No original-problem count. This note does not assume an affine digit or a prime factorization of (p-1). It uses the necessary centered orientation from [A22](elementary-primary-complement-agent22.md), original blob `67f19498b18c02c2c4643530255d9c02a123cce2`, and the stronger valuation in [A22's all-rank modular cover](elementary-central-all-rank-modular-agent22.md), blob `e456899caeefea10b069fb25bcb057fc17379b64`.

## Results

Let p,d be distinct odd primes, p>=5, h=R-1>=2, m=d*p^h. Suppose there is an oriented centered scalar root:
```
2 <= u <= p-2, 1 <= l < m, d|l, d^2|u,
p-1 | u(u-1)(d-1)(d-2),
u(u-1)(m-1)(m-2)=(p-1)l((p+2u)m-4u-2pl).
```
Put E=u(p-u)/(p-1)=e/c in lowest positive terms, w=pl+u, U=4w-m(p+2u), D=p^2+4E(p+1). The following necessary conditions hold.

1. Neither E nor D is a rational square; c divides (d-1)(d-2) and d^2 divides e. The oriented w is uniquely determined by the p-adic square-root branch at precision p^R: w/d in (0,p^R), c(w/d)^2=e/d^2 mod p^R, w/d=u/d mod p.
2. If a positive Q divides both m-2 and l-epsilon, epsilon in {0,1}, then g=(m-2)/Q>=d+2 and
```
Q < (5/4)*sqrt(c)*p^(R/2).
Q < (1/4)*sqrt(c)*p^(R/2) if sign(U)=2*epsilon-1.
```
For B=(m-2)/gcd(m-2,p-1), every prime power dividing B must go wholly into one of the two consecutive factors l,l-1. Thus B must have a coprime two-factor split whose factors satisfy the corresponding asymmetric upper bounds. In particular **all ranks are excluded whenever m-2 is a prime power** (the elementary cofactor argument works also at R=2), or whenever any prime-power divisor of B exceeds the general upper bound. These are unbounded factorization classes of p,d,R, independent of the affine digit theorem.
3. If Q divides m-1 and l, then g=(m-1)/Q>d and Q<sqrt(c)*p^(h/2). If Q divides m-1 and p-2w, then Q<(5/4)*sqrt(c)*p^((h+2)/2). In particular all ranks are excluded when m-1 is a power of two, or when the effective two-part of (m-1)/gcd(m-1,p-1) has cofactor at most d in m-1. More general large prime-power divisors of m-1 give exclusions via the allocation rule below.
4. **Exponential rank separation:** for fixed p,d,u, if p>16d and two centered roots occur at ranks S>R>=4, then S>=2R-1. Hence all possible ranks >=4 for one digit profile have logarithmic counting function; there is at most one in each interval [R,2R-2] starting at an occupied rank R. The condition p>16d is automatic for every residual prime p>100000 because d^2<=p-2. This theorem concerns potential roots, not an assertion that any exist.

The factor inequalities can be made profile-independent by replacing c with (d-1)(d-2), or tested exactly by squaring positive quantities. For a fixed digit profile the smaller c is preferable.

## 1. General norm and the first two p-adic digits

Write A=u(u-1)/(p-1)=u-E. The divisibility hypothesis implies c|(d-1)(d-2), since E=u-A. The denominator c is coprime to p and d (it divides both p-1 and (d-1)(d-2)); the strong d-adic valuation v_d(u)>=v_d(p-1)+2 gives d^2|e. Alternatively this last divisibility follows directly from the scalar valuation: its RHS contains (p-1), l, and the final bracket, which is divisible by d, while u-1,m-1,m-2 are d-units. Also 0<E<=p^2/(4(p-1)), p>=d^2+2>=11 and d|w.

Exact expansion of the scalar, multiplied by p/(p-1), gives
```
F=2(w^2-E)+m((p+2)E-(p+2u)w)+p*A*m^2=0.
U^2-E*(4-m(p+2))^2 = -m^2*p^2*(E-1).
U^2=p^2*m^2+4E*(m-2)*((p+1)m-2)
   =D*m^2-8E*(p+2)*m+16E.
```
All rational congruences below are in the localization with denominators coprime to p. Reduction of the original scalar modulo p gives 2u(u-1-2l)=0, so 2l=u-1 mod p. Since E=u^2+p*u(u-1) mod p^2,
```
(p+2)E-(p+2u)w = p*u*(3u-3-2l) = 2p*u*(u-1) mod p^2.
```
Thus
```
w^2-E = -m*p*u*(u-1) mod p^(h+2).     (1)
```
In particular its p-valuation is exactly h+1. As w=0 mod d and d^2|e, the integer c*w^2-e is divisible by d^2*p^(h+1). Since w in (0,pm), division by d gives the unique integer square-root branch stated in Result 1: any two such residues congruent to u/d modulo p have difference divisible by p^(h+1), by factoring their square difference and using that their sum is a p-unit. No existence of a scalar root follows from this necessary branch condition.

For the real estimates, m>=363 and the discriminant gives
```
pm < |U| < (297/200)*pm,
```
since U^2/(p^2*m^2)<1+(p+1)/(p-1)<=11/5<(297/200)^2.

## 2. Two rational-square obstructions (structural, not additional digit exclusions)

If E=(s/t)^2 is a reduced rational square, t>0, then t^2|c, hence t<=d-1<sqrt(p)-1. Modulo p we have s=+/-t*u; choose the sign so s=t*u mod p. Since E<min(u,p-u), both >=2, |s|<t*min(u,p-u). Thus s=t*u-j*p with 0<j<t. Substitution in (p-1)s^2=t^2*u(p-u) gives
```
x=2t*u-t-2j*(p-1),
x^2=t^2+4j(t-j)(p-1).
```
Then (x-(t-2j))(x+(t-2j))=4j(t-j)p is nonzero and divisible by p, whereas each factor has absolute value at most t*(sqrt(p)+1)<p. Contradiction.

If D=(s/t)^2 is a reduced rational square, take s>0; again t<=d-1 and 4t<p. With v=+/- (p-2u), we have (p-1)s^2+(p+1)t^2*v^2=2p^3*t^2. Choose the sign of v so s=t*v mod p. Since p<s/t<2p and |v|<=p-4, write s=t*v+j*p, 0<j<3t. Then
```
x=2t*v+j*(p-1),
x^2=(4t^2-j^2)*p^2+j^2.
```
For j>2t the RHS is negative, since j<3t<p; j=2t forces v=-p or -p+2, both impossible. For 0<j<2t, the product (x-j)(x+j)=(4t^2-j^2)p^2 is nonzero. Its factors differ by 2j<p, so one is divisible by p^2, but both have absolute value <2t(p+1)<p^2. Contradiction. These nonsplit statements already hold for the arithmetic profile, before testing the full scalar, so must not be counted as extra excluded admissible profiles.

## 3. m-2 factors: exact valuation and a balanced divisor condition

Let Q|m-2, Q|l-epsilon, write g=(m-2)/Q and l=jQ+epsilon. Since d|l and 1<=l<=m-d, we have 1<=j<g and 2j=g*epsilon mod d. The cofactor g is odd and coprime to d. For epsilon=0, d|j; for epsilon=1, 2j-g is a nonzero odd multiple of d, with absolute value <=g-2. Both cases force g>=d+2. This argument works for h>=1.

Set z=g*u+p(g*epsilon-2j), so g*w=p*j*m+z, d|z. Put K=c*z^2-e*g^2. Equation (1) and the difference-of-squares expansion give
```
K = -c*m*p*g*u*(g(u-1)+2j) mod p^(h+2).
```
Also 2g*l=g*(u-1) mod p and g*l=j(m-2)+g*epsilon imply 2j=g*epsilon-g*(u-1)/2 mod p. Consequently g(u-1)+2j=g*(u-1+2epsilon)/2 mod p, a p-unit. Therefore v_p(K)=h+1 and d^2|K, giving |K|>=d^2*p^(h+1).

The exact linear identity
```
g*U=(2epsilon-1)*g*p*m-2(m-2)*z
```
and the real estimates in Section 1 imply |z|<(5/4)*g*p: indeed (497/400)*(363/361)<5/4. When sign(U)=2epsilon-1, the stronger |z|<(1/4)*g*p holds by (97/400)*(363/361)<1/4. Since E<=p^2/(4(p-1))<p^2/16, these give |K|<(25/16)*c*g^2*p^2 in general, and |K|<(1/16)*c*g^2*p^2 for the aligned sign. Comparison with the nonzero integer lower bound yields respectively
```
g>(4d/(5sqrt(c)))*p^((h-1)/2),
g>(4d/sqrt(c))*p^((h-1)/2).
```
As Q=(m-2)/g, these are precisely the two claimed factor bounds.

Reducing the scalar modulo m-2 gives m-2|(p-1)l(l-1) (the factor 2p is a unit modulo the odd m-2). Set G=gcd(m-2,p-1)=gcd(d-2,p-1)<d and B=(m-2)/G. Then B|l(l-1), and gcd(l,l-1)=1. Put B0=gcd(B,l), B1=gcd(B,l-1); B0B1=B and gcd(B0,B1)=1. One factor must be <(1/4)sqrt(c)*p^(R/2), the other <(5/4)sqrt(c)*p^(R/2), and both cofactors in m-2 at least d+2. This is a finite divisor-interval obstruction, not merely a prime-power test. If m-2 is a prime power, B is a prime power >1 and must divide one consecutive factor with cofactor G<d, contradiction. The same argument excludes any effective prime power Q of B having cofactor at most d+1, in every rank R>=2.

## 4. m-1 factors: one stronger valuation and a second allocation rule

If Q|m-1 and Q|l, write g=(m-1)/Q and l=jQ. Here d|j and 1<=j<g, so g>d. Put z=g*u-p*j, then g*w=p*j*m+z and d|z. As in Section 3, K=c*z^2-e*g^2 satisfies
```
K = -c*m*p*g*u*(g(u-1)+2j) mod p^(h+2).
```
But now 2j=-g*(u-1) mod p, so p^(h+2)|K. Nonsquareness of E ensures K is nonzero. Also d^2|K and |z|<g*p (both u and p*j/g lie strictly between 0 and p), hence d^2*p^(h+2)<=|K|<c*g^2*p^2. Thus g>(d/sqrt(c))*p^(h/2) and Q<sqrt(c)*p^(h/2).

If Q|m-1 and Q|p-2w, write j=(p-2w)/Q and z=g*p+j. Then 2g*w=z-j*m, d|z, and z=j=2g*u mod p, a p-unit. For K=c*z^2-4e*g^2, expand z=2g*w+j*m and use (1) to obtain K=4c*g*u*j*m mod p^(h+1). Thus v_p(K)=h. Since |z|=g*|pm-2w|/(m-1)<g*p*m/(m-1)<(5/4)*g*p, we have d^2*p^h<=|K|<(25/16)*c*g^2*p^2. This gives Q<(5/4)*sqrt(c)*p^((h+2)/2).

Reduce the original scalar modulo m-1: B=(m-1)/gcd(m-1,p-1) divides l*(p-2w). Their gcd divides p-2u. For any prime power q^a dividing B, write b=v_q(p-2u); if a>b, the effective power q^(a-b) divides one of the two factors, by adding the two valuations and bounding their minimum by b. Hence if this effective power exceeds both bounds above there is no root. For q=2, p-2w is odd, so the entire two-part of B must divide l and the stronger bound/cofactor test applies. In particular m-1 a power of two is impossible even at R=2: the effective two-part is >1 with cofactor gcd(m-1,p-1)=gcd(d-1,p-1)<d.

## 5. Exponential rank separation

Fix p,d,u satisfying the hypotheses, and suppose centered scalar roots exist at S>R>=3. Let m=d*p^(R-1), t=p^(S-R), and write w_R,w_S. By uniqueness of the p-adic branch, w_S-w_R=m*p*j for an integer j. From (1) at rank R and divisibility at rank S,
```
2j=u-1 mod p.     (2)
```
Indeed the difference of the squares is m*p*u*(u-1) mod p^(R+1), and is also 2m*p*u*j mod that modulus.

Define D_R=D-8E*(p+2)/m+16E/m^2 and D_S by replacing m with t*m. Both square roots lie in (p,sqrt(D)). Let sigma_R, sigma_S be the signs of U_R,U_S. The exact integer
```
B=4p*j-(t-1)(p+2u)
 = t*sigma_S*sqrt(D_S)-sigma_R*sqrt(D_R)
```
is close to k*sqrt(D), where k=t*sigma_S-sigma_R is a nonzero integer. Rational nonsquareness of D makes H=c*B^2-k^2*c*D a nonzero integer. Rationalizing each square-root difference gives
```
|B-k*sqrt(D)| < 8E*(p+2)/(p*m),
|B|+|k*sqrt(D)| <= 2(t+1)*sqrt(D).
```
Using E<=p^2/(4(p-1)), sqrt(D)<3p/2 and p>=11, obtain
```
0<|H|<8c*p^2*(t+1)/m.       (3)
```
Reduction mod p gives p|H: B=2u mod p, k^2=1 mod p, D=4u^2 mod p. If S-R>=2, t=0 mod p^2, so (2) gives B=2u+p*(2u-1) mod p^2, while D=4u^2+4p*u*(2u-1) mod p^2 and k^2=1 mod p^2. Hence p^2|H. The same divisibility holds when S-R=1 and sigma_R=sigma_S, since then B=2u-p mod p^2 and k^2=(p-1)^2.

Now assume p>16d, so 16c<d*p. If R>=4 and S-R=1, even the weaker |H|>=p and (3) force m<8c*p*(p+1)<16c*p^2<d*p^3<=m, impossible. If 2<=S-R<=R-2, the stronger |H|>=p^2 forces m<8c*(t+1)<=16c*p^(R-2)<d*p^(R-1)=m, again impossible. Thus S-R>=R-1. At R=3 and S=4 the same-sign case is also excluded by p^2|H; the opposite-sign pair is not excluded by this argument.

## Scope and reproducibility

This is an unrestricted-digit theorem in rank R>=3, with the specified elementary prime-power factorization corollaries also valid at R=2. It does not rely on the affine norm certificate or enlarge its prime/rank cutoff. The p-adic identities, exact discriminant, rational square transformations and rank-difference identities are checked in [GeneralScalarGap72.lean](../sims/GeneralScalarGap72.lean), 14 named theorems under Lean 4.36.0-rc2, standard axioms only, no sorryAx. The inequalities, valuation arguments and group reduction are analytic, not fully Lean-formalized. In particular the nonsplit statements and rank separation do not by themselves exclude all individual ranks. The balanced factor-splitting conditions are genuine extra obstructions, but highly composite profiles can satisfy them. The general smooth p-1 and large-rank case remains open.
