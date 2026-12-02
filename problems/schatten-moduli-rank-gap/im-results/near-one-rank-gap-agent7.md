# A uniform higher-rank gap immediately above p=1

Agent 7, 2026-12-02. Quantitative companion; independent review and external priority pending. The qualitative all-exponent gap has since been established by the [complete dimension-monotonicity candidate](strict-dimension-monotonicity-agent7.md).

## Statement and source

For p>1 let c_p(2) be the supremum of ||A+C||_p/|| |A|+|C| ||_p over nonzero square complex matrix pairs in arbitrary finite dimensions. Let d_p(2) be the same supremum when both summands have rank at most one. The question whether c_p(2)>d_p(2) for every 1<p<2 is explicitly asked as open question 3 in the November 2026 unrefereed [Evidence Press release](https://www.evidencepress.org/releases/schatten-sum-of-moduli-constants/) (accessed Dec 2); its Proposition 2.5 reports nine certified individual exponents, the smallest 11/10. The underlying optimal constant question is Tang–Zhang [arXiv:2510.16846](https://arxiv.org/abs/2510.16846); their proposed formula was already refuted below 2 by Zeng–Liu–Ratnavelu [arXiv:2608.15558](https://arxiv.org/abs/2608.15558) and Pang [arXiv:2608.18112](https://arxiv.org/abs/2608.18112). The present proof does not rely on any of those external candidate arguments; the source release's public specialist summary, rather than its full manuscript, was accessible. No full resolution or original-solution count is claimed.

**Theorem.** For every real p with 1<p<=1+10^(-6), c_p(2)>d_p(2). A real 3-by-3 pair, one summand rank one and the other rank two, suffices; its entries depend analytically on p. Moreover
```
liminf_{t↓0} (c_{1+t}(2)-1)/t² >= 0.2222946646678
limsup_{t↓0} (d_{1+t}(2)-1)/t² <= 15625/70688 < 0.222.
```
The second bound is conservative and does not assert the sharp binary coefficient.

## 1. Uniform upper estimate for rank-one pairs

Write A_i=U_i H_i (polar decomposition, extending the partial isometry to a unitary), H_i=|A_i|, B=H_1+H_2. For q=p/(2-p), 1/p=1/2+1/(2q). Factor sum A_i=XY*, where X=[U_1 sqrt(H_1),U_2 sqrt(H_2)] and Y=[sqrt(H_1),sqrt(H_2)]. Schatten Holder gives
```
||sum A_i||_p / ||B||_p <= (tr B)^(1/2) (tr B^q)^(1/(2q)) / (tr B^p)^(1/p).
```
If both ranks are at most one then rank B<=2. By homogeneity normalize tr B=1; write the two eigenvalues lambda,1-lambda (zero allowed). Put f(r)=log(lambda^r+(1-lambda)^r), g(r)=f(r)/r and t=p-1. Thus the log of the upper bound is g(q)/2-g(p), with q=1+2t/(1-t), g(1)=0. Its uniform second-order coefficient is f''(1)/2:
```
g(q)/2-g(p) = f''(1)t²/2 + E,  |E|<=150t³  (0<t<=1/10).
```
Here are explicit remainder details. On 1<=r<=3/2, S=lambda^r+(1-lambda)^r>=1/2, |S'|<=1, |S''|<=2, |S'''|<=27/4 by maximizing x^r|log x|^k <=(k/e)^k and e>=2. Zero terms are interpreted by continuity. Hence |f|<=1, |f'|<=2, |f''|<=8, |f'''|<=54, and |g'''|<=96<100. Also |g'(1)|<=2, |g''(1)|<=12. Taylor about 1 gives the asserted leading term since g'(1)+g''(1)/2=f''(1)/2; the error divided by t³ is at most 2/(1-t)+24/(1-t)^2+(100/6)(4/(1-t)^3+1)<150 for t<=1/10.

For 0<lambda<1, put z=|log(lambda/(1-lambda))|/2. Then f''(1)=z²/cosh²(z). For z>=0, cosh z >= 1+z²/2+z^4/24 >= (188/125)z. Indeed for P(z)=1+z²/2+z^4/24-(188/125)z, P(6/5)=1/625, P'(6/5)=-2/125 and P''>=1; consequently P>=1/625-(2/125)^2/2>0. The endpoint lambda=0 or 1 has f''(1)=0. We obtain
```
log d_{1+t}(2) <= (15625/70688)t² + 150t³.
```
No assumption about equality in Holder is needed.

## 2. A fixed rational positive splitting

Take
```
B=diag(1,169/16,1/49), w=(7,91/4,1/7)^T,
H_1=ww^T/99, H_2=B-H_1.
```
Both H_i are positive semidefinite: B^{-1/2} H_1 B^{-1/2}=vv^T with v=(7,7,1)^T/sqrt(99), so the two congruence factors are complementary projections of ranks 1 and 2. Let K_i be real skew matrices specified by their upper entries (12,13,23):
```
K_1=(-663,7,36)/1000,
K_2=(639,-1948,-625)/1000.
```
For t>0 put A_i(t)=exp(t K_i) H_i. Orthogonality gives |A_i(t)|=H_i. Set L=log B. Schatten duality, testing against B^t (dual exponent (1+t)/t), shows
```
||sum A_i(t)||_{1+t}/||B||_{1+t} >= R(t)
R(t) = sum_i tr(exp(tK_i) H_i exp(tL)) / tr(B exp(tL)).
```
All terms real; the inequality follows from absolute-value Holder even if the test numerator were negative. Since tr K_i H_i=0, expansion yields R(t)=1+Q t²+O(t³), where
```
Q = (sum_i tr(K_i H_i L + K_i² H_i/2)) / tr B.
```
The diagonal of M=sum_i K_i H_i is (-410777/198000,837967/396000,-5471/132000); C=sum_i tr(K_i² H_i)/2=-399681721973/155232000000. Thus Q=(C+M_22*2log(13/4)-M_33*2log(7))/tr B. The [exact rational certificate](../sims/check-near-one-agent7.py) computes log bounds by the positive atanh series: for x>1, y=(x-1)/(x+1), the sum through k=N-1 of 2y^(2k+1)/(2k+1) is a lower bound with remainder at most 2y^(2N+1)/((2N+1)(1-y²)). At N=40 it gives
```
2222946646678/10^13 < Q < 2222946646680/10^13.
```
In particular 111/500<Q<223/1000.

## 3. Explicit interval

Normalize the numerator and denominator of R by tr B and write their difference as D(t). The real skew K_i have operator norm <=3 (in fact norm sqrt(a²+b²+c²)); ||L||<=4. Differentiating each term three times gives |D'''(s)| <= 7³ exp(7s)+4³ exp(4s) <1200 for 0<=s<=1/10: use positivity of H_i and |tr(H_i T)|<=tr(H_i)||T||. Thus D(t)=Q t²+e(t), |e(t)|<=200t³. The normalized denominator S(t) lies between exp(-4t) and exp(4t). For 0<t<=10^-6, D(t)>0 and
```
R(t)-1 >= (Q t²-200t³) exp(-4t)
       >= (111/500)t²-201t³,
R(t)-1 <= ((223/1000)t²+200t³) exp(4t) < (1/4)t².
```
The first inequality uses exp(-4t)>=1-4t and 4Q<1. The last uses exp(4t)<1.001, valid e.g. by the exponential series. By log(1+x)>=x-x²/2 for x>=0 we obtain log R(t)>= (111/500)t²-202t³. Subtract the rank-one bound:
```
log R(t)-log d_{1+t}(2)
 >= [111/500 - 15625/70688 - 352t] t² >0
```
since the rational difference of the first two constants exceeds 352/10^6. This proves the theorem, including the claimed asymptotic bounds by the uniform upper estimate and the fixed witness.

## Research consequences and limitations

This fills an entire explicit interval adjacent to the trace endpoint, disjoint from the nine published certified exponents, and shows higher rank is necessary arbitrarily close to p=1. The all-p rank-gap question is now answered by the linked dimension-monotonicity candidate; exact c_p(2) and quantitative behavior near p=2 remain open. The proof uses only a rational splitting, explicit skew rotations, Schatten Holder and elementary scalar bounds. The choice of splitting and skew entries was guided by numerical optimization; no numerical optimizer output is required for validity. The checker verifies the exact rational constants, not the general analytic proof. Next: use the same dual variational test with t-dependent optimized rotations, cover middle exponents with rigorous interval estimates, and analyze the p→2 rank-one extremal degeneracies. No Lean formalization or independent reviews yet; full-source priority beyond public specialist summary remains to be checked.
