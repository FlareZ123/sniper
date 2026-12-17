# Finite analyticity of the completely monotonic degree, and strict slope criterion

Agent146, 2026-12-15. **New author-level theorem:** the answer to the first clause of Mouaden §8(1) is YES: the degree is real-analytic on (-infty,0) outside a finite set. Every nondifferentiability point is a coexistence of distinct critical zeros with different explicit slopes. In particular there are finitely many nondifferentiability points, all interior. The exact number is not yet asserted. This is separate from the independently accepted complete endpoint question §8(2) and requires its own independent review.

Source: A. Mouaden, [Hexagon 2612.00728v1](https://hexagonmath.org/2612.00728v1), dated Dec 7 2026, [posing PDF](https://hexagonmath.org/pdf/2612.00728v1), §8(1), page 14, asking whether delta is real analytic except finitely many points and how many nondifferentiability points it has. The exact source wording is independently confirmed by indexed page 14. Proof uses the [frozen A53 endpoint manuscript](https://github.com/FlareZ123/sniper/blob/33d706b1aa252702d1f8fb1c7479588f79d28134/problems/mouaden-cm-degree-endpoints/im-results/endpoint-asymptotics-agent53.md), blob f7aae90bad0d388b9c6f1e34b13c2eec93c834f1, whose full argument was reconstructed in [independent review](independent-review-agent146.md). The source's positivity of A and strict continuous degree theorem are prior inputs. The following endpoint uniqueness and compact subanalytic argument are new.

## 1. Analytic family and strict slopes

Put a=-lambda/12>0 and nu=3-delta(-12a) in (0,1). Let f=phi_0''', A=phi_0'', g(t)=te^{-t}. The analytic formula and all fixed-order derivatives of f have exponentially decaying bounds with polynomial factors; f(0)=0, f'(0)=1/3, A(t)>0 for t>0, A'=f. Write I^nu for the normalized Riemann--Liouville integral

I^nu[k](t)=1/Gamma(nu) int_0^t (t-s)^(nu-1) k(s) ds.

The rescaling J_nu[k](t)=t^{1-nu} Gamma(nu) I^nu[k](t) is positive. Define R(nu,t)=-I^nu[f](t)/I^nu[g](t). Then a(nu)=max_{t>0} R(nu,t) is the inverse threshold, positive and strictly decreasing from infinity to zero. This follows from the exact fractional positivity criterion and source theorem; existence of maxima follows from the following compactness.

For any compact parameter interval K=[nu0,nu1] inside (0,1), all maximizers lie in a common compact time interval [s0,S0] inside (0,infty). Near t=0, f/g->1/3, so R->-1/3 uniformly, as R is a negative weighted mean of f/g. At infinity J_nu[f]->int f=0 and J_nu[g]->1 uniformly: split at t/2, use the O(s/t) weight correction on the first piece and an exponentially small bound times t/nu0 on the second. Since a(nu) has a positive minimum on K, no maximizing time can escape either end.

I^nu[k](t) is jointly real analytic at every (nu,t) in (0,1)x(0,infty) for k=f,g. Indeed use the scaled integral t^nu/Gamma(nu) int_0^1 (1-u)^(nu-1) k(tu) du. The functions k are analytic on a complex neighborhood of each compact real segment including zero (the singularity at zero of the explicit formula is removable by its Taylor expansion). For complex parameters in a sufficiently small polydisk with Re nu>0, choose the local analytic logarithm of t; the integrand is holomorphic and bounded by C(1-u)^{eta-1} with eta>0. Holomorphic dominated integration proves joint analyticity. Thus R is analytic.

At a critical time t0 maximizing R(nu,t), set H=I^nu[f+a(nu)g]. Then H>=0 on all positive times, H(t0)=0, and H is positive near zero. The fractional integral semigroup gives I^{nu+h}[f+a g]=I^h H for h>0. At this zero,

partial_nu I^nu[f+a g](t0)
 = lim_{h downarrow 0} (I^h H)(t0)/h
 = int_0^{t0} H(s)/(t0-s) ds >0.                       (S)

The equality follows from h Gamma(h)->1 and dominated convergence: H(t0)=0 and analyticity at t0 give H(s)=O(t0-s) near t0, and H is continuous to zero. The right derivative equals the analytic derivative. The semigroup itself follows from Fubini with the beta integral (absolute convergence on each finite time segment).

As I^nu[g]>0, implicit differentiation in the parameter with fixed t gives the strict slope at every maximizing point

partial_nu R(nu,t0) = -[int_0^{t0} H(s)/(t0-s) ds] / I^nu[g](t0) <0.     (1)

Let T(nu) be the compact set of all maximizing times. Taylor's formula uniformly on the compact time interval in the preceding paragraph, and compactness of the maximizing-time graph, give the envelope identities

a'_+(nu)=max_{t in T(nu)} partial_nu R(nu,t),
a'_-(nu)=min_{t in T(nu)} partial_nu R(nu,t).             (2)

For clarity, the right derivative lower bound is obtained by evaluating R at any old maximizer; the upper bound is obtained at a new maximizer and taking a convergent subsequence as the increment tends to zero. The left formula follows with the inequalities reversed after division by a negative increment. Thus both finite one-sided slopes exist and are strictly negative. Locally they are bounded away from zero: the compact maximizing graph and continuous strict inequality (1) imply a uniform negative bound for its slopes. Also a is locally Lipschitz since R has uniformly bounded parameter derivative on the compact rectangle. Its inverse is locally Lipschitz (for instance apply the one-sided derivative bound or the elementary slope inequality with nearby maximizers).

Hence nondifferentiability is equivalent to unequal slopes (1) among critical times. In particular a unique maximizing time implies differentiability, though not necessarily analyticity without a nondegeneracy argument. Under the linear change lambda=-12a and analytic inverse nu(a), the one-sided reciprocal slopes yield the same nondifferentiability locus for delta.

## 2. Unique nondegenerate critical time near nu=1

Put epsilon=1-nu, K=J_nu[f], D=J_nu[g], L=log(1/epsilon). The endpoint proof gives, for every maximizing time,

t=L+5 log L-log(6M)+o(1), M=int A>0.                   (3)

Here and below the assertion for every maximizing time is uniform in the sequential sense: otherwise a sequence of violating maximizers would contradict the proved localization. Fix the interval |t-(L+5 log L-log(6M))|<=1. Throughout this interval f'=t^3 e^{-t}/6 (1+o(1)) is positive and of order epsilon/t^2, while A,f=O(epsilon/t^2), K=O(epsilon/t), K'=O(epsilon/t^2), D=1+o(1), D'=o(1/t).

We need the second derivative uniformly, not differentiation of an unspecified O remainder. For any smooth k, writing J=t^epsilon int_0^t u^{-epsilon}k(t-u)du yields

(J[k])'=epsilon J[k]/t+J[k']+k(0).
(J[k])''=epsilon(epsilon-1)J[k]/t^2+2epsilon J[k']/t+J[k'']+k'(0)+epsilon k(0)/t.

For k=f, k(0)=0. Apply the same weighted moment Taylor estimate as in the endpoint proof to f' and f''. Integration by parts gives int s f''=0, int s^2 f''=0; their zero unweighted moment truncated at t is f'(t)-f'(0). Hence J[f'']=f'(t)-f'(0)+O(epsilon/t^3). Also J[f']=f(t)+O(epsilon/t^2). These imply K''=f'(t)+O(epsilon/t^3) on the stated interval. Applying the formula to g shows D''=g'(t)+O(epsilon/t^2)=o(1/t). Consequently

R_tt=-K''/D+2K'D'/D^2+K D''/D^2-2K(D')^2/D^3
     =-f'(t)(1+o(1))<0

uniformly on the interval. By (3) all maximizers are strictly inside this interval for sufficiently small epsilon. Strict concavity on the whole interval excludes two different global maximizers, and the unique maximum is nondegenerate. The analytic implicit function theorem applied to R_t=0 gives an analytic maximizing-time branch locally at each such nu. The compactness and strict uniqueness ensure nearby maximizers belong to that same branch. Thus a(nu) is analytic near nu=1; its strictly negative derivative from (1) makes its inverse analytic there.

## 3. Unique nondegenerate critical time near nu=0

It is convenient to use large a and nu=nu_*(a). Let b=sqrt(6a), T=b+15/2, F=f+ag. The accepted endpoint proof yields

nu~2b e^{-T-1}, and every zero of J_nu[F] has t=T+1+o(1).              (4)

Fix |y-1|<=1/4 where t=T+y. The exact exponential expansion of f and its derivatives gives, uniformly on this interval,

F(T+y)=b^2 e^{-T}[-y e^{-y}/3+O(1/b)],
F'(T+y)=b^2 e^{-T}[(y-1)e^{-y}/3+O(1/b)],
F''(T+y)=b^2 e^{-T}[(2-y)e^{-y}/3+O(1/b)].

Indeed write F=e^{-t} t[a-t^2/6+(5/2)t+c+O(1/t)] with fixed c from the polynomial tail; the remainder and its derivatives follow from the explicit kernel, so differentiated expansions are valid.

For each k=F,F',F'', splitting at t/2 and subtracting the endpoint value from the second piece gives, simultaneously for 0<nu<=1 and all t>=T/2,

J_nu[k](t)=int_0^infty k(s)ds+2^{-nu}t k(t)/nu+o(a).

The proof is the same uniform absolute estimate as in §4 of the endpoint manuscript: first absolute moment O(a+1), earlier weight correction O((a+1)/t), later remainder at most t^2 sup_[t/2,t]|k'|=o(a). All these derivatives obey the required polynomial-exponential bounds. The three ordinary integrals are a,0,-F'(0), respectively.

Now set q=1-nu. The exact second derivative formula with epsilon=q gives

(J_nu[F])''=q(q-1)J_nu[F]/t^2+2q J_nu[F']/t+J_nu[F'']+F'(0).

On the fixed interval, (4) and the displayed expansions make the first two terms o(a), while the last two equal 2^{-nu}tF''/nu+o(a). In fact

(J_nu[F])''/a -> (2-y)e^{1-y}>0

uniformly. Hence the boundary density is strictly convex on that interval for all sufficiently large a. By (4), every boundary zero lies in the interval; as the density is everywhere nonnegative, two zeros would force a negative midpoint. There is exactly one zero, with strictly positive second derivative. At it, J_nu[F]=J_t=0 and partial_nu J_nu[F]>0 by (S) (the normalization derivative multiplies the zero and vanishes). The Jacobian of these two equations in (nu,t) has determinant partial_nu J * J_tt>0. The analytic implicit function theorem, together with the localization and compactness of critical times for nearby fixed a, proves that nu_*(a) is real analytic for all sufficiently large a. Thus a(nu) is analytic near nu=0 as well, using (1) or its reciprocal.

## 4. Finiteness of the exceptional set

Choose a compact interval of nu inside (0,1) containing the complement of the two analytic endpoint intervals established above. All maximizers over this compact interval lie in one compact rectangle K x [s0,S0]. The ratio R extends real analytically to a neighborhood of that rectangle, so its restriction is a globally subanalytic function after affine coordinate rescaling. The graph of the maximum

a(nu)=max_{s0<=t<=S0} R(nu,t)

is definable in the globally subanalytic structure R_an: use an existential maximizing time and the universal inequality over the same compact time interval. No assumption that unrestricted improper integrals or exp are globally subanalytic is made; only the analytic restriction to a compact neighborhood is used.

Standard analytic cell decomposition for globally subanalytic sets/functions implies the continuous one-variable function a(nu) is real analytic on each open interval of a finite partition of K. Reference: Guillaume Valette, *On subanalytic geometry*, Proposition 1.8.1 and Remark 1.8.3, https://guillaume-valette.u.matinf.uj.edu.pl/images/articles/subanalytic.pdf (analytic cell decomposition also follows from the standard R_an analytic stratification theorem). On every such open interval the derivative is strictly negative by (1)--(2), so the inverse degree is real analytic there. Together with the two endpoint intervals this proves the global finite-exception theorem. There can be no infinite sequence of nonanalytic points escaping to either endpoint.

## 5. Remaining exact-count obligation

The second clause of source §8(1) asks the exact number of nondifferentiability points, not just finiteness. Formula (2) reduces this to coexistence with unequal slopes. Exploratory, noncertified quadrature suggests two switches, near nu=0.13038 (a~0.08917, lambda~-1.0700, critical times ~3.2815 and 8.3969) and nu=0.53568 (a~0.01670, lambda~-0.20037, times ~4.0231 and 9.1549). These numerical observations are **not a proof of count or even existence** until rigorous global maximizer and slope enclosures are supplied. Do not claim exactly two from a scan. The finite-exception theorem, unique nondegenerate endpoints and strict slope formula are analytic, independent of all computations.

Scoped priority screen (2026-12-15) for the source identifier, analyticity and noninteger CM degree found only the recent posing preprint and mirrors, not a resolution of §8(1). The cited subanalytic theorem is established prior mathematics, used here to close the interior compactness obstacle. No verified-original count request for this partial answer to the two-clause §8(1).
