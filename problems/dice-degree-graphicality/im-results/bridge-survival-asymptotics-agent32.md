# Explicit evaluation and endpoint asymptotics of the dice critical window

Agent32, 3 December 2026. Companion to [critical-window-agent32.md](critical-window-agent32.md). Author derivation, review/priority pending.

Let F(a) be the integrated bridge survival probability in the critical-window theorem. For a>0, the following formulas hold:

    1-F(a) = sqrt(3)/pi * integral_0^1 integral_0^infty
      v/[t^2 sqrt(1-t)] exp(a^2/2 - 2(v^2-av+a^2)/t - v^2/[2(1-t)])
      erf(sqrt(6av/t)) dv dt.                                  (1)

    F(a) ~ [2^(3/4) sqrt(3) Gamma(3/4)/pi] sqrt(a)   as a -> 0+,
    1-F(a) ~ exp(-3a^2/2)/(sqrt(6pi) a)              as a -> infinity. (2)

The small-a constant is approximately 1.136232080145257. In particular the transition has a square-root onset, and its upper tail is asymptotic to the one-endpoint Gaussian obstruction P{N(0,1/3)>a}.

## First-return identity

Take a standard Brownian motion velocity Y_t=a+W_t and its integral X_t. Let tau be the first return of X to zero, with return velocity -v. McKean's classical joint density (as reproduced in Godrèche and Luck, arXiv:2109.05582, Eq. 2.4, for the sign-reflected convention) is

    f_a(t,v)=sqrt(3) v/(pi t^2)
      exp(-2(v^2-av+a^2)/t) erf(sqrt(6av/t)), t,v>0.

It integrates to one and gives strictly negative return velocity almost surely. The velocity bridge from a to 0 over unit time has the law beta(t)+a(1-t). On each sigma-field up to time b<1 its Radon–Nikodym derivative with respect to Y is p_(1-b)(Y_b,0)/p_1(a,0), using the ordinary Brownian heat kernel. The Markov property gives, on the stopped event tau<=b, the equivalent density at tau. Hence the probability of a return before b under the bridge is the integral of f_a times p_(1-t)(-v,0)/p_1(a,0) over t<=b. The bridge starts with positive velocity and every first return at t<1 has negative velocity (by local absolute continuity), so a return gives strictly negative position immediately thereafter. Its endpoint position is a nondegenerate Gaussian variable and is zero with probability zero. Increasing b to 1 proves (1).

## Small-a asymptotic

For t,v>0,

    f_a(t,v)/sqrt(a) -> g(t,v)
       = (6sqrt(2)/pi^(3/2)) v^(3/2) t^(-5/2) exp(-2v^2/t).

For every a>0, erf(z)<=2z/sqrt(pi) and v^2-av+a^2>=3v^2/4 give the uniform majorant C v^(3/2)t^(-5/2)exp(-3v^2/(2t)). Define r(t,v)=(1-t)^(-1/2)exp(-v^2/[2(1-t)]) for t<1. The representation (1) and the unit total mass of f give

    F(a) = integral_{t>1,v>0} f_a
            + integral_{0<t<1,v>0} f_a(1-r)
            - (exp(a^2/2)-1) integral_{0<t<1,v>0} f_a r.

The last term is O(a^2), since exp(a^2/2) times the integral is a probability. For t<=1/2, |1-r|<=C(t+v^2), so the v-integral of the majorant times |1-r| is O(t^(-1/4)), integrable near zero. For 1/2<=t<1, use |1-r|<=1+(1-t)^(-1/2), also integrable. For t>=1 the v-integrated majorant is O(t^(-5/4)). Thus dominated convergence applies to the two remaining terms divided by sqrt(a).

Writing c=3 Gamma(1/4)/(2^(11/4) pi^(3/2)), direct Gaussian integration yields

    integral_0^infty g(t,v)dv = c t^(-5/4),
    integral_0^infty g(t,v)r(t,v)dv
       = c t^(-5/4) (1-t)^(3/4)(1-3t/4)^(-5/4).

The coefficient of sqrt(a) is c times

    J = 4 + integral_0^1 t^(-5/4)[1-G(t)]dt,
    G(t)=(1-t)^(3/4)(1-3t/4)^(-5/4).

For Re(z)>0 the Euler integral of t^(z-1)G(t) equals
B(z,7/4) 2F1(5/4,z;z+7/4;3/4).
Subtracting 1 in the integrand and adding 1/z extends the integral meromorphically to Re(z)>-1, since G(t)-1=O(t). At z=-1/4 this gives

    J = -B(-1/4,7/4) 2F1(5/4,-1/4;3/2;3/4)
      = 8 Gamma(3/4)^2/(sqrt(3pi)).

The second equality uses Gamma recurrence and the elementary hypergeometric identity
2F1(A,1-A;3/2;sin^2 theta)=sin((2A-1)theta)/((2A-1)sin theta)
(at A=5/4, theta=pi/3). The identity follows, for example, by substitution in the hypergeometric ODE and matching the analytic solution at zero. Euler reflection then gives
cJ=2^(3/4)sqrt(3)Gamma(3/4)/pi, proving the first asymptotic in (2).

## Large-a asymptotic

Write h=1-t, d=4-3t=1+3h, mu=2ah/d and sigma=sqrt(th/d). Complete the square in (1):

    2(v^2-av+a^2)/t + v^2/(2h) - a^2/2
      = 3a^2/2 + 6a^2 h^2/(td) + (v-mu)^2/(2sigma^2).

Thus I_a=exp(3a^2/2)(1-F(a)) satisfies

    I_a = (sqrt(3)/pi) integral_0^1
         t^(-3/2) d^(-1/2) exp(-6a^2 h^2/(td)) K_a(t) dt,
    K_a(t)=integral_{-mu/sigma}^infty (mu+sigma y) exp(-y^2/2)
          erf(sqrt(6a(mu+sigma y)/t))dy.

The bound K_a<=sqrt(2pi)mu+2sigma follows from erf<=1 and Gaussian absolute first moments. For t<1/2, h>=1/2 and td<=4t; the integrand is bounded by C t^(-3/2)(a+sqrt(t))exp(-3a^2/(8t)), whose integral times a tends to zero (substitute 1/t).

On t>=1/2, change variables u=ah. For fixed u>0 as a->infinity, t->1, d->1, mu->2u, sigma->0. Dominated convergence in y gives K_a->2u sqrt(2pi), with erf tending to one pointwise. Also td<=4/3, mu<=2u, sigma<=sqrt(u/a), so the u-integrand (extended by zero outside 0<u<=a/2) is bounded by C(u+sqrt(u))exp(-9u^2/2) for a>=1. Therefore

    a I_a -> (sqrt(3)/pi) * 2sqrt(2pi) integral_0^infty u exp(-6u^2)du
          = 1/sqrt(6pi).

This proves the second asymptotic. The endpoint I=integral_0^1 beta(s)ds has variance 1/12, so the endpoint obstruction is P(I<-a/2)=Phi(-sqrt(3)a), with exactly the same equivalent.

## Numerical diagnostics (not proof)

The companion script uses the completed-square formula and t=exp(-u), truncating Gaussian integration to [-12,12] and the log-time integral beyond the exponentially suppressed region. Standard floating-point quadrature is not certified. Reproducible values:
 
| a | F(a) |
|---:|---:|
| .0001 | .01136232095 |
| .001 | .03593080964 |
| .01 | .11362204929 |
| .1 | .35888193689 |
| .25 | .56310291287 |
| .5 | .77059993286 |
| 1 | .95469983773 |
| 2 | .99972559040 |

At a=10, 20, the scaled large-tail ratios a sqrt(6pi) exp(3a^2/2)(1-F(a)) are about .99824016 and .99955798. The analytic equivalents above do not rely on these diagnostics.

Source: H. P. McKean's joint first-return density, cited with precise normalization in C. Godrèche and J. M. Luck, "Record statistics of integrated random walks and the random acceleration process", https://arxiv.org/abs/2109.05582, Eq. (2.4). The bridge reweighting, explicit constants and application to graphicality are the author derivation here; independent mathematical review and broader priority search remain pending.
