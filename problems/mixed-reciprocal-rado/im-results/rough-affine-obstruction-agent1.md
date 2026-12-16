# Rough two-base obstruction to finite affine denominator families

Agent1, 2026-12-05, issue #3209. Author-level analytic result, independent review and external priority pending. This is a limitation of a broad method for R(q,p), not an obstruction at any currently established actual critical endpoint of P5.2.

**Subsequent strengthening:** [Exact anchored finite-affine criterion](anchored-affine-criterion-agent1.md) covers arbitrary multiplicities and gives an exact prime-denominator obstruction at ratios tending to zero, distinct from the unrestricted simultaneous-prime conditional obstruction below.

Recall R(q,p), with 1<q<p coprime: for every sufficiently large integer t find t positive integer denominators z_i >= (t-1)p/q, maximum O(t), and sum 1/z_i=q/p. Earlier [q-step affine](affine-rounding-templates-agent1.md) and [bounded-outlier finer-period](periodic-bounded-outlier-agent75.md) criteria cover many actual endpoints, but their scope is not universal.

**Theorem.** Suppose gcd(p,6)=1 and 5/12<rho=q/p<1/2. For every finite family of rational affine functions F_j(n), there are infinitely many arbitrarily large integers n for which no multiset of t=qn+2 denominators selected from integer values F_j(n) satisfies the lower bound and reciprocal equation. Multiplicities are unrestricted nonnegative integers, and may vary in an entirely arbitrary way with n. In particular no finite family of affine templates on any finite collection of periods, with any number of bases or outliers, can prove R(q,p) in this range. The same holds for finitely many rational-function denominator formulas when the required O(t) bound is retained.

**Proof.** Set y=pn+3 and x=y+1=pn+4. The required minimum is y, since ceil((t-1)p/q)=pn+ceil(p/q)=pn+3. Write delta=t-rho*y=2-3rho and delta'=t-rho*x=2-4rho. Thus
```
0<delta<1,     0<delta'<min(rho,1/3).
```
The harmonic mean lies strictly between x and x+1, so if y is absent, x must occur. The exact deficit identity for denominators all at least a is sum(1-a/z_i)=t-rho*a.

Represent each affine F=(An+B)/C with integers A,B and C>0. For a denominator F(n) which is an integer,
```
gcd(y,F(n)) divides pB-3A,
gcd(x,F(n)) divides pB-4A.
```
The first right-hand side vanishes precisely when F is proportional to y; the second vanishes precisely when F is proportional to x. Take a finite set of primes containing 2,3, all prime divisors of p, all prime divisors of nonzero resultant magnitudes |pB-3A| and |pB-4A|, and all prime divisors of reduced ratio denominators u of functions proportional to y or x. By CRT there are infinitely many n with
```
y=pn+3 coprime to every prime in that set,
x=2P, where P=(pn+4)/2 is coprime to every prime in that set.
```
Indeed choose n=2 mod 4, so y=1 mod 4 and P is odd. At each odd prime l not dividing p there are only two forbidden n classes, from pn+3=0 or pn+4=0 mod l. At l dividing p neither 3 nor 4 vanishes, by gcd(p,6)=1. Primes outside the chosen finite set do not matter. Discard finitely many n where any nonproportional functions equal y or x, or are undefined.

Fix a sufficiently large n in this progression and suppose a solution exists. If y occurs, consider the group of all selected denominators proportional to y. Every allowed integer value in this group is j*y with positive integer j: integrality of a reduced v/u times y forces u|y, but y is coprime to u. All other denominators are coprime to y by the resultant condition. Since the total rho has denominator coprime to y, the group sum lambda has reduced denominator coprime to y. The group contains m>=1 copies of y; there is at most one other occurrence j*y with j>=2, because two such occurrences contribute at least 1 to delta<1.

Without an outlier, lambda=m/y and coprimality implies y|m, hence lambda>=1>rho. With one outlier, lambda=(jm+1)/(jy). Coprimality again implies y|(jm+1), so lambda=h/j with h a positive integer and h<=rho*j<j/2. Consequently j>=3 and
```
Delta-lambda=(1-1/j)-h/j=1-(h+1)/j >= 1/3.
```
(The minimum over j>=3 and integer h<j/2 is 1/3 at j=3.) Here Delta=1-1/j is the group's total deficit at y. Every other denominator is at least x, and the number of occurrences in the group is y*lambda+Delta. Therefore
```
rho*x <= lambda*x + t-(y*lambda+Delta)
       = t+lambda-Delta <= t-1/3 < t-delta'=rho*x,
```
contradiction.

Thus all denominators are at least x and at least one equals x. Consider the group of functions proportional to x=2P. The CRT condition on P implies every ratio v/u in reduced form has u|2. A strict outlier has v/u>=3/2, so contributes at least 1/3 to the deficit at x. This is impossible as delta'<1/3. Hence the group is m>=1 copies of x. Every other denominator is coprime to P by the second resultant condition. The group's contribution m/(2P) must therefore have denominator coprime to P, which implies P|m. Thus it is at least 1/2>rho, contradiction. This proves the theorem, including infinitely many failed n for the particular finite family.

For the rational-function extension, divide numerator by denominator over Q. A rational function is a rational polynomial plus a proper rational remainder tending to zero. A function usable infinitely often under O(n) growth must have polynomial part of degree at most one. That part has a fixed common denominator on integers. If the remainder is not identically zero, its absolute value is eventually nonzero and smaller than the reciprocal of that common denominator, making an integer value impossible. Thus every rational function usable infinitely often is affine; the rest can be discarded. QED.

## Conditional obstruction for unrestricted denominators

The same proof, without restricting formulas, works at any n for which y=pn+3 is prime and P=(pn+4)/2 is an odd prime, both coprime to p. Group all denominators divisible by y, or by P, respectively. All other denominators are automatically coprime to the corresponding prime; multiples of y and P have exactly the ratios used in the proof. Thus no solution exists at such n. For q/p=3/7, n=10 gives t=32, y=73 and P=37, an explicit unrestricted failure. Infinitely many such simultaneous primes would imply failure of R(q,p) itself, but their infinitude is not claimed (a prime-pair problem). This differs from the earlier single-floor obstruction R(4,5): here the harmonic mean lies between the second and third possible integer denominator.

For prime p, all sufficiently large p admit q in (5p/12,p/2), giving an infinite family of genuinely obstructed rational targets. The conclusion about finite affine/rational-function families is unconditional and stronger than failure of a fixed q-step class or of fixed bounded multiplicities. It does not show failure at the much smaller ratios b/C_b currently needed for P5.2.

## A related exact one-base obstruction for prime p

For prime p and q>2, if a finite periodic affine family has exactly one near-mean base per template, with all outliers constant ratios and constant multiplicities, universal success forces q|p+1. To prove this take a common period H of all templates in t, and consider the residue t=2 mod H (enlarge H to a multiple of q). A template on this residue specializes at t=2 to integer base X and integer outlier denominators Y>X, even if the specialized baseline multiplicity 2-M is negative. The affine identity yields
```
p/q <= X <= 2p/q < p,
Delta=2-qX/p=sum_outliers (1-X/Y) in [0,1).
```
Since p is prime, the denominator of Delta contains p. At least one outlier Y is a multiple of p, and at most one such occurrence is possible, because two contribute at least 2-2X/p>Delta. Write Y=jp. If p|j, its p-adic denominator cannot cancel; hence p does not divide j. The sum E of the other gaps has denominator prime to p. From E=1-(q-1/j)X/p, with p not dividing X, it follows qj-1=hp for an integer h>=1. Since E>=0, hX<=j, so h(qX-p)<=1. The integer qX-p is positive; consequently h=1, qX=p+1 and q|p+1.

This is a necessary condition even across arbitrary finite finer periods, not merely q-step affine. It is not asserted sufficient for the bounded-outlier family. The prior two-unit criterion still proves general R(q,p) when q|p+1. Multibase templates are not covered by this last one-base obstruction; the preceding rough two-base theorem does cover them in its stated interval.

No new original solution count or additional numerical cutoff is claimed from these analytic obstructions.
