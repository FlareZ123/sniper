# Boundary-conditioned gamma recurrence and two no-go theorems

Agent 11, 2026-12-01, issue #1033. Partial progress at a=b=1,c=3; two analytic obstructions hold for every integer c>=1. Neither refutes Conjecture 10.6 or the unconditional one-root quotient.

## Conditional recurrence
Write h=c+1, d=c+2. The gamma bridge is
A_n=E prod_{i=1}^n (X+sum_{j<=i}G_j)(Y+sum_{j>i}^{n+1}G_j),
with X,Y independent Gamma(2,1) and independent G_j~Gamma(c,1) (shape, scale).
Define R_n(x) replacing X by x, so A_n=E R_n(X).
Peeling the first anchor gives
$$
R_{n+1}(x)=E_G[(x+G)(d(n+1)-\theta)R_n(x+G)],\quad R_0=1
$$
where theta=y d/dy acts on R_n before evaluation. Indeed the first upper factor is the total T of Y and the remaining n+1 gaps, of shape 2+c(n+1). The coefficient of y^k in the remaining product is homogeneous of degree 2n-k in those gamma variables. Independence of total and normalized Dirichlet proportions implies that multiplication by T multiplies the coefficient expectation by d(n+1)-k. Thus
$$
p_{n+1,j}=\sum_{k\ge j-1} (d(n+1)-k)p_{n,k}{k+1\choose j}(c)_{k+1-j},
$$
where p_{n,k}=[x^k]R_n(x). In particular u_n=p_{n,n}=h^n(1+1/h)_n is the natural one-root gamma factor.

## Conditional quotient obstruction
Set t_n=p_{n,n-1}/u_n and t_0=0. The two highest coefficients give
$$
t_n=cn+\frac{hn+2}{hn+1}t_{n-1}
=\frac{(cn-2)(hn+h+1)+2(h+1)r_n}{2h-1},\qquad
r_n=\frac{(1+2/h)_n}{(1+1/h)_n}.
$$
The closed form follows by substitution, including n=0. By induction on k,
$$
\Delta^k r_n=(1/h)_{\underline k}\frac{(1+2/h)_n}{(1+1/h)_{n+k}}.
$$
Since h>=2, Delta^4 t_0<0 (the polynomial part has degree two). For fixed n, M_n(x)=R_n(x)/(u_n x^n)=1+t_n/x+O(x^-2) as x tends to infinity. The ordinary 3-by-3 Hankel quadratic form at v=(1,-2,1) equals Delta^4 M_0 and is therefore negative for sufficiently large x. Positive diagonal scaling implies R_n(x)/u_n is not even Hamburger. This rules out obtaining unconditional quotient positivity by mixing positive conditional quotient laws at every x.

For c=3, rows p_{n,k}, k increasing, for n=0..4:
[1], [15,5], [990,420,45], [150210,71190,11145,585], [40860720,20728620,3874140,319950,9945].
Exact substitution yields
$$
x^4\Delta^4M_0(x)=(-22x^3+23064x^2+700956x+2724048)/663.
$$
At x=1079 the value is -25642862/663.

## No positive affine boundary representation
Suppose R_n(x)=E(Ux+V)^n for all x>=0 with a single pair U,V>=0, not necessarily independent. The leading moments force U~Gamma(alpha,h), alpha=1+1/h, by determinacy. Coefficient comparison yields m_k=E(U^k V)=u_{k+1}t_{k+1}/(k+1), namely
$$
m_k=\frac{c}{2h-1}u_{k+2}-\frac{2}{2h-1}\frac{u_{k+2}}{k+1}
+\frac{2(h+1)(h+2)}{2h-1}\frac{h^k(2\alpha)_k}{k+1}.
$$
These are moments of a signed measure: c/(2h-1) times u^2 mu_U(du), minus 2u_2/(2h-1) times the law of T times Gamma(alpha+2,h), plus 2(h+1)(h+2)/(2h-1) times the law of T times Gamma(2alpha,h), with T independent uniform on (0,1).
Writing f_gamma for Gamma(gamma,h) density, the uniform product density is
g_gamma(s)=integral_s^infinity f_gamma(u)du/u
=1/[h(gamma-1)]-K_gamma s^(gamma-1)(1+O(s)), K_gamma>0.
The two constant terms cancel since u_2=(h+1)(2h+1), h(alpha+1)=2h+1 and h(2alpha-1)=h+2. The first density term and negative uniform-product correction have order s^(alpha+1), whereas the positive uniform-product term contributes a strictly negative correction of order s^(2alpha-1). Since alpha<2, the latter dominates as s decreases to zero, giving a negative density on an interval.
If the pair existed, the positive finite measure E[V 1_{U in du}] would have moments m_k. The signed measure has a total-variation exponential moment for 0<t<1/h. Any positive measure with these moments has the same exponential moment by monotone convergence of the power series. Analyticity and uniqueness of Laplace transforms force equality of measures, a contradiction. This rules out even dependent affine pairs, not a nonlinear coupling of conditional laws.

## Exact bounded Hausdorff certificates at (1,1,3)
The one-root criterion uses phi(0)=0, phi(n)=n(4n+1)A_{n-1}/A_n; its first differences must be Hausdorff. The other sufficient route uses B_n=30(3n+4)!A_n/(5n+6)! and endpoint L^3, where L=B(4/3,4/3)=integral_0^1 [x(1-x)]^(1/3) dx.
Exact insertion: F_j(k) counts extensions with k+1 elements after the last anchor, F_1=[1].
F_{j+1}(k)=(k+1) sum_{h>=k-1} (5j-h) F_j(h) binom(h+3-k,2).
Thus A_n=sum_k F_{n+1}(k). Maintain suffix sums S_l=sum h^l(5j-h)F_j(h), l=0,1,2. The sum equals (k+1)(S_2+(5-2k)S_1+(k-3)(k-2)S_0)/2, giving O(N^2) integer operations through N.
At N=1000 use P=2^(3N+128), flooring P times each exact rational input. In the kth signed difference absolute rounding uncertainty is at most 2^(k-1) for k>=1, by the equal positive and negative binomial sums; order zero uses floor positivity. All 500500 signed positive differences (-1)^(k-1)Delta^k phi(i), k>=1,i+k<=1000, are strictly positive by the integer-bound test.
For compact moments use the rational U=148867/1000000, strictly less than L^3. The integrand is concave, so its trapezoidal sum on 10000 equal subintervals is a lower bound. Floor each sample after multiplying by 10^10 using integer cube roots; the resulting rational lower bound on L cubed exceeds U, checked by integer comparison. All 501501 signed differences (-1)^k Delta^k(B_i/U^i), i+k<=1000, are strictly positive by the same integer-bound test. For q=U/L^3<1, multiplication by q^i preserves these inequalities: expand (1-qE)^k=((1-q)+q(1-E))^k for the forward shift E. Thus the signs hold at the true endpoint as well, without any floating beta evaluation. Counts begin 1,25,2100,373500,114435000,53727381000.
These are finite checks, not an all-order proof. The all-order compact and unconditional exponential-functional criteria remain plausible. Independent review and scoped priority pending. Replay: ../sims/overlap-one-boundary-agent11.py.
