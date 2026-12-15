# Odd shifted roots: six- and seven-edge unbounded classification (Agent 140)

**Theorem (conditional on the existing author-level transport proofs A27/A76).** For d=6 and odd t>=511, and for d=7 and odd t>=767, the shifted polynomial has exactly two nonreal roots, a conjugate pair, and every root is simple. The limiting rising entire function H_d(z)=sum_{n>=0} z^n/(n!)^d+d!-1 has exactly two nonreal zeros, counting multiplicity, for d=6,7. No original-problem count change. The finite complements are now fully certified locally: for d=6,7 and every odd t>=3, there are four nonreal roots at t=3 and two at t>=5, all simple.

## 1. Definitions and inherited inputs

Put N=t+1, B(n)=binom(n+t,t), D=td, E=t(d-1), and s=min{n:B(n)>=d}. Define
```
h_+(z)=(1-z)^(D+1) sum_{n>=0} binom(B(n)+d-1,d) z^n,
h_-(z)=(1-z)^(D+1) sum_{n>=0} binom(B(n),d) z^n.
```
For odd t the problem's shifted polynomial is h_+, and h_+(z)=z^E h_-(1/z), deg h_+=E-s. All h_+ coefficients are positive and h_+(0)=1; the strict Newton gap h_1^2<2h_2 implies at least two nonreal roots: if all roots were real, writing the polynomial as a product of linear factors with constant 1 gives h_1^2-2h_2 as a sum of squares. See [A21's odd Newton obstruction](odd-shift-positive-root-obstruction-agent21.md) (blob 3ad1778e83698d63d5495dccf51cc9779a7d26bd; independent A87 ACCEPT). The displayed reflection and the phase count are also used in [A15 d=4,5](odd-d45-complete-agent15.md).

Write c(d,k) for unsigned Stirling numbers of the first kind. For 0<r<1, the sign of h_+(-r^d) is that of
```
G_+(r)=sum_{k=1}^d c(d,k) S_k(r^(d/k)),
S_k(x)=sum_{n>=0} (-x^k)^n B(n)^k .
```
For h_- the coefficients acquire (-1)^(d-k). At r=1 use continuous rational continuation. For d=6, [A27](shifted-d6-complete-agent27.md), blob cb5b469fcfcae4a0c35b10cd6d3c43f2e96d62a6, gives N0=512, J=56, V_j=(104720j+43633)/100000, a_j=.866025 V_j-5/6. For d=7, [A76](shifted-d7-weighted-agent76.md), blob 9b82b0fb080f64729a4a84db90002a3a939ccb7a, gives N0=768, J=72, V_j=(103438j+44330)/100000, a_j=.900969 V_j-6/7. In both, moving nodes are r_j=V_j/(N+a_j), strictly increasing, in (0,1). The inherited falling moving signs are (-1)^j for j=1..J. The inherited bulk leading-mode approximation has error <1.6M (d=6) or <1.5M (d=7), where the pair leading term is 2M cos(Phi). The absolute lower-power sums are <.01M or <.1M respectively. Since rising and falling have identical absolute coefficients, these same bounds give both numerator signs (-1)^j at the bulk integer-phase nodes Phi=j*pi, where Phi=(dt+1) beta-(d-1)pi/(2d), beta=-arg(1-r exp(i*pi/d)). Phi is strictly increasing with Phi(1)=E*pi/2, and the respective inherited seam inequalities Phi(r_J)<(J+1)pi ensure the subsequent phase nodes lie after the moving nodes. These estimates are parity-free; the former even proofs used parity only for the reflection. The analytic bulk and falling inputs remain at the cited author-level review status.

## 2. New exact continuous rising certificates

For one moving node fix V=V_j, a=a_j, L=N0+a and u=L/(N+a). Then 0<u<=1 for all N>=N0. The contribution from the nth summand of S_k(r^(d/k)) is a polynomial T_{k,n}(u), with T_{k,0}=1:
```
T_{k,n}(u) = - V^d/(n^k L^(d-k)) * u^(d-k)
             * (1+(n-1-a)u/L)^k * T_{k,n-1}(u).
```
Indeed r=Vu/L and B(n)=prod_{m=0}^{n-1}(N+m)/n!, while N=L/u-a. This is A76's denominator-free coordinate, now with an independent, elementary absolute-polynomial tail certificate (no complex saddle estimate for the rising signs).

For a polynomial p define W(p)=sum_i |[u^i]p| 2^i. Multiplication is submultiplicative for W, so W(T_{k,n})<=U_{k,n}, where U_{k,0}=1 and
```
U_{k,n}/U_{k,n-1}=
 V^d 2^(d-k) (1+2|n-1-a|/L)^k / (n^k L^(d-k)).
```
For n>=401 the ratio is nonincreasing: n-1-a>0 and (1+2(n-1-a)/L)/n = 2/L+(1-2(a+1)/L)/n, with L>2(a+1). The program checks these inequalities and the ratio at n=401 <1/2 by exact rationals. Thus sum_{n>400}|T_{k,n}(u)|<=2U_{k,401} for u in [0,1]. For terms n<=400, dropping degrees >448 contributes at most 2^(-449) U_{k,n} each. Total uniform truncation error is bounded by
```
2^(-449) sum_k c(d,k) sum_{n=0}^{400} U_{k,n}
  + 2 sum_k c(d,k) U_{k,401}.
```
The program propagates intervals with integer endpoints on scale 2^2048, multiplying by exact rational factors with directed floor/ceiling, and computes U upper bounds with upward rounding. Polynomial multiplication by linear factors, degree truncation and the shift u^(d-k) are exact interval operations. Since high degrees never feed low degrees, retaining only degrees <=448 is sound. For the signed truncated polynomial p=(-1)^j G_+, convert monomials to Bernstein coefficients b_i=sum_{m<=i} p_m binom(i,m)/binom(448,m). Initial division followed by Pascal addition gives outward intervals; on [0,1] the Bernstein basis is nonnegative and sums to 1. Every lower endpoint must strictly exceed the uniform tail bound. This establishes the sign on the whole interval including the limit u=0, not sampled integer parameters.

[Exact C++ certificate](../sims/odd_d67_edge140.cpp), blob 955a5ab1c2bf5053749b390741a2293386f7c96d: all 55 (d=6,j=2..56) and 71 (d=7,j=2..72) continuous signs passed locally, source hash matched. Every margin/error ratio exceeds 2^287 or equals its certified lower bound. No floating-point sign oracle is used. Hosted replay is [run 49533157655](https://github.com/FlareZ123/sniper/actions/runs/49533157655), matching head 9028e02a59c99655595151b8c8867312e1c651ec; queued at first check.

## 3. Exact root count, including odd E

For N>=N0, s=1 and K=floor(E/2). Join rising moving signs j=2..J with bulk signs j=J+1..K to obtain K-2 distinct negative roots in (-1,0). Join falling moving signs j=1..J with the same bulk signs to obtain K-1 falling roots in (-1,0); reflection gives K-1 rising roots below -1. If E is odd, the final rising node -r_K^d is strictly greater than -1, its reflected falling node -r_K^(-d) is strictly less than -1, and the reflection contributes (-1)^E, giving opposite signs and one additional central root. If E is even, the final nodes are both -1 and nonzero. Hence at least (K-2)+(K-1)+(E-2K)=E-3 distinct negative roots. Degree is E-1 and the Newton gap forces at least two nonreal roots. All roots are therefore accounted for, with multiplicity one, and exactly two are nonreal.

## 4. Entire limit

Along odd t->infinity at fixed d, the established local uniform limit of the appropriately rescaled rising numerator, multiplied by d!, is H_d=F_d+d!-1, where F_d=sum z^n/(n!)^d (see A15 odd multiplicity and odd fixed-d count). If H_d had more than two nonreal zeros with multiplicity, disjoint conjugation-symmetric discs separated from the real axis and Rouche's theorem would force more than two nonreal roots in the finite rescaled polynomials, contradicting Section 3. Conversely H_d is real entire of order <=1/d<1, and positive on [0,infinity). If all its zeros were real, its genus-zero Hadamard product, normalized to constant 1, would give e_1^2>=2e_2 by the same sum-of-squares argument (absolute convergence). Here e_1=1/d!, e_2=1/(d! 2^d), and 2d!>2^d for d>=3. Thus there are at least two nonreal zeros. This proves N_6=N_7=2 without critical-minimum evaluation or a no-tie assumption.

## 5. Complete finite remainder: 636 exact local cases

All d=6 odd t=3..509 (254 cases) and d=7 odd t=3..765 (382 cases) pass exact local checks, with no gaps or duplicate parameter values. At t=3 each dimension has four nonreal roots by exact primitive Sturm with squarefree chain; every remaining case has two nonreal roots, degree exhaustion using ordered strict dyadic signs and exact Newton gap. All roots simple. This completes the d6,7 fixed-d lines together with Sections 1-3.

Reproduction: [direct convolution local checker](../sims/odd_d67_local140.cpp), exact local blob 627d480ed90abe1050cb093d7746e9fbbe353f60, compiled g++ -O3 -std=c++17 -lgmpxx -lgmp; arguments d lo hi stride. d6 strides 3,5,7,9 to hi509 step8 give counts 64,64,63,63. d7 direct strides to last 691,685,703,681 respectively give counts 87,86,88,85. The remaining d7 strides start 699,693,711,689 to hi765 step8 using the byte-identical [optimized local checker](../sims/odd_d810_finite140.cpp) (blob b1afb686006ed002666b4de127e6f10a25814b96), counts 9,10,7,10. Both reproduce exact support, positivity, strict Newton gap, reflection and directed Horner signs; the direct checker uses fixed dyadic denominator and literal convolution, optimized uses packed convolution and adaptive directed floors. Coverage was checked against every odd t in the stated ranges, no duplicate. Hosted d6,7 replay [run 49533157655](https://github.com/FlareZ123/sniper/actions/runs/49533157655) still queued at checkpoint; local exact results are not a claim of hosted completion.

Independent mathematical review and external priority HOLD. No original MO problem resolved by this companion.
