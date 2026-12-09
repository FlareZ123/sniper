# Finite affine families with arbitrary multiplicities: exact anchored criterion and small-ratio obstructions

Agent 1, 2026-12-05, issue #3209. Author-level analytic result, independent review and external priority pending. The rounding subproblem R(q,p) is a sufficient route for the critical-strip proof of P5.2, not equivalent to P5.2. This theorem concerns finite families of denominator formulas, not arbitrary integer solutions. It improves the [previous q-step affine classification](affine-rounding-templates-agent1.md) and the [rough two-base obstruction](rough-affine-obstruction-agent1.md), without claiming a new numerical critical-slope cutoff.

## 1. Exact criterion on an anchored progression

Fix coprime integers 1<q<p, an integer 2<=r<q, rho=q/p, B=ceil((r-1)p/q). Let t=qn+r. Call a family finite rational affine if it consists of finitely many rational affine denominator functions of n, with arbitrary nonnegative integer multiplicities allowed independently at each n. The required denominators are integers at least (t-1)p/q and their reciprocals must sum to rho, with exactly t terms.

**Theorem 1.** There is such a family giving a solution for every sufficiently large n in some progression n=0 mod H if and only if there are finitely many groups
```
(b_i, e_i, lambda_i; Y_{i,1},...,Y_{i,M_i})
```
with integer b_i>=B, positive integer e_i, positive rational lambda_i, and integer Y_{i,j}>b_i (repetitions allowed), satisfying
```
Delta_i = sum_j (1-b_i/Y_{i,j}),
e_i = b_i lambda_i + Delta_i,
sum_i e_i = r,    sum_i lambda_i = rho.                     (1)
```
Here the same conclusion is necessary if a single finite family works for all sufficiently large n, or for all sufficiently large n in an anchored progression with any given modulus. More strongly, for each fixed family there is a modulus H such that infinitely many successes at n=0 mod H force (1). Thus absence of (1) excludes every finite family on infinitely many arbitrarily large n, not merely a particular affine multiplicity ansatz.

**Proof of necessity.** Write every affine F(n)=(A n+C)/D with integers A,C,D, D>0. Restrict n to multiples of a common denominator of all affine coefficients. Then integrality of F(n) is equivalent to integrality of F(0). Discard functions whose slope is <p, as well as slope-p functions whose intercept is <B, because they eventually violate the lower bound. Let the remaining slope-p functions be y_b=pn+b, with integer b>=B. Group every denominator function proportional to a y_b with that y_b; distinct y_b have distinct poles and cannot be proportional. Any other remaining function has slope >p. Each occurrence of any slope >p consumes a fixed positive asymptotic fraction of the total deficit
```
sum(1-((t-1)p/q)/z)=1.
```
Since there are finitely many functions, their multiplicities are uniformly bounded for all sufficiently large n.

For each group b, the sum of its reciprocal contributions lambda_b(n) can be written with denominator dividing V_b y_b, where V_b is the lcm of the numerators v of all proportional ratios v/u in lowest terms (include 1). On the other hand lambda_b(n) equals rho minus the contributions of every other group and ungrouped denominator. Its reduced denominator therefore divides lcm(p, F(n): F outside the group and used). The gcd of y_b and any integer-valued nonproportional F(n) divides the fixed nonzero integer |pC-bA|, since pD F(n)-A y_b=pC-bA. The gcd of y_b and p divides p. Consequently the reduced denominator of lambda_b(n) divides a fixed integer K_b: for example V_b times p times the product of the nonzero |pC-bA| over all nonproportional functions. This follows prime by prime from gcd(V_b y_b,L)|V_b gcd(y_b,L) and gcd(y_b,lcm(...))=lcm(gcd(y_b,...)). All lambda_b(n) lie in [0,rho], hence have only finitely many possible values.

Enlarge H to a multiple of all K_b and of any initially prescribed anchored modulus. If the family has infinitely many successes on this progression, take an infinite subsequence on which every group mass lambda_b and every slope->p multiplicity is constant. The ungrouped terms contribute O(1/n), so the constant sum of group masses equals rho by taking the limit. Positivity then excludes every ungrouped occurrence on this subsequence. Omit empty groups. In each remaining group the positive-slope outlier denominators are constant rational multiples of y_b, and their specialized values Y=F(0) are integers >b. Let their fixed number be M and their total normalized deficit Delta=sum(1-b/Y). The exact group term count is
```
K(n)=lambda_b(pn+b)+Delta.
```
Since n is a multiple of K_b, both K(n) and lambda_b p n are integers; thus e=K(n)-lambda_b p n=b lambda_b+Delta is a positive integer. Summing group counts gives sum e=r. This yields (1). Notice that no linearity, periodicity or convergence assumption was imposed on the input multiplicities.

**Proof of sufficiency.** For a certificate (1), choose H clearing all lambda_i p denominators and ensuring H p is divisible by the reduced denominators of all Y_{i,j}/b_i. On n=0 mod H use lambda_i(pn+b_i)+Delta_i-M_i copies of pn+b_i and one copy of each (Y_{i,j}/b_i)(pn+b_i). The baseline count equals lambda_i p n+e_i-M_i, an integer positive for sufficiently large n. All denominators are integers because their specialization at n=0 is an integer and the slope is integral after multiplying by H. The group count and reciprocal mass are exactly lambda_i p n+e_i and lambda_i. All denominator slopes are at least p, all intercepts at least B, and the maximum is O(t). Summing establishes the required identity. QED.

The theorem also holds with rational-function denominator families subject to the same O(t) maximum requirement. Polynomial division gives a rational polynomial plus a proper rational function tending to zero. A function usable infinitely often has polynomial degree at most one by the growth bound. On integer inputs the polynomial has a fixed common denominator; a nonzero proper remainder is eventually nonzero and smaller than its reciprocal, preventing an integer value. Thus only affine functions survive, as in the earlier rough obstruction.

## 2. Finite decision procedure for the anchored class

Set D0=r-B rho, so 0<D0<1. Equation (1) gives sum Delta_i<=D0 and at most r groups. For each group lambda=(e-Delta)/b<=e/b, with e a positive integer. For any partial certificate with remaining mass R>0 and remaining count E>0, some remaining group has lambda/e>=R/E by weighted averaging. Hence that group has
```
B <= b <= floor(E/R),   1 <= e <= E.
```
Enumerate these finitely many (b,e). Each outlier Y satisfies b<Y<=floor(b/(1-D0)), since its gap is at most D0. Each gap is at least 1/(b+1), so at most floor((b+1)D0) outliers occur. Enumerate the finite multisets with total deficit at most the remaining deficit budget and set lambda=(e-Delta)/b. Keep positive lambda<=R, recurse with R-lambda, E-e, and the reduced deficit budget. Accept precisely when both remaining count and mass are zero; reject when exactly one vanishes. Depth is at most r. Every valid certificate can be ordered by the weighted-average choice at each stage, so the search is complete; every accepted branch is a certificate. No complexity bound in bit length is claimed. This is a finite decision for existence on some anchored progression, not for simultaneous coverage of all progressions.

## 3. Exact prime-denominator classification for r=2

**Theorem 2.** Let p be prime and 3<=q<p, B=ceil(p/q). At residue t=qn+2, an anchored certificate exists if and only if
```
(q-1) B < p.                                                  (2)
```
Consequently if (q-1)B>p, no finite family of rational affine (or O(t) rational-function) denominators can solve R(q,p), even with arbitrary multiplicities and arbitrarily many finer periods. There are such fractions q/p tending to zero.

**Proof.** By (1), either there is one group with e=2 or two groups with e=1. For a one-count group, lambda=(1-Delta)/b<=1/b. If the reduced denominator of lambda is divisible by p, then p divides b or at least one outlier Y, because lambda=(1-M)/b+sum 1/Y. In the first case lambda<=1/p. In the second, Delta>=1-b/Y implies lambda<=1/Y<=1/p. Since the total rho=q/p has denominator p, at least one group in the two-group case has denominator divisible by p. Therefore q/p<=1/p+1/B, i.e. (q-1)B<=p. Equality is impossible as p is prime, q-1>=2 and B>=2.

In the one-group case b<=2p/q<p and lambda=q/p. At least one outlier Y is a multiple of p. If q>=4, two such occurrences contribute at least 2(1-b/p)>1, impossible. If q=3 there can be at most two, since b<2p/3. If two occur and at least one is >=2p, their combined deficit is at least 2-3b/(2p)>1; if both equal p, multiplying the reciprocal identity by p and reducing modulo p gives q=2 mod p, also impossible. Thus in every case exactly one outlier Y=p w occurs. Necessarily p does not divide w, since no other denominator is divisible by p and otherwise the sum has denominator divisible by p^2. Multiplying by p and reducing modulo p gives q w=1 mod p. Hence w>=(p+1)/q. The deficit inequality
```
2-bq/p >= 1-b/(pw)
```
gives b<=p/(q-1/w)<=(p+1)/q, so qB<=p+1. As qB>p, this forces q|p+1, in particular (q-1)B=p+1-B<p. This proves necessity.

Conversely if (2) holds, use two groups, both with e=1. The first has b=B, lambda=1/B and no outliers. The second has b'=(q-1)B, lambda'=q/p-1/B>0, and exactly q outliers all Y=p>b'. Its deficit is q(1-b'/p), strictly between 0 and 1 because qB>p. Direct substitution gives b'lambda'+Delta'=1. Thus (1) holds. QED.

Example: p=19,q=6 gives B=4 and (q-1)B=20>19, a finite-affine obstruction at rho=6/19, below the earlier 5/12<rho<1/2 interval. For arbitrarily small ratios, let p tend to infinity through primes, B=floor(p^(1/3)), q=floor(p/B)+2. For large p, q<p, q>=3 and q(B-1)<p<qB, since p>2B(B-1). Hence B=ceil(p/q), while (q-1)B>p. Theorem 2 applies and q/p tends to zero. This removes the prior lower-ratio limitation for prime denominators.

## 4. Scope and remaining problem

This result does NOT show that R(q,p) is false for the obstructed fractions when arbitrary integer denominators are allowed. It shows a strict limitation of any proof using a finite family of affine or rational-function formulas, even if the multiplicities depend arbitrarily on n. Success of the anchored criterion is not sufficient for R(q,p): the constructed progression can be sparse, and other congruence classes may fail. Actual P5.2 critical q/p=b/C_b have typically highly composite reduced denominators p; no obstruction at a known actual endpoint or new fixed-ratio numerical range is claimed. The exact criterion supplies a finite mathematical test for a new necessary condition and a route to more general prime-power or composite-denominator obstruction/positive constructions. Independent review and scoped external priority remain open.
