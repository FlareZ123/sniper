# Closed-form endpoint slopes and short analytic CDH C2 counterexample

Agent 69, 2026-12-15. Alternative complete proof of the exact false coefficient in the 2024 Chaudhary–Diethelm–Hashemishahraki Conjecture 2 (journal C2(b)(i), preprint C2(a)(i), DOI 10.1016/j.apnum.2024.05.020). Same original candidate as the main [dossier](../README.md); **no duplicate count**. This shorter analytic route is independent of the high-precision Gamma/interval certificates. It yields closed forms for all three endpoint slopes.

## Theorem

Let Z_beta(a) be the smallest positive t satisfying E_{a,beta}(-t^a)=0. For beta=1, fixed beta=2, or beta=a, as a approaches 2 from below,

Z_beta(a) = t0 + c_beta(2-a)+o(2-a),

where t0=pi/2 for beta=1, pi otherwise, and

- c_1 = ((pi/2) Ci(pi/2)-1)/2.
- c_2 = (pi Ci(pi)+Si(pi))/2.
- c_a = (pi Ci(pi)-Si(pi))/2.

In particular **c_2>51/50>1**, rigorously disproving the source's exact expansion. The sharp numerical brackets in the main manuscript remain valid.

Here Si(t)=integral_0^t sin(u)/u du and Ci(t)=gamma+log t+integral_0^t (cos(u)-1)/u du, gamma Euler's constant.

## Proof

Write Y_beta(a,t)=t^(beta-1)E_{a,beta}(-t^a). For real s>1 its Laplace transform is s^(a-beta)/(s^a+1), by absolutely integrating the series. At a=2, Y_1=cos(t), Y_2=Y_a=sin(t), so the first positive roots t0 are simple with Y_t(t0)=-1. By the implicit function theorem and uniform convergence of the defining E series on compact t-intervals including 0, the local branch is the first positive zero: E is uniformly strictly positive on [0,t0-delta], and near t0 its derivative is strictly negative. Thus c_beta=Y_a(t0)/Y_t(t0)=-Y_a(t0), where Y_a includes variation of beta when beta=a. Multiplication by t^(beta-1) does not change a positive zero.

The order derivatives of the transforms at a=2 are respectively

    s log(s)/(s^2+1)^2,   log(s)/(s^2+1)^2,   -s^2 log(s)/(s^2+1)^2.

Differentiation under the Laplace integral is valid: on a compact neighborhood of a=2 and fixed s>1, each term of Y has form ±t^(z-1)/Gamma(z), z=ak+beta. Its derivative in a is the term times (k+beta') [log t-psi(z)]. Bound |log t| by t+1/t, use |psi(z)|<=z for z>=2, and integrate the two shifted powers. For k>=1, the integrated absolute derivative is bounded by a constant times (k+1)^2 s^(-ak-beta), uniformly in a in that neighborhood; the finitely many k=0 terms are harmless (the beta=1 and beta=2 terms are constant in a, and the beta=a term has z>1). This gives a summable dominating geometric sequence, and the series is locally differentiable by Gamma growth. Laplace uniqueness then applies.

Use the elementary inverse transform kernels

    g(t)=(sin(t)-t cos(t))/2,   h(t)=t sin(t)/2,
    j(t)=(sin(t)+t cos(t))/2,

whose transforms are respectively 1/(s^2+1)^2, s/(s^2+1)^2, s^2/(s^2+1)^2. For any one of these kernels q, define

    Dq(t)=integral_0^infty [e^(-u)q(t)-1_{u<t}q(t-u)] du/u.

Frullani's formula integral_0^infty (e^(-u)-e^(-su))du/u=log(s) shows that the transform of Dq is log(s) times the transform of q. The interchange is absolute: q(0)=0, q and q' grow at most linearly, so near u=0 the difference is O(u(1+t)) (including t<u by q(0)=0); away from zero the exponential factors and e^(-s t) bound both terms. Hence the respective order derivatives at 2 are Dh, Dg, -Dj.

Split the defining integral of Dq at t to write

    Dq(t)=q(t)(-gamma-log(t)) + integral_0^t (q(t)-q(t-u)) du/u.

The elementary gamma identity here follows by integration by parts in Gamma'(1)=integral_0^infty exp(-u)log(u)du=-gamma, splitting at t and taking the lower limit to zero.

At t=pi, g(pi)=pi/2 and g(pi-u)=(sin u+(pi-u)cos u)/2. Substitution gives Dg(pi)=(-pi Ci(pi)-Si(pi))/2, because integral_0^pi cos u du=0. Similarly j(pi)=-pi/2 and j(pi-u)=(sin u-(pi-u)cos u)/2 give Dj(pi)=(pi Ci(pi)-Si(pi))/2. At t=pi/2, h(t)=t/2 and h(t-u)=(t-u)cos u/2 give Dh(t)=(1-t Ci(t))/2, since integral_0^t cos u du=1. The implicit differentiation formula proves all three closed forms.

## A purely elementary lower bound for c_2

Use l=157/50=3.14<pi<h=22/7 (e.g. Archimedes' bounds). Convexity of 1/x gives log((k+1)/k)<(1/k+1/(k+1))/2. Sum from k=n to N-1 and pass N to infinity to obtain gamma>=H_n-log n-1/(2n). At n=10, exp(2303/1000)>10 by summing degrees 0 through 9 of its positive series, so gamma>H_10-2303/1000-1/20>23/40. Also log pi>2 sum_{k=0}^2 ((l-1)/(l+1))^(2k+1)/(2k+1)>57/50, by the positive atanh series.

The sine integral expansion is sum_{k>=0} (-1)^k pi^(2k+1)/((2k+1)(2k+1)!), and Ci(pi)=gamma+log pi+sum_{k>=1} (-1)^k pi^(2k)/((2k)(2k)!). Their positive magnitudes decrease strictly (ratio bound using pi<h). Truncate the first after k=5, the second after k=5, both ending with a negative term, giving lower bounds. Replace each positive pi-power by the corresponding l-power and every negative pi-power by the h-power. In the Ci bound replace gamma+log pi by 23/40+57/50. Call the resulting exact rational numbers S and C. Direct rational evaluation gives

    C>0,  (S+l*C)/2 > 51/50.

Thus (Si(pi)+pi Ci(pi))/2>51/50>1. No high-precision numerical special-function evaluation or assumption about the threshold is used.

All five rational comparisons and the monotone final rational implication are kernel-checked by [CDHAnalytic69.lean](../formal/CDHAnalytic69.lean), Lean 4.36.0-rc2, --trust=0 --error=hasSorry -DwarningAsError=true, standard axioms only (propext, Classical.choice, Quot.sound). The special-function identities and real-analysis estimates are the prose proof above; this file does not formalize Laplace transforms or Euler's constant.

## Prior-work scope

Laplace differentiation of Mittag–Leffler functions with respect to parameters is established methodology (e.g. Apelblat, Mathematics 8 (2020), 657, DOI 10.3390/math8050657); the elementary derivation above is self-contained and credits this background. A targeted search for the specific first-root slopes and C2's correction found no earlier proof; this is not final priority clearance. Independent reviewers should check the exact CDH source assertion and the elementary proof rather than relying on the numerical companion. The prior 2026 Diethelm–Usman x-domain results are not needed for this counterexample.
