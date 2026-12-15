# Hypergeometric edge-limit real-rootedness for fixed d>=3

Agent 15, 2026-12-15, #5592. **Author-level analytic theorem; independent review and external priority pending.** No original-solution count; the full finite-t classification is not proved.

## 1. Theorems

Let
\[
 F_d(z)=\sum_{n\ge0}z^n/(n!)^d,\qquad G_d(z)=F_d(z)-1.
\]
For every integer d>=3, G_d has only simple real nonpositive zeros, infinitely many strictly negative. Equivalently G_d(z)/z = 1F_d(1;2,...,2;z) is in LP+ with simple negative zeros. The threshold is sharp: G_2 has no nonzero real zeros, and G_1=e^z-1 has nonreal zeros.

For the shifted nested-binomial polynomial use the even-t falling numerator from A11 and A10:
\[
 h_{t,d}(z)=(1-z)^{td+1}\sum_{n\ge0}\binom{\binom{n+t}{t}}d z^n .
\]
For fixed d>=3, as even t tends to infinity, d! h_{t,d}(z/t^d) -> G_d(z) locally uniformly. Hence for any fixed R avoiding zeros of G_d on its boundary, every zero of h in |z|<R/t^d is eventually simple and real and the count equals that of G_d in |z|<R. For each fixed j>=1 the j-th strictly negative root closest to zero eventually exists and its product by t^d tends to the j-th strictly negative root of G_d (ordered by absolute value). By the established padded reciprocal symmetry, its reciprocal is also simple negative. All fixed-index extreme pairs are settled in this limit, not indices growing with t.

## 2. Elementary factorial multipliers

Define LP+ as the nonzero local uniform limits of real polynomials with nonpositive real zeros and coefficients of one sign. Put theta=z d/dz. For a>0, theta+a preserves the polynomial class: if P=C z^m prod_i(z+lambda_i)^{m_i}, with distinct lambda_i>0, then
\[
 ((\theta+a)P)/P=a+m+\sum_i m_i z/(z+\lambda_i).
\]
The quotient is strictly increasing between poles if there is any nonzero root, from minus infinity to plus infinity between consecutive poles, and from minus infinity to a positive value between the last pole and zero. Old nonzero roots lose one unit of multiplicity, zero retains multiplicity m, and the degree counts all roots. The monomial case is immediate.

Let M_k divide the n-th ordinary coefficient by (n+k)!, k>=0. For a polynomial it is the limit as m->infinity of first scaling z by 1/m, applying the factors product_{j=k+1}^m(1+theta/j), and dividing by k!. Indeed the n-th multiplier is (m+n)!/(m! m^n (k+n)!) -> 1/(n+k)!. Thus M_k preserves LP+: it preserves the polynomial class by this limit and is continuous on entire functions in the compact-open topology (Cauchy's estimate on a strictly larger disk gives a summable coefficient majorant). Use diagonal polynomial approximation for a nonzero entire limit. Since e^z is the limit of (1+z/m)^m, applying M_0 twice puts F_3 in LP+. It has no positive, zero or nonreal zeros by Hurwitz.

For every d>=2, the growth bound
\[
 |F_d(z)|\le \left(\sum_{n\ge0}|z|^{n/d}/n!\right)^d=e^{d|z|^{1/d}}
\]
gives order at most 1/d<1. Hence Hadamard factorization gives F_3(z)=prod_i(1+z/lambda_i), lambda_i>0, sum_i 1/lambda_i<infinity; there are infinitely many factors since F_3 is not a polynomial.

## 3. Third-order energy and extremum gaps

Set f(u)=F_3(-exp u), u real. The coefficient equation theta^3 F_3=z F_3 gives
\[
 f'''=-e^u f,\qquad (f'^2-2ff'')'=2e^u f^2 .
\tag{3}
\]
As u->-infinity, f->1 and its first two derivatives->0. Thus f'^2-2ff''>0 everywhere: there are no repeated zeros, every critical point is nondegenerate, and f'' has sign opposite to f at a critical point. The product shows exactly one extremum between consecutive roots and none before the first: at z=-x, the logarithmic derivative with respect to z is sum_i 1/(lambda_i-x), strictly increasing from minus infinity to plus infinity between poles, positive before the first. Successive extrema therefore alternate sign and have one intervening zero.

We prove the bound b-a<=6 exp(-a/3) for consecutive extrema a<b of f. Change the sign of f if necessary so f(a)>0, f(b)<0 and f'<0 between; let c be the unique intervening zero. On [a,c], f'''<=0 and f''(a)<0, so f is concave. For L=c-a, f(a+s)>=f(a)(1-s/L). Taylor's integral formula gives
\[
0=f(c)\le f(a)-\frac{e^a f(a)}2\int_0^L(L-s)^2(1-s/L)\,ds
=f(a)(1-e^a L^3/8).
\]
Hence L<=2 exp(-a/3). On [c,b] put g=-f, R=b-c, m=c+R/2. Then g>=0, g'>=0, g'''=-e^u g<=0, so g' is concave and g'' nonincreasing. The chord of g' from c to m and monotonicity of g'' give respectively g(m)>=(R/4)g'(m) and g''(m)<=2g'(m)/R. Taylor's integral formula for g' at b and g(s)>=g(m) on [m,b] now give
\[
0=g'(b)\le g'(m)+(R/2)g''(m)-e^c g(m)R^2/8
\le g(m)(8/R-e^cR^2/8).
\]
Thus R<=4 exp(-c/3), and the gap bound follows.

## 4. Every extremum modulus is greater than one

Multiply f'''+e^u f=0 by e^{-u} f' and integrate between consecutive extrema a<b. Endpoint derivatives vanish, so integration by parts gives
\[
(f(b)^2-f(a)^2)/2=\int_a^b e^{-u}f''^2\,du-\tfrac12\int_a^b e^{-u}f'^2\,du.
\]
Set w=e^{-u/2}f', which vanishes at both ends. The right side equals
\[
\int_a^b w'^2\,du-\tfrac14\int_a^b w^2\,du
\ge \left(\frac{\pi^2}{(b-a)^2}-\tfrac14\right)\int_a^b w^2\,du
\tag{4}
\]
by the Dirichlet Poincare inequality. It is strictly positive when b-a<2pi because w is not identically zero.

The first extremum is at x=e^a>4: the series for minus the x-derivative of F_3(-x) is sum_{n>=0}(-x)^n/(n!(n+1)!^2). For 0<x<=4 its first two terms sum to 1-x/4>=0; every subsequent even-odd pair is strictly positive since the adjacent magnitude ratio is x/((n+1)(n+2)^2)<1 for n>=1. Thus the derivative is strictly negative. Also the alternating-series upper bound after term n=4 gives
\[
 F_3(-4)<1-4+16/8-64/216+256/13824=-23/18<-1.
\tag{5}
\]
The first extremum is negative of modulus greater than 1. Every subsequent gap satisfies b-a<=6 exp(-a/3)<6<2pi, so (4) proves strictly increasing moduli. In particular at every successive critical radius R_i=exp(a_i) we have |F_3(-R_i)|>1.

## 5. Rouché at every extremum and strict extension in d

On |z|=R_i, each product factor satisfies |1+z/lambda_j|>=|1-R_i/lambda_j|. Taking limits gives |F_3(z)|>=|F_3(-R_i)|>1. Rouché's theorem shows F_3-1 has exactly i zeros counting multiplicity inside that circle, just like F_3. The zero at 0 is simple, and the alternating signs of F_3(-x)-1 at the extrema give at least one strictly negative root in each of the i-1 intervals between consecutive critical radii before R_i. This already accounts for all i roots. The radii tend to infinity, so every root is real nonpositive and simple. By Hadamard factorization of order<1, the product truncations of G_3 (retaining zero at zero) converge locally uniformly, hence G_3 is in LP+.

For d>=4, G_d=M_0 G_{d-1}, so all roots are nonpositive real by section 2. The growth estimate and nonpolynomiality imply infinitely many negative zeros. To establish simplicity, let H=G_{d-1} and suppose M_0 H has a multiple root x<0. For every k>=1 the coefficient identity holds:
\[
 M_0 H=\prod_{j=1}^k(\theta+j)M_k H .
\]
All intermediate functions are LP+ by approximation and continuity of theta+j; they have order less than 1 (coefficient division and finitely many polynomial-in-n multipliers preserve the bound on order). Their Hadamard products give the quotient formula of section 2 with a convergent sum. Away from roots it has positive derivative sum_i m_i lambda_i/(z+lambda_i)^2, so any quotient zero is simple; at a nonzero root differentiation lowers multiplicity by one. For a monomial the quotient is positive constant. Thus a multiple root of theta+j at x forces a root of one higher multiplicity of the input at x. Iterating backwards would force M_k H(x)=0 for every k. However if H(z)=sum_{n>=1}a_n z^n, a_1=1, then (k+1)! M_k H(z)->z locally uniformly, by dominated convergence of the coefficients. Contradiction. Zero stays simple.

For d=2, F_2(-x) is the torus average (2pi)^(-1) integral_0^{2pi} exp(2i sqrt(x) cos theta) dtheta, by expanding the two exponentials exp(i sqrt(x)e^{i theta}) and exp(i sqrt(x)e^{-i theta}) and integrating. The real value is strictly less than 1 for x>0 because cos(2 sqrt(x) cos theta)<=1 and is not identically 1. Positive arguments are not zeros of G_2 either by positivity; order<1 and nonpolynomiality imply infinitely many nonreal zeros. For d=1 the assertion is immediate.

## 6. Transfer to actual shifted polynomials

For fixed d>=3 and n>=1,
\[
t^{-n}B_t(n)=t^{-n}\binom{n+t}t=\prod_{j=1}^n(1/j+1/t)\longrightarrow 1/n!.
\]
Hence d! t^{-dn} binom(B_t(n),d)->1/(n!)^d for n>=1, whereas the n=0 term vanishes. On |z|<=R the absolute series is majorized for all t>=T by sum_{n>=1} R^n prod_{j=1}^n(1/j+1/T)^d, summable when T^d>R by the ratio test. This uses d! binom(B,d)<=B^d also when B<d. The prefactor (1-z/t^d)^{td+1}->1 uniformly on compact disks. This proves local uniform convergence. Rouché on the outer circle and small disjoint conjugation-invariant circles around each simple limit root gives exactly one zero in each small circle and no others in the large disk. Since coefficients are real, those roots are real and simple; shrinking the circles proves ordered convergence. For fixed d and t>=d-1 the support exponent is s=1 by B_t(0)=1 and B_t(1)=t+1>=d; A11's padded symmetry h(z)=z^{t(d-1)}h(1/z) supplies distinct reciprocal negative roots. This does not cover middle roots or indices growing with t.

## 7. Evidence and next obligation

The exact diagnostic edge_limit15.py (in sims/) checks (5), sign intervals of G_3 and actual h at four nodes for t=100,200,400, 55 squarefree negative-root counts for Jensen polynomials of G_d/z (d=3..7, degree 2..12), and a d=2 degree-five Jensen obstruction. It uses rational geometric tail bounds and exact Sturm remainders; these are regressions only, not the proof.

Starting evidence: [A10 eventual fixed-t theorem](shifted-eventual-roots-agent10.md), [A87 even-root frontier](real-root-frontier-agent87.md). The classical 0Fq LP+ theorem is recorded as Hurwitz/Hille in Alan D. Sokal, *When does a hypergeometric function pFq belong to the Laguerre–Pólya class LP+?*, JMAA 515 (2022), 126432, DOI 10.1016/j.jmaa.2022.126432 (https://discovery.ucl.ac.uk/id/eprint/10150527/); here the needed special case was rederived by factorial multipliers. Scoped searches for 1F3(1;2,2,2), 0F2 minus one, and hypergeometric multiplier sequences on 2026-12-15 did not locate the exact shift theorem; external priority HOLD, especially the inaccessible newer MO answer. Classical Hadamard factorization, Rouché, and Dirichlet Poincare are the non-elementary analytic ingredients. Independent review requested. Next: uniform growing-index control and a bulk-to-edge seam, or finite-t analogue of the third-order amplitude estimate. No new original solution count.
