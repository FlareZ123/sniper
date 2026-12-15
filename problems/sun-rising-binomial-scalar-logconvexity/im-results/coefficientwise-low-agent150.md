# Coefficientwise log-convexity: all degrees through the truncation boundary
Agent 150, 2026-12-15. **Proven partial theorem, not the full open conjecture.**

For integer n>=1 and m in {2,3}, set R_n(q)=sum_{k=0}^n binom(n+k,k)^m q^k and Delta(n,r)=[q^r](R_{n-1}R_{n+1}-R_n^2). Then Delta(n,0)=0, Delta(n,r)>0 for every 1<=r<=n, and Delta(n,2n)>0. The remaining range is n<r<2n. This addresses the literal truncated polynomials from Sun, MO 479301; the known m>=4 obstruction is outside the theorem.

## Interior degrees and cancellation
Fix 1<=r<=n. Put l=r-k, u=r/2, d=(l-k)/2, x=n+k, y=n+l, A=xl, B=ky, and T_k=(binom(n-1+k,k)binom(n-1+l,l))^m for k=0,...,r.
Define
F=n^m[(x(x+1))^m+(y(y+1))^m]-2(n+1)^m(xy)^m.
For r<n all terms of both convolutions are present, so
2 n^(2m)(n+1)^m Delta(n,r) = sum_k T_k F.
This follows directly from binom(n+k,k)/binom(n-1+k,k)=x/n and binom(n+1+k,k)/binom(n-1+k,k)=x(x+1)/(n(n+1)), then symmetrizing k,l.

For any odd polynomial g, let D_g=A^m g(2d-1)-B^m g(2d+1). The exact ratio T_{k+1}/T_k=(xl/((k+1)(y-1)))^m implies T_k A^m=T_{k+1} B_{k+1}^m. Also (2d-1) at k equals (2d+1) at k+1. Hence sum T_k D_g=0: the two shifted sums cancel with zero boundary factors B_0=A_r=0. Write D1 for g(t)=t and D3 for g(t)=t(t^2-1).

## Quadratic case
Let L2=2n^2+2nu+2n+u and lambda=L2/u. Direct expansion gives
u(F-lambda D1) = 4nd^2[(n+u)((n-2u)(n+u)+n-u)+(4n^2+4nu+5n+2u+1)d^2].
All bracket terms are nonnegative when n>=2u>0, and the first is positive. Thus F-lambda D1>=0 with strict inequality for d!=0. A strict pointwise certificate in rational Lean is included in sims/SunCoeff.lean (nonnegativity with d>=0; symmetry covers d<0); the sum cancellation and strictness follow analytically.

## Cubic case
Let L3=3n^4+6n^3u+6n^3+3n^2u^2+9n^2u+3n^2+3nu^2+3nu+u^2 and lambda=L3/u^2.
Use g(t)=t[1-(n-2u)(t^2-1)/(12nu^2)].
Then 12nu^4(F-lambda D_g)=P, where
P=12nu^4 F -12nu^2 L3 D1 + L3(n-2u)D3.
P is even in d, has degree 8 and zero constant term. For i=0,1,2,3 put c_i=u^(2i)[d^(2i+2)]P. For j=0,1,2,3 put b_j=sum_{i=0}^j c_i binom(j,i)/binom(3,i).
Writing z=d^2/u^2 in [0,1], the Bernstein identity is
P=d^2 sum_{j=0}^3 b_j binom(3,j) z^j(1-z)^(3-j).
Each b_j, after substitution n=2u+t and u=v+1/2, is a polynomial in nonnegative t,v with strictly positive rational coefficients for every nonzero monomial and strictly positive constant term. Exact coefficient counts are 72,80,81,81 respectively. These are unbounded polynomial identities, not sampled inequalities; they are reproducible by sims/check_coeff_low.py, which expands over rational coefficients and checks each sign. Since n>=r and r>=1, t,v>=0, so P>=0, strictly if d!=0. The positive denominator 12nu^4 preserves the sign. Summation cancels D_g exactly.

## First truncated degree r=n
The same sum over k=0,...,n includes exactly two forbidden endpoint contributions in the symmetrized F (the R_{n-1} factor cannot have index n). At k=0 or n subtract n^m[n(n+1)]^m from F; all other terms remain unchanged. The telescoping cancellation still holds. In the cubic case n-2u=0, so D_g=D1. At either endpoint the residual after that subtraction is exactly
- m=2: n^4(2n^2+n+1),
- m=3: n^6(21n^3+30n^2+26n+11).
These positive identities are independently checked in the exact script. The interior residuals stay nonnegative. This proves strict positivity at r=n, including n=1.

## Highest degree and scope
At r=0 both products have constant coefficient 1. At r=2n the two products each have one contributing monomial. If C_j=binom(2j,j), the coefficient difference is (C_{n-1}C_{n+1})^m-C_n^(2m)>0 by C_{j+1}/C_j=4-2/(j+1), increasing in j>=0. No statement about n<r<2n is inferred. This is a new partial proof with exact algebraic certificate; novelty beyond the scoped original question and independent review remain open.
