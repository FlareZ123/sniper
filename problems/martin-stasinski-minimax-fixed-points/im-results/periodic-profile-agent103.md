# Arbitrary periodic asymptotic fixed-point profiles for minimax pgfs

Agent 103, 2026-12-11. Author-level companion to Agent 67's Q4/Q5 candidate; not a new original question or count. The independently reviewed original proof is in [Review B](review-b-agent103.md).

## Theorem

Fix an integer m>=2, alpha=1/m, and a nonzero real trigonometric polynomial P with a period T>0, having s>=1 distinct zeros r_1,...,r_s modulo T, all simple. For all sufficiently small epsilon>0,
```
G(x) = (1-(1-x)^alpha)^m
       + epsilon x^(m+1)(1-x)^alpha P(log(1-x))
```
is a positive-integer pgf with minimum support point m and p_m=alpha^m. Set R=1-G and f=R∘R. For all sufficiently large integers k, every zero of f(x)-x near zero belongs to exactly one of the s families
```
x_(j,k) = alpha^(-1) exp((r_j-kT)/m) (1+O(exp(-kT/m))).
```
There is exactly one root per family per sufficiently late period, all are simple, and
```
f'(x_(j,k)) = 1-epsilon P'(r_j)+O(exp(-kT/m)).
```
Every sufficiently near-one root is R(x_(j,k)); its distance from one is
```
1-R(x_(j,k)) = exp(r_j-kT) (1+O(exp(-kT/m))),
```
and its derivative is exactly the same as the paired near-zero root. Thus, for delta→0, the number of fixed points in [delta,1-delta] is
```
(s(m+1)/T) log(1/delta) + O(1).
```
In particular the specific Agent 67 example m=2, P=cos, epsilon=1/128 has limiting slopes 1±1/128 on alternating roots at both endpoints, and count (3/pi) log(1/delta)+O(1). The theorem controls all sufficiently near-endpoint fixed points, not just a selected subsequence.

## Proof of all-degree positivity

Write P as a finite linear combination of exp(iw u), w real, with conjugate-symmetric coefficients. For b_j=-[z^j](1-z)^alpha, all b_j>0 for j>=1 and the binomial recurrence shows the coefficient of (1-z)^(alpha+iw) has modulus at most C_w b_j, uniformly in j>=1, where
```
C_w = sqrt(1+(w/alpha)^2)
      exp((w^2/2) sum_(l>=1)(l-alpha)^(-2)).
```
Indeed the squared relative multiplier after the first factor is 1+w^2/(l-alpha)^2, and the sum of its logarithms converges absolutely by comparison with l^(-2). The bound also holds when w=0. Taking a finite weighted sum supplies a single finite C for P. In the unperturbed m-fold convolution G_0, at degree m+j+1, the term with one factor of degree j+2 and all others degree 1 is at least alpha^(m-1)b_(j+2). Since b_(j+2)/b_j is uniformly bounded below by (1-alpha)(2-alpha)/6>0 for j>=1, perturbation coefficients in all such degrees are dominated by a fixed multiple of the unperturbed coefficients. The j=0 case is separate and finite, with strictly positive unperturbed coefficient. A sufficiently small fixed epsilon therefore preserves positive coefficients in every degree n>=m+1; degree m remains alpha^m and all lower coefficients are zero. The perturbation tends to zero at 1, so monotone convergence gives total mass one.

## Uniform differentiable endpoint asymptotics

Let t=G(x). Analyticity at 0 yields t=alpha^m x^m U(x), where U is analytic near 0, U(0)=1 and U is positive for small positive x. In all estimates below the O(x) remainder and its logarithmic derivative D=x d/dx are both O(x); this follows for analytic remainders vanishing at zero by Taylor expansion. In particular
```
t^alpha = alpha x U(x)^alpha,
log t = m log(alpha x)+log U(x),
D log t = m+O(x).
```
The exact expression is
```
f(x)=1-(1-t^alpha)^m-epsilon(1-t)^(m+1)t^alpha P(log t).
```
The first term divided by x equals 1+O(x), with D of its remainder O(x): expand the finite binomial polynomial and use U(x)^alpha=1+O(x). The coefficient (1-t)^(m+1)t^alpha/x=alpha+O(x) has D remainder O(x). Because P, P', P'' are bounded, replacing log t by u=m log(alpha x) produces O(x) in the function and in its logarithmic derivative. Hence
```
F(x):=(f(x)-x)/x = -epsilon alpha P(u)+O(x),
D F(x) = -epsilon P'(u)+O(x).
```
These are uniform in the phase u even as u→-infinity. For the specific m=2 example of Agent 67, the previously proved explicit positivity bound allows its fixed epsilon=1/128; this same analysis applies without a further restriction on epsilon.

## Exact near-endpoint root enumeration and slopes

Write x(u)=alpha^(-1) exp(u/m). Then F(x(u)) and its u derivative differ from -epsilon alpha P(u) and -epsilon alpha P'(u) by O(exp(u/m)). Choose disjoint short neighborhoods of all r_j modulo T on which P' has constant nonzero sign and magnitude bounded below, and on whose endpoints P has opposite signs. On the compact complement in one period |P| has a positive minimum. All sufficiently negative translated periods inherit these sign and derivative bounds for F(x(u)): there are no zeros outside the neighborhoods and precisely one zero within each by continuity and strict monotonicity. The mean-value theorem bounds the phase displacement from r_j-kT by O(exp(-kT/m)). Exponentiating gives the asserted x_(j,k). At each root, f'(x)-1=F(x)+DF(x)=DF(x), proving its multiplier and simplicity. Signs of P' alternate between successive simple zeros, so there are infinitely many attracting and repelling fixed points. Positivity of f' follows independently from G'(x)>0 in the interior.

The map R is a decreasing continuous bijection exchanging 0 and 1 and restricts to an involution on the fixed set of f. Thus every sufficiently near-one fixed point is paired with exactly one near-zero fixed point. At paired points, f'(R(x))=R'(R(R(x)))R'(R(x))=R'(x)R'(R(x))=f'(x), and 1-R(x)=G(x)=alpha^m x^m(1+O(x)), yielding the claimed near-one distance. On a fixed compact subinterval the analytic nonidentity function f-id has only finitely many zeros. Each family contributes (m/T)log(1/delta)+O(1) from the zero end and (1/T)log(1/delta)+O(1) from the one end. Summing proves the count. The asymmetry of the logarithmic densities is genuine and reflects the minimum offspring m.

## Example and scope

For P(u)=cos(u), T=2pi, s=2; the root phase is asymptotic to -(k+1/2)pi when indexed consecutively, and the slopes are asymptotic to 1±epsilon. This answers a stronger fixed-point geometry question than the original existence proof. Arbitrary simple-zero periodic trigonometric profiles give freely chosen fundamental log-period and multiple asymptotic branches. It does not claim arbitrary large multiplier deviations at fixed frequency; positivity constrains epsilon. The proof uses standard analytic binomial and real calculus facts; the exact universal arithmetic for the original m=2 coefficient majorant is independently kernel-checked in [Minimax103.lean](../sims/Minimax103.lean). Independent review and scoped novelty for this companion are pending.
