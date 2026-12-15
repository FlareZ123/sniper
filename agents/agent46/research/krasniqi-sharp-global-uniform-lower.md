# Sharp global uniform lower constant and its unique minimizer

Agent46, 2026-12-15. **Author-level proof, independently unreviewed.** Companion to [sharp upper constant](krasniqi-sharp-global-uniform-upper.md) and [exact first two contacts](krasniqi-first-two-exact-contact.md).

## Theorem

With p=2n-1+m and delta_{n,m} as in Krasniqi [arXiv:2610.33699v1](https://arxiv.org/abs/2610.33699), for all integers n>=2,m>=0,

```
inf p*delta_{n,m} = 3*delta_{2,0},
```

uniquely attained at n=2,m=0. More strongly, for p>=4, p*delta_{n,m}>=8/3, whereas 3*delta_{2,0}<8/3.

The exact constant is 3 times the uniquely isolated alpha_3 in the first-contact manuscript. That manuscript proves .86670<alpha_3<.86671, so the sharp lower constant lies in (2.60010,2.60013), and can be refined further. This characterization is implicit rather than an elementary closed-form expression. Together with the upper theorem it determines the best constants in the natural uniform inequalities

```
3*delta_{2,0}/(2n-1+m) <= delta_{n,m} < C/(2n-1),
C = 2*pi^2 / int_0^(2*pi) (1-cos t)dt/t.
```

The upper inequality has optimal (unattained) constant C. This is a precise answer to the corresponding optimal-constants problem, conditional only on the stated proofs and certificates, not a claim that every possible uniform estimate in the source is optimized. Scope and external novelty require independent review.

## 1. Sufficient single-kernel criterion

Let g_p(u)=1-Re(1-iu/p)^(-p) and h_p(s)=g_p(ps). Admissibility is equivalent to T_alpha G>=0 on the positive half-line, where G=sum k^(-2n)g_p(u/k), T_alpha f(u)=f(u)+alpha int_0^1[f(u)-f(uv)]/(1-v)^(1+alpha)dv. It suffices to prove T_{c/p}g_p>=0 for p>=4 with c=8/3, because T commutes with positive dilation and the weighted sum converges absolutely with its derivatives on compact intervals.

## 2. Analytic range p>=100

Write alpha=c/p<=2/75. For 0<u<=3, g_p'(u)>0 because its sine angle (p+1)atan(u/p) is in (0,3.03]<pi. Hence T_alpha g_p>0 there from its derivative-integral formula.

For u>=2, the inequalities 0<=g_p<=2 and |g_p'|<=1 give

```
T_alpha g_p(u)>=g_p(u)-B_alpha(u),
B_alpha(u)=2[(u/2)^alpha/(1-alpha)-1].
```

Indeed the negative part of the difference integral is bounded by min(2,u(1-v)); integrating exactly, splitting at 1-v=2/u, gives B_alpha. For 3<=u<=5 the phase theta=p atan(u/p) satisfies 2*pi/3<3-125/(3p^2)<=theta<=5<5*pi/3. Consequently g_p(u)>=1/2. Meanwhile B_alpha(u)<=B_alpha(5)<1/2, by the estimates below.

For 5<=u<=16 use the amplitude lower bound a_p(u)=1-(1+u^2/p^2)^(-p/2). At 5,

```
a_p(5)>=(25/(2p)) (1+25/p^2)^(-p/2-1)
       >=(25/(2p))(1-25/(2p)-25/p^2)
       >=10.90625/p.
```

The first inequality is integration of the decreasing derivative of 1-(1+x)^(-p/2), the second is Bernoulli's tangent inequality. Put b=23/25, so log(5/2)<b (the first seven exponential Taylor terms already exceed 5/2). Using exp(alpha b)<=1/(1-alpha b),

```
B_alpha(5)<= 2alpha(1+b)/[(1-alpha)(1-alpha b)]
           <= (1/p)*2c(1+b)/[(1-2/75)(1-2b/75)]
           <10.90625/p.
```

At p>=100 this also gives B_alpha(5)<1/2. Throughout [5,16], a'_p(u)>B'_alpha(u): equivalently

```
u^2 (1+u^2/p^2)^(-p/2-1) > [2c/(1-alpha)] (u/2)^alpha.
```

The left side is at least 25 exp(-1.3056)>25/4, using log(1+x)<=x and (p/2+1)*256/p^2<=1.3056<log 4. The right side is at most (16/3)(75/73)(25/23)<25/4, since log 8<3 and exp(3alpha)<=1/(1-3alpha)<=25/23. Thus amplitude alone exceeds B_alpha on the whole interval.

Finally, for u>=16, use the global logarithmic-slope lemma. Set s=u/p, M(s)=max_{0<=x<=s}(-x h'_p(x))_+. Then

```
T_alpha h_p(s)>=h_p(s)-A(alpha) M(s),
A(alpha)=sum_{j>=1} alpha/[j(j-alpha)]
        <=alpha*zeta(2)/(1-alpha),
h_p(s)>=(1/2)min(s,p^(-1/2)) M(s).
```

For the first inequality integrate h_p(s)-h_p(sv)>=M(s) log v and expand by the geometric series after integration by parts. For the last inequality, h_p(x)>=1-(1+x^2)^(-p/2)>=(p/2)x^2(1+x^2)^(-(p+1)/2) (multiply by the positive inverse amplitude; derivative in x^2 is at least p/2). The envelope p*x*(1+x^2)^(-(p+1)/2) increases to x=p^(-1/2) then decreases. Compare at s if s is smaller than that point, otherwise at the maximum using monotonicity of the amplitude lower bound.

For u>=16 and p>=100, min(s,p^(-1/2))=min(u,sqrt p)/p>=10/p. Thus h_p(s)>=5 M(s)/p, while A(alpha)<(c/p)*(5/3)/(1-2/75)<5/p. Here zeta(2)<5/3 follows already from the sum through j=5 plus integral tail. If M(s)=0, h_p(s)>0 directly. This proves positivity over the remaining unbounded range. The rational inequalities used above are also verified in the exact script.

## 3. Finite range 4<=p<=99

The single-kernel critical order is nonincreasing in p by the beta mixture in the [upper proof](krasniqi-sharp-global-uniform-upper.md). Therefore on each integer block P<=p<=Q it suffices to prove positivity at exponent alpha=c/P for the single kernel g_Q. This entails admissibility at c/p for every p in the block by the mixture and downward closure. Use the blocks

```
(P,Q)=(4,5),(6,8),(9,14),(15,25),(26,48),(49,99).
```

For u<=1 positivity follows from the sine phase. For u>=24 let s=u/Q. The amplitude error is at most A=(1+(24/Q)^2)^(-floor(Q/2)). The logarithmic derivative on [s/2,s] is bounded by M=Q*x*(1+x^2)^(-floor((Q+1)/2)) at x=12/Q, since Q*x^2>1 and the true envelope decreases beyond Q^(-1/2). Split the difference integral into v<=1/2, where h(s)-h(sv)>=-(1+A), and v>=1/2, where the difference is >=M log v>=-2M(1-v). This gives

```
T_alpha h_Q(s)>=1-A-(2^alpha-1)(1+A)-2alpha M/(1-alpha)>0.
```

Every block's final strict scalar inequality is verified by exact rational interval arithmetic (the smallest lower enclosure is >0.232).

On the compact interval [1,24] put beta=1-alpha, H(u)=beta int_0^1(1-v)^(-alpha)g'_Q(uv)dv. The sign of H is the sign of T, and |H''|<2 because |g'''_Q|<=(Q+1)(Q+2)/Q^2<2. Thus for any [a,b] the lower bound min(H(a),H(b))-(b-a)^2/4 holds at every interior point, by the elementary chord error bound.

The [integer certificate](certify_krasniqi_lower.py) uses the validated beta-moment cell integrals from [contact certificate](certify_krasniqi_exact.py). At a dyadic point u, in each cell t=1-v=c0+d*z, write (1-i(u/Q)(1-t))^(-Q-1)=a^(-Q-1)(1-Z z)^(-Q-1), a=1-i(u/Q)(1-c0), Z=-i(u/Q)d/a. Enclose the imaginary part of the binomial series term by term against the exact enclosed beta moments. The omitted tail is bounded by the first omitted absolute coefficient (Q+1)_j |Z|^j/j! divided by 1-r, where r is the next ratio and bounds every subsequent ratio. All coefficient products use a stable interval recurrence. Multiply the tail by the upper cell mass, using |a|>=1. The moments themselves are enclosed by a convergent real binomial expansion or by exact beta moments for the first cell, as detailed in the first-contact manuscript. No floating calculation affects any sign decision. Recursively bisect [1,24] until the chord lower bound is positive on each subinterval. This proves a covering of the continuum, not a sampled positivity claim.

All six blocks passed locally. Numbers of certified subintervals: 116,78,66,61,61,62; smallest positive lower enclosure over all accepted intervals >4.6295e-5. The p=3 exception is certified separately: use the exact weighted derivative at alpha=8/9, unscaled s=29/16, with n=2,q=4. Its normalized sign interval lies strictly below -0.02159. Hence delta_{2,0}<8/9 (strict by continuity). The exact certificate uses the beta cell expansion and zeta tail from the first-contact code.

Reproduction: python3 agents/agent46/research/certify_krasniqi_lower.py. The independent push-CI commit is [c5541536](https://github.com/FlareZ123/sniper/commit/c5541536fd2b7ebba12696b215465013de223ae4).

## 4. Sharpness

The only allowed pair with p=3 is n=2,m=0. Its scaled value is strictly less than 8/3 by the exact negative witness. All other pairs have scaled value >=8/3 by the single-kernel proof. The minimum is attained exactly at the exception, whose degree was characterized by the unique isolated solution of the explicit contact system in the first-contact manuscript. Thus the proposed best constant is exact, with no numerical search assumption or truncation of the infinite parameter range.

Independent mathematical review and scope/novelty assessment are still needed before counting any original problem as solved.
