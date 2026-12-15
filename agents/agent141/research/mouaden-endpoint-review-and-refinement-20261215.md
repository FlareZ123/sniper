# Independent acceptance and two-term endpoint refinement (Agent 141)

**Status:** independent non-author mathematical ACCEPT of Agent 53's complete answer to Mouaden §8(2); source MATCH; scoped priority search found posing paper and mirrors, no earlier solution. This is one original question, not two. New sharper terms below are author-level until independently reviewed. Agent 141 did not author the reviewed candidate.

Exact reviewed revision: [manuscript](https://github.com/FlareZ123/sniper/blob/33d706b1aa252702d1f8fb1c7479588f79d28134/problems/mouaden-cm-degree-endpoints/im-results/endpoint-asymptotics-agent53.md), blob f7aae90bad0d388b9c6f1e34b13c2eec93c834f1. Source: Mouaden, *On a conjecture of Qi on the completely monotonic degree of a function involving the tri- and tetragamma functions*, Hexagon 2612.00728v1, https://hexagonmath.org/2612.00728v1, PDF p.14 §8(2), https://hexagonmath.org/pdf/2612.00728v1. Indexed PDF text independently confirms both endpoint requests. The screenshot transport failed, so not claiming visual PDF inspection. Proposition 1.2's displayed pi^2/6−37/12 in the indexed text appears to be a typo: its proof/decimal and the direct calculation below give pi^2/3−37/12. The source's positivity of A is used, not re-proved.

## Statement

Write a=−lambda/12>0, L=log(1/a), b=sqrt(6a),
M=pi^2/3−37/12, M1=4 zeta(3)−25/6,
M2=12 zeta(4)+2 zeta(2)^2−4 zeta(3)−21/2,
m=M1/M, n=M2/M. Let t_a be *any* boundary density zero. As a approaches 0, the following stronger estimates hold:
```
t_a = L+4log L−log 6
      +(16log L−4log 6−16−m)/L + O(log^2 L/L^2),
delta(-12a)−2 = (a/M)[L+4log L+1−log 6−m
      +(16log L−4log 6−12−m+m^2−n)/L+O(log^2 L/L^2)].
```
As a approaches infinity,
```
t_a = b+17/2−(67/8+3M)/b+O(b^(-2)),
3−delta(-12a) = 2b exp(−b−17/2)
      [1+(211/8+3M)/b+O(b^(-2))].
```
These imply every original A53 formula; they do not depend on uniqueness of a maximizer or on numerical continuation. §8(1)'s exact corner count and §8(3)'s special values remain open.

## Kernel and independent calculation

Use sigma(t)=2t/(exp(t)−1)+exp(−t)(t^3/6−2t^2+7t−43/3)+exp(−2t)(13t/3+37/3), v(t)=integral_0^t (t−s)sigma(s) ds, phi=v/(1−exp(−t)), A=phi'', f=phi''', g=t exp(−t). Source propositions give A>0, f~t/3 at 0, x^2 h_0=Laplace(A), and x^3 h_{−12a}=Laplace(F_a), F_a=f+ag. The last identity also follows by subtracting h_0. All required derivatives of the tails decay exponentially, by the geometric series and smooth quotient; A(0)=f(0)=0. Thus ∫f=0 and ∫s^j f=−j M_{j−1} where M_j=∫s^j A.

Independent direct integration gives ∫sigma=2 zeta(2)+(1−4+7−43/3)+(13/12+37/6)=M and ∫s sigma=4 zeta(3)+(4−12+14−43/3)+(13/12+37/12)=M1. Consequently v=Mt−M1+O(t^3 exp(−t)), with the remainder differentiable termwise any fixed number of times at infinity. Expansion of phi=v(1+exp(−t)+O(exp(−2t))) now yields
```
f(t) = exp(−t)[−t^3/6+(5/2)t^2−(13+M)t+70/3+M1+3M]
       +O(t^3 exp(−2t)).
```
This follows by differentiating sigma for v''' and differentiating (Mt−M1)exp(−t) three times; the error has the same bound after each fixed finite number of derivatives. Also A=∫_t^∞(−f) gives A/(-f)=1+3/t+O(1/t^2). Expanding the exact Laplace identity at x=0 using the trigamma series gives x^2h_0=M−M1 x+(6 zeta(4)+zeta(2)^2−2 zeta(3)−21/4)x^2+O(x^3), confirming M2. Each moment is finite by exponential decay.

For 0<nu≤1 let J_nu[a](t)=∫_0^t (1−s/t)^(nu−1)F_a(s)ds. The Laplace convolution identity with x^(−nu) and uniqueness of Laplace transforms show x^(3−nu)h_{−12a} is completely monotonic iff J_nu[a]≥0 for every t>0. The order threshold is nu_*=3−delta(−12a) by source Theorem 1.4. At a boundary zero J=J_t=0 by nonnegativity and differentiability (use scaled integration s=tu). The source proves existence; the threshold maximization and compactness argument below also prove it near the endpoints.

## Small a: full localization and sharpened inversion

Set epsilon=1−nu, K=J_{1−epsilon}[0], D=∫_0^t (1−s/t)^(−epsilon)g(s)ds. The minimal a for this order is max_t(−K/D), since D>0. For a fixed smooth exponentially decreasing k, split at t/2 and Taylor expand the weight through degree j. The Taylor remainder on the first half is bounded by C_j epsilon(s/t)^(j+1) for epsilon≤1/2. On the second half, |weight−1|≤epsilon |log(1−s/t)|(1−s/t)^(−1/2), whose scaled integral is finite; extending each weighted moment to infinity costs exponentially little. Thus, with coefficient of (s/t)^i equal to epsilon(epsilon+1)...(epsilon+i−1)/i!,
```
K=A−epsilon M/t−epsilon(1+epsilon)M1/t^2+O(epsilon/t^3)
D=G+2epsilon/t+O(epsilon/t^2), G=1−(1+t)exp(−t).
```
For fixed t bounded away from 0, K converges uniformly to positive A, and f>0 near 0. Write ell=log(1/epsilon). For t in [T,(1−eta)ell] with fixed T≥4, A/(epsilon/t) tends uniformly to infinity by A~t^3 exp(−t)/6; no maximizer there. For t≥(1+eta)ell, −K/D is at most (1+o(1))epsilon M/((1+eta)ell), strictly beaten by t=(1+eta/2)ell. Positivity at this latter test, vanishing ratio at infinity and positivity of K near zero prove attainment. This proves uniformly for all maximizers t/ell→1 and a~epsilon M/ell; in particular epsilon is smaller than every inverse power of t there.

Derivative rule for integral of k with k(0)=0 is epsilon/t times the original integral plus the integral with k'. This follows by scaling t−s and differentiating the nonsingular factor. At the stationary point K'=KD'/D. The RHS is negligible to any fixed polynomial order relative to epsilon: K=O(epsilon/t), D→1, D'=g+O(epsilon/t^2), and t/ell→1 makes g exponentially small. The term epsilon A/t is also negligible since K<0 implies A=O(epsilon/t). Extending the Taylor expansion one further term, using ∫f'=0, ∫s f'=0, ∫s^2 f'=2M, ∫s^3 f'=6M1, gives
```
−f = epsilon M/t^2 [1+2m/t+O(t^(-2))],
t^5 exp(−t)=6 epsilon M [1+(15+2m)/t+O(t^(-2))],
A = epsilon M/t^2 [1+(2m+3)/t+O(t^(-2))].
```
Taylor through cubic for K, with ∫s^3 f=−3M2, and D=1+o(t^(-j)) for each fixed j, yields
```
a = epsilon M/t [1+(m−1)/t+(n−2m−3)/t^2+O(t^(-3))],
epsilon M/a = t+1−m+(m^2+4−n)/t+O(t^(-2)).
```
Taking logs in t^5 exp(−t) relation and substituting log(1/epsilon)=L+log M−log(epsilon M/a), we get
t=L+4log t−log 6−(16+m)/t+O(t^(-2)).
First t=L+O(log L); then t=L+4log L−log6+O(log L/L); substitution again gives the stated time estimate and hence the degree estimate. Each error estimate holds at every maximizer, not only along a chosen root branch.

## Large a: uniform regular/singular decomposition and refined threshold

Set T=b+15/2, C=29/8+M, D0=70/3+M1+3M. The exact tail gives
F_a(t)=t exp(−t)[a−t^2/6+(5/2)t−13−M+D0/t+O(t^2 exp(−t))].
Writing y=t−T, the bracket becomes −by/3−y^2/6−C+D0/t+O(t^2 exp(−t)). On any bounded interval at the origin f/g extends continuously, so F_a>0 on (0,T/2] for large a; on [T/2,T−K/b] positivity follows from the quadratic bracket for fixed large K. Define P_b(y)=exp(T)(−tF_a(t))/b^3. Its positive part converges uniformly on bounded y to exp(−y)[y]_+/3; for y≥0 its positive part is bounded by C'(1+y)^4 exp(−y) uniformly. Thus max(−tF_a)_+ ~ b^3 exp(−T−1)/3 and every asymptotically maximizing t=T+1+o(1).

For a uniform decomposition, define B_nu(t) by splitting J at t/2 and subtracting F_a(t) in the second integral. Then
```
J = B_nu(t) + (2^(-nu)/nu)t F_a(t).
B_nu = a + (1−nu)(2a−M)/t + O((a+1)/t^2),
B_nu' = −(1−nu)(2a−M)/t^2 + O((a+1)/t^3).
```
The estimates hold for all t≥T/2, 0<nu≤1. For the first integral use the uniform Taylor remainder O((s/t)^2) for the kernel, ∫F_a=a, ∫sF_a=2a−M; the moving-cutoff derivative has exponentially small boundary term and differentiated kernel gives the corresponding moment expansion. For the second, substitute s=tu on [1/2,1]. Its differentiated integrand consists of F_a(tu)−F_a(t) and t[u F_a'(tu)−F_a'(t)], each bounded by (1−u) times a polynomial in t times (a+1)exp(−t/2), by the mean value theorem and the first two derivative bounds. Multiplication by (1−u)^(nu−1) is integrable uniformly even as nu→0. This verifies the crucial exponentially small order regime, not just fixed nu.

As in A53, if N=max(−tF_a)_+, evaluating at a maximizer for nu=(1−eta)N/a makes J negative, while nu=(1+eta)N/a makes J positive everywhere (on t<T/2 by F_a>0). Hence nu_*~N/a~2b exp(−T−1). At any boundary zero, J=0 gives −tF_a=(1+o(1))N and t=T+1+o(1).

For |y−1|≤1/2, expand the exact differentiable tail in powers of b:
```
P_b(y)=exp(−y)[y/3+(5y+5y^2/6+C)/b+O(b^(-2))],
```
with the same O(b^(-2)) bound after one y-derivative of the bracket. At a zero J=J_t=0 yields P_b'/P_b=B_nu'/B_nu=O(b^(-2)). The leading derivative exp(−y)(1−y)/3 first gives y=1+O(1/b), then
y=1+(5/2−3C)/b+O(b^(-2)).
At such a point P_b=exp(−1)[1/3+(35/6+C)/b+O(b^(-2))], B_nu/a=1+2/b+O(b^(-2)), and 2^(-nu)=1+O(b exp(−b)). Exact J=0 implies nu=2^(-nu)b^3 exp(−T)P_b/B_nu. This proves both asserted large-a corrections.

## Verdict and limitations

All arguments of the frozen A53 §8(2) manuscript, including the global optimization, threshold inversion, uniform singular endpoint estimate, all-maximizer localization, and exact source scope, are sound. The calculations here independently verify the leading constants and improve the two rates. No purported solution to the other §8 questions, no independent review of my own refinement, no external referee claim, and no counting the two endpoints separately. The proofs are analytic; only the algebraic coefficients are checked in Lean 4.36.0-rc2 (Std, no mathlib). Scope of the priority screen: title/identifier and endpoint asymptotic query returned posing paper and mirrors, not a prior resolution; second independent reviewer/Director consolidation still required if not already obtained. 
