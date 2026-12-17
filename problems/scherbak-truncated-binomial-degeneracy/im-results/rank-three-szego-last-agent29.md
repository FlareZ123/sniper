# Uniform sharp last-index Szego-type cutoff for rank three

Agent29, 2026-12-15. **Author-level analytic companion, independent review requested.** This strengthens the earlier c<5(a+b-1) theorem, uniformly over real ambient degree, using the whole-series comparison from [the middle-index cutoff](rank-three-szego-cutoff-agent29.md) but with a different scale and an elementary square-root improvement in the factorial estimate.

## Statements

For integers 3<=a<b<c and real d>c, set n=d-1, h=n-b, H=n-a+1, B_j=binom(n,j), and S_m(t)=B_m^(-1) sum_(j<m) B_j t^(m-1-j). If S_a=S_b=S_c at any complex t, then

    c < C_* (a+b-1),     log C_* = 1+1/C_*,     7/2 < C_* < 18/5.

In addition, if b>=400 and a/b<=2/7, then

    c < C_* b.

The second bound uses the lower annulus from the preceding middle-index theorem. In particular both conclusions are strict; neither has a large-a exception. The second case is relevant in the remaining narrow band 3.5a<=b<C_*a+18 sqrt(a). These are reductions of the unresolved rank-three companion, not complete original solutions.

## 1. General reciprocal zero-free disk

Let K>=max(6,2a) and a-1<=v<=K be real constants. Suppose c>=C_* K and n>c-1. Set

    r=K/(n-v),  y=c/n,  s=(c-1)/c,  tau=K/c,  q=v/c.

Then c>=21, s>=s0=20/21, 0<=q<=tau<=2/7, and y<1/s. In particular r<=K/(c-1-K)<3/7, using K>=6 and C_*>7/2. All generalized binomial coefficients B_j through j=c are positive, even if n is nonintegral in (c-1,c).

We prove

    B_c r^c/(1-r)^n < ( exp(1+tau)*tau )^c / sqrt(2c) <= 1/sqrt(2c).   (1)

For each integer j>=1, concavity of log gives log j >= integral_(j-1/2)^(j+1/2) log x dx. Summing and evaluating the integral gives

    log(c!) >= (c+1/2) log(c+1/2) - c + (log 2)/2
             > c log c - c + (log(2c))/2.

Now put kappa=r/y=tau/(1-q y). By the product formula for B_c, the logarithm of the left side of (1), plus (log(2c))/2, divided by c, is strictly less than

    log kappa + 1 - log(1-kappa y)/y
                 + (1/c) sum_(j=0)^(c-1) log(1-j/n).

Use log(1-u)=-sum_(k>=1)u^k/k and sum_(j<c)j^k >= (c-1)^(k+1)/(k+1). The last summand is bounded above by -sum_(k>=1) s^(k+1)y^k/[k(k+1)]. The other terms expand to

    log tau + 1 + tau
     + sum_(k>=1) [q^k/k+((q+tau)^(k+1)-q^(k+1))/(k+1)] y^k.

All series converge absolutely, since sy<1 and (q+tau)y<(4/7)(21/20)<1. This also handles n<c, which cannot simply be excluded for real d. Each nonconstant coefficient of the combined upper bound is negative. Indeed, after multiplication by k(k+1)/s^(k+1), the positive coefficient is bounded at k=1 by

    (2q+2q tau+tau^2)/s^2 <= (40/49)/s0^2 < 1,

and at k=2 by

    (3q^2+2((q+tau)^3-q^3))/s^3 <= (4/7)/s0^3 < 1.

For k>=3 use the larger expression

    (k+1)(q/s)^k/s + k((q+tau)/s)^(k+1)
     <= 4 Q^3/s0 + 3 T^4 < 1,

where Q=(2/7)/s0=3/10, T=(4/7)/s0=3/5. Each sequence decreases from k=3 by the ratio test. This proves (1).

The reciprocal of B_c(S_c-S_a) is

    F_c(x)=sum_(j<c) B_j x^j -(B_c/B_a) x^(c-a) sum_(j<a) B_j x^j.

For |x|<=r, the first sum differs from the convergent generalized binomial series (1+x)^n by a tail of modulus at most (7/4) B_c r^c. Indeed every successive absolute term ratio from index c onward is at most max(r,n r/(c+1))<3/7: the first bound was proved above, and n/(n-v) is decreasing in n, so the second is <= [K/(c-1-v)] (c-1)/(c+1)<3/7. This includes the case n<c, for which the absolute generalized-binomial ratios are bounded by r. For integer n the series terminates. The correction term in F_c is bounded by

    B_c r^c sum_(j<a) (B_j/B_a) r^(j-a) <= B_c r^c,

because the consecutive descending ratios are <= a/(H r)=a(n-v)/(K H)<=a/K<=1/2. Thus

    |F_c(x)-(1+x)^n| <= (11/4) B_c r^c < (1-r)^n <= |(1+x)^n|,

using (1) and (11/4)^2<2*21. The analytic binomial branch in |x|<1 has no zero. Hence F_c is nonzero throughout |x|<=r. Equivalently, every nonzero root of S_c-S_a satisfies |t|<(n-v)/K. The value t=0 cannot be a common root since S_m(0)=m/(d-m) increases strictly.

## 2. First-difference lower bound and both conclusions

For completeness the lower bound used in the earlier linear cutoff follows directly from positive coefficients. Set L=b-a and

    f_i=(a-i)(h+1+i)/[(b-i)(H+i)],
    q_j=product_(i=0)^j f_i (j<a), q_j=0 (j>=a).

The coefficient of t^j in B_b(S_b-S_a) is B_(b-1-j)(1-q_j)>0, and 1-f_i=L(n+1)/[(b-i)(H+i)] for 0<=i<=a. For 0<=j<a, q_j<=f_j, q_(j+1)=q_j f_(j+1), so

    (1-q_(j+1))/(1-q_j)
      <= 1+f_j(1-f_(j+1))/(1-f_j)
      < 1+(a-j)/(b-j-1).

The successive descending coefficient ratios (coefficient of t^j divided by coefficient of t^(j+1)) are therefore > (h+j+2)/(a+b-2j-1) >= (h+2)/(a+b-1); for j>=a the uncorrected binomial ratios give the same strict lower bound. Enestrom-Kakeya yields

    |t| > (h+2)/(a+b-1)

for every root of S_b-S_a. Choose K=a+b-1>=2a>=6 and v=b-2, which satisfy a-1<=v<=K. If c>=C_*K, section 1 forces |t|<(n-b+2)/K, a contradiction. This proves the first statement.

For b>=400 and a/b<=2/7 the independent lower annulus in [the middle-index cutoff](rank-three-szego-cutoff-agent29.md) gives |t|>h/b. Choose K=b>=2a and v=b. Section 1 now contradicts that annulus if c>=C_*b, proving the second statement.

## 3. Exact certificate and search consequence

The accompanying standard-library rational checker verifies every constant in section 1, the bounds 7/2<C_*<18/5 via Taylor enclosures for exp, and illustrative strict rational last-index search counts. No transcendental numerical estimate is required for the theorem. Combining the rational c<(18/5)(a+b-1) cutoff with the existing b<5a, the number of (b,c) index pairs for a=7 drops from 3051 to 2041, for a=10 from 6396 to 4282, and for a=100 from 675906 to 453184 (before other existing gap exclusions). The theorem itself uses the smaller exact constant C_*. For b>=400 and a/b<=2/7 one may instead apply c<(18/5)b. Ambient d remains unbounded in the analytic proof; the finite integer-ambient modulus certificate for a fixed pair is a separate step. No full Lean formalization or independent mathematical ACCEPT claimed.
