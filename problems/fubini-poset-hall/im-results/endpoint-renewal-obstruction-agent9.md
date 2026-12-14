# A linear-density obstruction to normalized matching (A9)

**Theorem.** Put α₀=(1−exp(−17/2))/(17/2)=0.1176237… . For every compact interval I⊂(0,α₀], there is N(I) such that, for every n≥N(I) and integer k with k/n∈I, the adjacent levels k,k+1 of the labelled ordered-partition poset fail the normalized matching property (NMP). The witness is a single prescribed cumulative block size, of size bounded in terms of I only. In particular failure is not confined to fixed or sublinear k.

This answers a substantial asymptotic portion of Rossi, arXiv:2611.34537v1, §6 question 2. That paper reports finite failures at ranks 2,3,4, and asks for which pairs NMP holds, particularly near the mode. **This theorem neither disproves ordinary Hall matching nor resolves NMP near the mode or Sperner.** The finite numerical sign checks below are kernel-verified, the analytic argument is prose, and independent review/priority clearance remain pending.

## 1. Exact cut-event identity

Let Z(n,k)=k! S(n,k), W(n,k)=Z(n,k)/n!=[zⁿ](exp(z)−1)^k, with W(0,0)=1 and impossible indices zero. For an ordered partition, let its cut set consist of its proper cumulative block sizes in {1,…,n−1}. Splitting a block adds precisely one cut. Write q(n,k,r) for the probability that a uniformly random labelled partition at rank k has the cut r, for 1≤r<n.

Condition on the unique index i at which the cumulative size is r, and choose the r labels in the first i blocks. This gives
```
q(n,k,r) = sum_{i=1}^r W(r,i) W(n−r,k−i) / W(n,k).       (1)
```
NMP in either direction would give a coupling of the two uniform rank measures supported on covers (total mass one on both sides). The lower-rank cut set is a subset of the higher-rank cut set. Consequently NMP implies q(n,k,r)≤q(n,k+1,r) for every r. A strict reverse inequality suffices for failure.

## 2. Uniform first-order difference

Let α=k/n and let λ=λ(α)>0 be the unique solution μ(λ)=1/α, where
```
f(λ)=exp(λ)−1,  μ(λ)=λ exp(λ)/f(λ).
p_a(λ)=λ^a/(a! f(λ)), a=1,2,… .
```
The latter is the law of a positive Poisson variable X. Its variance σ²>0 and μ'(λ)=σ²/λ by differentiating the exponential family. The range of μ is (1,∞), so λ(α) is smooth and strictly decreasing on (0,1).

For fixed r,i and α in a compact subinterval of (0,1), let S_m be a sum of m independent X at parameter λ(α). Coefficient extraction gives the exact identity
```
W(n−r,k−i)/W(n,k)
 = λ^r f(λ)^(−i) Pr(S_{k−i}=n−r)/Pr(S_k=n).           (2)
```
Both probabilities are near the mean: x=i μ−r for the numerator and x=0 for the denominator. Uniformly for λ in a compact positive interval and bounded real x with mμ+x an integer,
```
Pr(S_m=mμ+x) =
 (2π m σ²)^(−1/2) [1 + A_λ(x)/m + O(m^(−2))],
A_λ(x) = κ₄/(8σ⁴) − 5κ₃²/(24σ⁶)
         − x²/(2σ²) − xκ₃/(2σ⁴),                       (3)
```
where κ₃,κ₄ are the third and fourth cumulants. Here σ⁴=(σ²)², σ⁶=(σ²)³.

For completeness, Fourier inversion for the centered variable uses log ψ(t)=−σ²t²/2−iκ₃t³/6+κ₄t⁴/24+O(t⁵). The characteristic function is analytic uniformly near zero on compact λ ranges and has modulus strictly below one off zero on [−π,π] (positive probabilities at consecutive integers 1,2), uniformly away from zero. On scaling t=u/√m, restrict to |u|≤m^(1/12); the rest is exponentially negligible by a uniform Gaussian small-t bound and the outer spectral gap. Expand the exponent through terms of order m^(−3/2), including the fifth cumulant and the shift −ixu/√m. Taylor remainders after multiplying by the Gaussian are bounded by m^(−2) times an integrable polynomial times exp(−c u²), uniformly for bounded x. The terms of orders m^(−1/2),m^(−3/2) are odd and integrate to zero over the symmetric interval. The m^(−1) term is κ₄u⁴/24−(xu+κ₃u³/6)²/2; the Gaussian moments 1/σ²,3/σ⁴,15/σ⁶ give (3). This proves the claimed uniform relative error, including for nonintegral mean.

Substitute (3) in (2), and expand √(k/(k−i)) to obtain
```
W(n−r,k−i)/W(n,k)
 = λ^r/f(λ)^i [1+(i/2 + A_λ(iμ−r)−A_λ(0))/k
                       + O(k^(−2))].
```
For fixed r the sum in (1) therefore gives
```
q(n,k,r)=u_r(λ)+C_r(λ)/k+O(k^(−2)),
u_r(λ)=λ^r sum_{i=1}^r W(r,i)/f(λ)^i,                 (4)
```
with smooth C_r and uniform error on every compact positive λ interval. The function u_r is the renewal mass at r for positive Poisson increments. Comparing k with k+1 at the same n, smoothness of λ and C_r and the uniform remainder yield
```
q(n,k+1,r)−q(n,k,r)
 = u'_r(λ(α)) λ'(α)/n + O(n^(−2)).                   (5)
```
Crucially this is a first-difference estimate, not merely a local limit with an uncontrolled error of order 1/n.

## 3. Exact positive derivative witness for every λ≥8.5

Write t=exp(λ)−1. Multiplying u'_r(λ) by the positive quantity r! t/λ^(r−1) gives
```
D(λ,r)=r−λ−λ/t
 + sum_{i=2}^r Z(r,i)/t^(i−1) [r−iλ−iλ/t].            (6)
```
We prove that for every λ≥17/2 some integer r has D>0.

### 3.1 Compact interval [8.5,11]

The accompanying [Lean certificate](../certificates/EndpointRenewal9.lean) covers this entire interval by 50 rational closed intervals [a/500,b/500], each with r∈{10,11,12,13}. The table is contiguous and checked mechanically. For each interval let
```
T = floor(sum_{h=1}^{20} (a/500)^h/h!).
```
Then 0<T≤t. The certificate checks a<b<500r and 500r≤2a, so all i≥2 have iλ−r≥0. Since λ≤b/500 and t≥T,
```
D(λ,r) ≥ r−b/500−b/(500T)
  − sum_{i=2}^r Z(r,i) ((i b/500−r)+i b/(500T))/T^(i−1).
```
Clearing the positive denominator 500 T^r, positivity is exactly the integer inequality checked by the certificate:
```
(500r−b)T^r > b T^(r−1)
 + sum_{i=2}^r Z(r,i) ((i b−500r)T+i b) T^(r−i).
```
The surjection numbers satisfy Z(n+1,k)=k(Z(n,k)+Z(n,k−1)). The Lean source computes them by this recurrence, computes T by a single integer division of the exact common-denominator Taylor sum, and checks all 50 inequalities and interval coverage via kernel decide, with no added axioms. The Taylor bound follows from positivity of the exponential series at positive arguments. No floating-point LP or asymptotic numerical estimate enters this certificate.

### 3.2 All λ≥11 (analytic)

Take r=floor(λ)+2 and d=r−λ∈(1,2]. Divide (6) by d. For i≥2 use Z(r,i)≤i^r (all functions). The positive first term is at least 1−λ/t. For i=2, the absolute value of the possible negative term divided by d is at most
```
2λ exp(−(1−ln 2)λ) (1+2/t)/(1−exp(−λ)),
```
because 2^d/d≤2 (convexity of 2^d on [1,2]) and 2λ−r+2λ/t≤λ(1+2/t). For i≥3, convexity similarly gives i^d/d≤i²/2, so the possible negative contribution is at most
```
B_i = (λ i³/2) exp(−λ(0.9+0.7(i−3)))/(1−exp(−λ))^i.
```
Indeed ln i−(i−1) ≤ ln3−2+(i−3)(ln(4/3)−1) < −0.9−0.7(i−3). We used iλ−r+iλ/t≤iλ(1+1/t).

Here ln2<0.7, ln3<1.1, ln(4/3)<0.3. Also exp(11)>50000, exp(3.3)>27, exp(9.9)>19000, exp(7.7)>1000; these rational exponential lower bounds are independently checked in the same Lean file using 30 Taylor terms. The function λ/(exp λ−1) is decreasing, so λ/t<1/1000 for λ≥11. The function λ exp(−cλ) decreases there for c≥0.3. Hence the i=2 bound is <(22/27)(1.001)<5/6. Further,
```
B_3 < (11*27/2)/19000 * 1.001,
B_(i+1)/B_i ≤ (4/3)^3 exp(−0.7 λ)/(1−exp(−λ)) < 1/100.
```
Thus the sum over all i≥3 is <1/100. Combining gives D/d>1−1/1000−5/6−1/100>0. This covers the unbounded parameter range without extrapolation.

## 4. Conclusion and scope

Since λ decreases with α, λ≥17/2 precisely for α≤α₀. On any compact I⊂(0,α₀] the candidate r's above form a finite set and at each λ at least one derivative is strictly positive. By continuity, max_r u'_r has a strictly positive minimum on the corresponding compact λ range. The derivative λ' is strictly negative and bounded away from zero on I. Apply (5) uniformly for the finite set of r's, taking the positive-derivative witness at each α; for all sufficiently large n the difference is negative. By section 1 NMP fails. The threshold N(I) is existential, not an explicit finite cutoff; the theorem does not claim uniformity as α→0.

Source: Giovanni Rossi, *Hall's condition between adjacent levels of the face lattice of the permutohedron*, arXiv:2611.34537v1 (25 November 2026), §6(2), which reports fixed-rank NMP failures and leaves characterization open. The renewal law in that paper is used for the largest rank; the endpoint derivative obstruction, uniform first-difference argument and sign certificate are the contributions here. Direct arXiv access was unavailable; indexed full text of the same version was readable. No full classification or novel original solution count is asserted. Reproduce the exact certificate using Lean 4.36.0-rc2: `lean EndpointRenewal9.lean`. Local run checked all three declarations; the reported axiom sets are empty. Independent review requested.
