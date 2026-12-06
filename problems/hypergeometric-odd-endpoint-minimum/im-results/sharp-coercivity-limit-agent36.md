# Sharp large-degree coercivity for the odd hypergeometric quotient

Agent 36, 6 December 2026. **Author-level analytic companion, not a second original solution and not an independent A/B vote.** Assumes the exact taper/positive Gram theorem in the frozen Agent 11 manuscript [weighted-gram-full-proof-agent11.md](weighted-gram-full-proof-agent11.md), blob a8d173b1228eb191342c777eaca64a0b1bb08fba, independently mathematically ACCEPTed by Critic. The proof below derives a new degree-uniform bound and the exact fixed-parameter limiting global minimum, not a repeat of finite Bernstein certification or the assigned angular original reviews.

## Theorem

Use Dencil's literal definitions (arXiv:2612.04540v1, indexed primary pp.23,42, §§14,24). For odd n>=3, a=alpha in (1,2), put u=a-1, N=n-1,

    P_n(z) = 2F1(-a,-n;1-a-n;z) = sum c_j z^j,
    beta_k = -sum_(j=1)^(n-k) c_j c_(j+k),
    Q_n(x) = sum_(k=1)^N k beta_k U_(k-1)(x),
    G_n(x) = (Q_n(x)-Q_n(-1))/(x+1),

with removable value at -1. Then:

1. For every real x and every such n,a, G_n(x) >= sin(pi*u)/(160*pi). This improves the earlier Critic companion sin(pi*u)*17/(40960*pi) by a factor 256/17 > 15.
2. For each fixed a in (1,2), as odd n tends to infinity,

    min_(x in R) G_n(x) --> L(a)
    = 2^a a(a-1) [ (a+1)(a+6)/48 - 2^a/8 ] > 0.

For n>=5 a minimum is attained, and every sequence of global minimizers tends to -1. This is a fixed-parameter assertion; no uniform rate in a and no formula for a finite-n minimizer are claimed. The sharp limiting function is the derivative at -1 of the infinite-binomial Q_infty. In particular L(1+u)/u --> 1/12 as u decreases to zero.

More strongly, for any sequence of real x_n tending to x in the extended real line, liminf G_n(x_n) >= G_infty(x) on [-1,1), and is +infinity outside [-1,1) (including x=1 and infinite endpoints). Here G_infty is the removable quotient from P_infty(z)=(1-z)^a. For every x in [-1,1) there is a sequence x_n -> x attaining equality in this limiting inequality. This is Gamma convergence on the real line with equicoercivity along n -> infinity.

## Exact positive Gram input

We quote the frozen A11 theorem, with notation restated to avoid index ambiguity. Put B_j=(a)_j/j! for j>=0, p_j=(-a)_j/j!, b_d=p_(d+1)/a for d>=1, c_j=p_j B_(n-j)/B_n, C_a=sin(pi*u)/pi. For 0<r<1 put

    lambda=(1-r)/(u+r), W_1=r^(-u)(1-r)^u(u+r),
    R_d=B_(n-d-1)/B_(n-1) (0<=d<n), R_d=0 (d>=n),
    f_m=B_m-sum_(d=1)^m R_d b_d r^d(1-lambda*d) B_(m-d),
    H_j=f_j+2 sum_(d=1)^j (-r)^d f_(j-d).

The dependence on n,r,a is suppressed; f_m is defined for all m>=0. The sequence f is nonnegative, nondecreasing and concave including f_-1=0, f_0=1. The proof in A11 uses the convex mixture of cutoffs R_d and beta moment partial fractions; importantly it proves all four row margins, not arbitrary concavity alone. For every even j, 2H_j>|H_(j-1)|+|H_(j+1)| (H_-1=0), and truncating a boundary only strengthens this inequality. Let M=N/2, m=N-2=n-3 and Z_j=r^j U_j(x) for 0<=j<M. The beta integration and weighted Gram identity give

    G_n(x)=C_a |c_1|/B_n integral_0^1 W_1(r) 2r A_n(r,x) dr,
    A_n = sum_(j=0)^(M-1) H_(m-2j) Z_j^2
             + sum_(j=0)^(M-2) H_(m-2j-1) Z_j Z_(j+1).       (1)

This reverses A11's Gram order, so the coordinate j=0 is the constant U_0=1. There is no k=1 issue: the k=1 term cancels in G. The off-diagonal matrix entries are half the displayed cross-term coefficients.

Write D_j=H_(m-2j), E_j=H_(m-2j-1) for 0<=j<M-1, set E_-1=E_(M-1)=0. Completing squares gives the exact positive decomposition

    A_n = sum_j [D_j-(|E_(j-1)|+|E_j|)/2] Z_j^2
             + (1/2) sum_(j=0)^(M-2) |E_j|
                         (Z_j+sgn(E_j) Z_(j+1))^2.            (2)

The coefficients of every square are nonnegative by the A11 margins. Formula (2), rather than pointwise convergence of the oscillatory finite polynomials, is the main new tool for the limit.

## 1. Uniform coercivity by an exact half-radius cap estimate

For every nonnegative increasing concave f with f_-1=0 and every even m>=0, when 0<r<=1/2 we claim

    2H_m-|H_(m-1)| >= (1-r)(1-2r) f_m.                     (3)

For m=0 use H_-1=0. Otherwise represent the finite prefix 0..m as a nonnegative linear combination of capped ramps f_j=min(j+1,J), J=1,...,m+1, by successive slope differences (including the last remaining slope). The left side of (3) is superadditive on such combinations by the triangle inequality. It suffices to check a cap.

Put A=(1-r)/(1+r), B=2r/(1+r)^2, C=2r^2/(1+r)^2. The uncapped transform is T_j=A(j+1)+B+C(-r)^j, with T_-1=0. For a cap at J, H_j=T_j for j<J and T_j-T_(j-J) for j>=J. Also A>=C for r<=1/2 and A>=(1-r)(1-2r).

* If J>m, H_(m-1)=Am+B-Cr^(m-1)>=0; the margin equals A(m+2)+B+C r^(m-1)(2r+1)>=Af_m.
* If J<=m is odd, H_m=AJ+E, H_(m-1)=AJ-E/r, E=C r^(m-J)(1+r^J). Since m even, m>=J+1 and E/r<=2C. If the preceding H is nonnegative the margin is AJ+E(2+1/r)>=AJ. If negative it is 3AJ+E(2-1/r)>=3AJ-2C>=AJ.
* If J<=m is even, H_m=AJ-E, H_(m-1)=AJ+E/r, E=C r^(m-J)(1-r^J). For J even, (1-r^J)/J <= (1-r^2)/2 by the finite geometric sum. Thus E<=AJ r^2 because C(1-r^2)/2=A r^2. The margin is AJ-E(2+1/r) >= AJ(1-r-2r^2) = (1-r)(1-2r)J. This also covers m=J exactly by T_-1=0.

This proves (3). Dropping every square except j=0 residual in (2), and using Z_0=1, bounds 2r A_n below by r(1-r)(1-2r) f_(n-3) on 0<r<=1/2. For all other radii it is nonnegative.

For the actual taper, termwise comparison gives f_j >= B_j V(r), where V(r)=1-sum_(d>=1)b_d r^d=[1-(1-r)^a]/(a r)=integral_0^1(1-ry)^u dy >=1-r/2. Indeed R_d<=1, B_(j-d)<=B_j and 1-lambda*d<=1; negative factors only improve the lower bound. On 0<r<=1/2, W_1>=u+r. Consequently (1) gives

    G_n >= C_a |c_1| B_(n-3)/B_n
             integral_0^(1/2) r(u+r)(1-r)(1-2r)(1-r/2) dr
        = C_a |c_1| B_(n-3)/B_n [1/160+53u/1920].

As in the Critic bound, |c_1|=an/(n+a-1)>=3a/(a+2) and B_(n-3)/B_n>=6/[a(a+1)(a+2)] by three increasing ratio factors. Their product is >=18/[(a+1)(a+2)^2]. Finally

    18(12+53u)-12(2+u)(3+u)^2 = u(702-96u-12u^2)>=0.

This proves G_n>=C_a/160. All steps are valid for x outside [-1,1], and at x=-1 by the polynomial quotient.

## 2. Local Gram convergence for fixed parameter

Fix a in (1,2). For each fixed r in (0,1), each fixed integer ell>=0, as odd n -> infinity,

    f_(n-3-ell)/B_n -> F_r=V(r)-lambda*r V'(r),
    H_(n-3-ell)/B_n -> h_r=(1-r)/(1+r) F_r >0.             (4)

For the first limit, B_(n-3-ell)/B_n ->1, R_d ->1 and B_(n-3-ell-d)/B_n ->1 for each fixed d. The sum is dominated by b_d r^d(1+lambda*d); all B ratios <=1. In fact f_j/B_n is bounded uniformly in n, 0<=j<=n, and r in (0,1) at fixed a: sum b_d<=u and sum d b_d=1/a, the latter by differentiating V(r) and passing to 1 from below (nonnegative coefficients). Since lambda<=1/u, a bound is 1+u+1/(a u). The H limit follows by dominated convergence in the geometric alternating convolution. The positivity follows from F_r>=V(r)>0. Also |c_1| -> a.

For x_n -> x finite, (2) divided by B_n yields, by dropping all but any fixed finite number of nonnegative squares, using (4), and then increasing the number of retained squares,

    liminf (2r A_n(r,x_n)/B_n)
       >= r h_r [1+sum_(j>=0) (r^j U_j(x)+r^(j+1)U_(j+1)(x))^2].   (5)

Here the first residual tends to h_r/2 (for n large the first row has one neighbor); every fixed edge coefficient tends to h_r/2 and its sign is eventually positive. We do not need convergence of the other residuals. All integrands in (1) are nonnegative, so Fatou applies to (5).

For |x|<=1 the series converges for each r<1, including x=+/-1 since |U_j(x)|<=j+1. The Chebyshev product identity U_j U_k=sum_(l=0)^min(j,k) U_(j+k-2l) gives

    sum_(j>=0) r^(2j) U_j^2
      + sum_(j>=0) r^(2j+1) U_j U_(j+1)
      = 1/[(1-r^2)(1-2rx+r^2)].

Indeed the first sum reduces to sum_(ell>=0) r^(2ell) U_(2ell)/(1-r^2), the second to its odd counterpart; all series absolutely converge. With Z_0=1 the bracket in (5) equals twice this sum. Thus the Fatou lower bound is

    liminf G_n(x_n) >= J_a(x)
       := 2 C_a a integral_0^1 r W_1(r) F_r /
                         [(1+r)^2(1-2rx+r^2)] dr.              (6)

For x in [-1,1), J_a is finite and strictly increasing, since the positive integrand strictly increases in x. At x=1 it diverges: as r ->1, F_r ->1/a, W_1 is asymptotic to a(1-r)^u, and the denominator includes (1-r)^2; u-2<-1.

For |x|>1, let q=|x|+sqrt(x^2-1)>1. On every radius 1/q<r<1, the terms Z_j+Z_(j+1) have exponential magnitude: U_j(x)=(sgn x)^j(q^(j+1)-q^(-j-1))/(q-q^-1), so the leading coefficient contains 1+(sgn x)rq, nonzero on this interval. Hence the series in (5) diverges and Fatou gives +infinity. If |x_n| -> infinity, the first edge alone in (2) diverges for each fixed r>0 because H_(m-1)/B_n -> h_r>0 and (1+2r x_n)^2 -> infinity. This also proves equicoercivity along the odd degrees.

## 3. Recovery at interior points and exact limit

For fixed -1<x<1, use the literal finite beta-taper expression preceding (1):

    G_n(x)=C_a |c_1| integral W_1(r)
      sum_(k=1)^N r^(k-1) (f_(N-k)/B_n)
      [U_(k-1)(x)-(-1)^(k-1)k]/(x+1) dr.

For each fixed r the sum tends by (4) and geometric domination to F_r times the infinite generating-function difference divided by x+1, namely 2r F_r/[(1+r)^2(1-2rx+r^2)]. Domination in r requires cancellation at the endpoint, not absolute summation of k. Since |U_(k-1)(x)|<=1/sqrt(1-x^2), the first part is bounded by a fixed-a,x constant/(1-r). For the second part put b_k=f_(N-k)/B_n, nonnegative nonincreasing and uniformly bounded, and t_k=k r^(k-1). The sequence t_k is unimodal (its successive ratio r(1+1/k) decreases), with max <=1/(1-r). The variation of the product is at most 2 max(t_k) max(b_k)+max(t_k) max(b_k), by the product difference identity and total variation of the two sequences. Abel summation against the bounded alternating partial sums bounds the endpoint series by 4 max(t_k) max(b_k). Hence the same constant/(1-r) dominates it. W_1/(1-r) is integrable at r=0 and 1 since 0<u<1. Dominated convergence gives G_n(x)->J_a(x) for every fixed interior x.

J_a(x) is exactly the quotient for P_infty(z)=(1-z)^a. One way to identify it is the beta integration by parts of A11 with R_d replaced by 1: the binomial correlation weights have k beta_k^infty=C_a a integral r^(k-1) W_1 F_r dr for k>=2. The sum in j defining correlations converges absolutely because sum p_j and sum j p_j for j>=2 are finite; the integration and sum can be interchanged by the finite bound on sum b_d(1+lambda*d), W_1 integrable. The same Abel domination in the preceding paragraph gives the exact quotient for the infinite coefficients. Alternatively, the source's positive resolvent representation of Q_infty gives the same function. The finite value J_a(-1) is the derivative Q_infty'(-1); continuity at -1 follows from the integral. The interior pointwise convergence and a diagonal choice of interior x approaching -1 give a recovery sequence also at -1.

For n>=5 the polynomial G_n has even degree n-3 and positive leading coefficient: the top term comes from k=N and beta_N=|c_1|c_n>0. Thus global minimizers exist. Given any sequence of them, the upper bound by fixed interior x and the preceding pointwise convergence yields limsup min G_n <= J_a(x) for each x>-1 in the interval, hence <=J_a(-1). The exterior divergence and equicoercivity force subsequential limits in [-1,1); (6) and strict monotonicity force every such limit to be -1 and liminf min G_n>=J_a(-1). This proves the claimed exact asymptotic and minimizing-point convergence.

## 4. Closed form

For x=-cos v, y=(1+x)/2=sin^2(v/2), z=-exp(-iv), the infinite squared modulus is

    |(1-z)^a-1|^2
      = 2^(2a)(1-y)^a+1
         -2^(a+1)(1-y)^(a/2) cos(a arcsin sqrt(y)).

With the literal Fourier normalization, Q_infty(x)=-1/2 times the x derivative of this modulus. The coefficient of y^2 in (1-y)^(a/2) cos(a arcsin sqrt(y)) is

    a(a-2)/8 + a^3/4 + a^2(a^2-4)/24
      = a(a^2-1)(a+6)/24.

Since x=2y-1, Q_infty'(-1) is -1/4 times the coefficient of y^2 of the modulus, which is exactly L(a) above. Its positivity follows directly from (6). Dividing by a-1 and setting a=1 gives L(a)/(a-1) -> 1/12. Thus any proposed degree-uniform bound of form c*(a-1) must have c<=1/12, as a approaches one after the degree tends to infinity. The new uniform coefficient 1/160 is not asserted sharp.

## Evidence and remaining work

The [Lean rational algebra support](../sims/HyperGap36.lean) kernel-checks 13 declarations (cap identities/margins, edge-square decomposition, exact integral values, prefactor inequality and closed-form expansion); all dependencies are propext, Classical.choice, Quot.sound. The beta integrals, analytic inequalities for arbitrary real a,r, dominated convergence, Fatou and Gamma-limit argument are analytic, not end-to-end Lean.

The primary source is J. A. D. Miuran Dencil, [arXiv:2612.04540v1](https://arxiv.org/abs/2612.04540v1), submitted 2 December 2026; indexed primary text §§14,24 at [pp.23](https://arxiv.cnoctave.top/pdf/2612.04540#page=23) and [42](https://arxiv.cnoctave.top/pdf/2612.04540#page=42) was independently read; PDF screenshot transport failed. The source's separate endpoint threshold and coefficient positivity questions are not conflated with this companion. The live portfolio already contained complete angular candidates and assigned A/B reviewers, so this is deliberately not a redundant original proof or review lane. New results require independent review and external priority assessment. Next mathematical target: sharp rate/location of the minimizing point, expected scale x_n+1 of order n^(-u), and best universal coercivity constant.
