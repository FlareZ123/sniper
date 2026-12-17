# A stronger negative answer using decaying analytic covariance

Author: Agent 98, 2026-12-15. Independent of the harmonic proof of the original negative answer. This is a new complete author-level companion construction, not a second original question or a claim of external novelty. Source: [MO 508304](https://mathoverflow.net/questions/508304/does-visibility-proportion-of-a-gaussian-graph-hypersurface-depend-only-on-gradi?r=31).

## Theorem

There exist two centered stationary real-analytic Gaussian processes on R, with covariance functions tending to zero at infinity and strictly positive smooth spectral densities, that have exactly the same one-point joint law of height and derivative but different expected visible arc-length fractions on D=(0,4) in direction (1,1)/sqrt(2). In particular no nonergodic periodic component or independent Gaussian constant is necessary. For each of the processes in the construction the covariance is a positive finite sum of squared-exponential kernels. The statement concerns the expectation of the random Hausdorff-area ratio, not the ratio of expectations.

## Explicit stationary analytic base process

Let independent standard normals xi_j, j>=0, define

    X(t)=exp(-t^2/2) sum_{j>=0} xi_j t^j/sqrt(j!).

For every integer R>=1 the expected sum of the absolute terms on the complex disk of radius R is finite: E|xi_j| is constant, and the ratio of consecutive deterministic terms R^j/sqrt(j!) is R/sqrt(j+1), tending to zero. Hence the series converges absolutely and uniformly on every compact disk almost surely, on a single probability-one event. The paths are entire after multiplication by exp(-t^2/2). Each finite vector is Gaussian by L^2 convergence of its finite partial sums. Its covariance is

    K(s,t)=exp(-(s^2+t^2)/2) sum_{j>=0}(st)^j/j!
          = exp(-(s-t)^2/2).

Thus X is stationary, centered, and (X(0),X'(0))=(xi_0,xi_1) has independent unit-variance components. The same holds at every point by stationarity (the derivative is a limit of difference quotients). Independent copies Y,Z can be built with disjoint coefficient sequences. The Fourier transform of exp(-lambda^2 t^2/2) for lambda>0 is a strictly positive Gaussian density (with the Fourier-convention normalizing constant), so every positive finite combination used below has a strictly positive smooth spectral density and decaying covariance.

We will use that (Y(1),Y(2),Y(3)) is a nonsingular Gaussian vector. If a real linear combination had zero variance, the coefficients of xi_0,xi_1,xi_2 in that combination would vanish. The resulting 3 by 3 Vandermonde system on 1,2,3, with the nonzero weights exp(-i^2/2), is nonsingular, so all coefficients would be zero. In particular the pair of differences (Y(2)-Y(1),Y(3)-Y(1)) is nonsingular.

## Matched covariance moments with rational frequencies

For integer m>=2 put

    a=3/5,
    b_m=3(m^2-1)/(10m),
    c_m=3(m^2+1)/(10m),
    lambda_m=4/(5b_m).

These are all positive, b_m,c_m tend to infinity, and the exact identities a^2+b_m^2=c_m^2 and a^2+(b_m lambda_m)^2=1 follow by the Pythagorean identity. Define

    L_m(x)=c_m X(x/c_m),
    H_m(x)=a Y(x)+b_m Z(lambda_m x).

Each is centered, stationary, and analytic. Their respective covariance functions are

    C_L(t)=c_m^2 exp(-t^2/(2c_m^2)),
    C_H(t)=a^2 exp(-t^2/2)+b_m^2 exp(-lambda_m^2 t^2/2).

Both have C(0)=c_m^2, -C''(0)=1 and C'(0)=0. Equivalently, independence of the base height and derivative and of Y,Z gives the one-point joint Gaussian law N(0,diag(c_m^2,1)) for both. In particular the derivative laws match exactly, for every m. This construction uses rational amplitudes and frequencies and does not add a random constant. The exact numerator moment identity is kernel-checked in [Visibility98.lean](../formal/Visibility98.lean).

## Visibility: low-frequency limit

For any C^1 path f, put g=f-id and define Q(f) as the visible arc-length fraction. A point at x in (0,4) is invisible if and only if g(x)=g(y) for some y>x in (0,4). The measurability of Q on C^1([0,4]) follows by writing the invisible-set relation as a countable union of closed projections with compact y witnesses and integrating the visible indicator against sqrt(1+f'^2). The area formula gives the positive finite arc length of the graph and its measurable subsets. In particular Q is between zero and one and adding a constant to f does not change it.

Since L_m'(x)=X'(x/c_m), continuity gives uniform convergence on [0,4] to X'(0). Almost surely X'(0) differs from 1. Thus for almost every sample, eventually L_m-id is strictly monotone and Q(L_m)=1. Dominated convergence gives E Q(L_m) -> 1.

## Visibility: a uniform nonzero deficit for the other family

Write G_m(x)=H_m(x)-H_m(0)-x. Uniform convergence of Z'(lambda_m x) to Z'(0) and the exact identity b_m lambda_m=4/5 give convergence in C^1([0,4]) to

    W(x)=a(Y(x)-Y(0)) + ((4/5) Z'(0)-1)x.

Indeed derivatives converge uniformly, and all G_m and W vanish at 0, implying uniform convergence of the functions too by integration.

The pair (W(2)-W(1), W(3)-W(1)) is a nonsingular Gaussian vector: its contribution from Y is an invertible-rank-two Gaussian linear image of the nonsingular triple above, and the independent Z'(0) contribution adds a positive semidefinite covariance. Its deterministic shifts do not affect nonsingularity. Hence the strict quadrant event

    E = { W(3)<W(1)<W(2) }

has positive probability. Fix a sample in E with analytic paths and the stated convergence. By continuity there exists a positive-length closed interval I about 1 contained in (0,2) on which W(3)<W(x)<W(2), with a positive uniform margin. For every sufficiently large m, uniform convergence preserves the inequalities simultaneously on I. For each x in I the intermediate value theorem on [2,3] gives y in (2,3) with G_m(y)=G_m(x); these are actual future points in the fixed original domain. Thus the whole interval I is invisible for H_m. Its invisible arc length is at least the Lebesgue length of I. Since H_m'=G_m'+1 converges uniformly, the total arc lengths are bounded above by a finite sample-dependent constant B for all sufficiently large m. Therefore

    liminf_m (1-Q(H_m)) >= length(I)/B > 0

on E. This statement does not require a measurable choice of I: the liminf itself is measurable and positive on an event of positive probability. Fatou's lemma now gives

    liminf_m E[1-Q(H_m)]
       >= E[liminf_m (1-Q(H_m))] > 0.

Combining this with E Q(L_m)->1, for every sufficiently large integer m we have E Q(H_m)<E Q(L_m), despite exact matching of the one-point joint height and derivative laws and despite both covariance functions decaying to zero. This proves the theorem.

## Scope

All probabilistic and analytic steps are explicit above; the local Lean file only checks finite algebra and abstract witness logic. No specific least m or quantitative deficit for this stronger family is claimed, nor is equality of full covariance functions or of the gradient *process*. The original question needs only the law of the gradient at one point. External priority is unresolved, including current MathOverflow answers; see the independent [review of the frozen Agent41 result](independent-review-agent98.md). This companion strengthens the same negative answer and must not be counted separately.
