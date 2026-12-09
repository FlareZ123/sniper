# Logarithmic collapse of the removable Gaussian exponent at the pure-lattice boundary

Director, 2026-12-01. New analytic companion to [Agent 21's maximal Gaussian-removal theorem](mixed-positive-law-review-agent21.md) and the [analytic y-frontier](determinacy-frontier-director.md). Independent review and external priority pending. The theorem below gives a two-sided sharp ORDER of convergence at a singular parameter slice; it is not the original coefficientwise Sokal 6.5(b).

## 1. Statement

Let q>1, p=1/q, u=a/(q-1), v=b/(q-1), x>0 and b>0. Restrict to the critical slice W=x+u-v=0, so v=x+u and K=x/v lies in (0,1]. Write A=(u-y)/v, where y>=0, and let A tend to zero through physically allowed values of either sign. Set P_0=1 and P_n=x product_(i=1)^(n-1)(q^i x+y+[i]_q a+q^i[n-i]_q b).

For all sufficiently small |A|, P is Stieltjes. Let alpha_*(A) denote the largest alpha>=0 such that P_n/q^{alpha*n(n-1)/2} is Stieltjes. Put tau_*(A)=(2-alpha_*(A)) log q.

**Theorem.** alpha_*(0)=2. For all sufficiently small nonzero A, alpha_*(A)<2 and there is a constant c(p)>0, depending only on p, such that

    0<c(p) <= liminf_(A->0,A!=0) tau_*(A) log(1/|A|)
             <= limsup_(A->0,A!=0) tau_*(A) log(1/|A|) <= pi^2/2.

In particular 2-alpha_* = Theta(1/log(1/|A|)) at this boundary, on either admissible side. This rules out every positive-power approach to the exceptional exponent. The universal limsup constant is explicit; the proof gives a constructive, not optimized, positive liminf constant. No claim that these constants coincide. For u=0 the A>0 side is not physical; the A<0 conclusion still applies. The statement is uniform in K on (0,1] in the upper bound; the shifted lower witness cancels K exactly.

## 2. Reduction and upper bound by the Gaussian spectral gap

Direct factorization on W=0 gives, for n>=1,

    P_n/(v^n q^{n(n-1)}) = K (1-A p^n)^(n-1).

For tau>=0 define m_0(tau,A)=1 and

    m_n(tau,A)=K exp(tau n(n-1)/2)(1-A p^n)^(n-1), n>=1.

Multiplication by v^n does not affect the Stieltjes criterion. Thus m corresponds to removal exponent alpha=2-tau/log q. If tau<0 the positive nth roots tend to zero, contradicting m_n^(1/n)>=m_1>0 for a probability measure. At A=0,tau=0 the law is (1-K) delta_0 + K delta_1. For tau>=0, multiply this law by the lognormal T=exp(Z), Z normal with mean -tau/2 and variance tau. It has E[T^n]=exp(tau n(n-1)/2), including n=0.

For s=0,1, divide the Hankel m_(s+i+j)(tau,A) by sqrt(m_(s+2i)(tau,0)m_(s+2j)(tau,0)). At A=0 the resulting matrix is the entrywise product of a PSD correlation matrix (the two-point law) with G_ij=exp(-tau(i-j)^2/2). On the nonnegative-integer indices G>=g(tau) I, where

    g(tau)=sqrt(2 pi/tau) exp(-pi^2/(2 tau)).

Indeed extend a finitely supported vector by zero to the integer lattice, apply Parseval, and use the Poisson formula for the Fourier symbol sum_k exp(-tau k^2/2) exp(i k theta). On [-pi,pi] the zero term in its periodized Gaussian representation alone is at least g(tau). The Schur product theorem and the unit diagonal of the correlation matrix preserve this lower bound, first for finite sections.

For |A|<=1/2, uniformly over n>=1,

    |(1-A p^n)^(n-1)-1| <= C_p |A|,

by the mean value theorem and sup_n n p^n<infinity (or the binomial theorem and exp(|A| n p^n)). The n=0 ratio is one. The entries of the normalized A=0 matrix are bounded by G_ij since the correlation matrix has entries of absolute value <=1. Therefore the norm of the perturbation, by the row and column sum estimate, is at most

    C_p |A| sum_(k in Z) exp(-tau k^2/2)
      <= C_p |A| (1+sqrt(2 pi/tau)).

For any fixed C>pi^2/2, set tau=C/log(1/|A|). The ratio of this perturbation bound to g(tau) tends to zero as A->0, because it is O(|A|^{1-pi^2/(2C)}). Both Hankel matrices are then positive definite, so the Stieltjes existence criterion applies. This tau is less than 2 log q for sufficiently small A. Multiplying by the independent missing lognormal factor establishes raw Stieltjes positivity. The admissible tau set is closed (each finite Hankel is continuous) and upward closed (multiply by an independent lognormal); hence it has an attained minimum tau_*>=0. This proves limsup tau_* log(1/|A|)<=pi^2/2. Agent 21's general theorem gives determinacy at the minimum, but is not needed for this estimate.

## 3. Polynomial witnesses for a logarithmic lower bound

A fixed-degree test cannot give the correct scale. We instead choose a polynomial whose degree grows linearly with log(1/|A|).

Fix a sign of A. Choose a nonnegative integer D with D>p/(1-p) for A>0, and D=0 for A<0. Choose a sufficiently small fixed epsilon>0 as specified below. For tau->0 set k=floor(epsilon/tau), ell=D k, and

    f(t)=t^ell (1-t)^k.

With T=exp(Z) as above and X=pT, define B=E[T f(T)^2] and J=E[X^2 (f^2)'(X)]. Consider the once-shifted Hankel quadratic form of f, divided by K. Expanding (1-Ap^n)^(n-1) in A for n>=1 gives exactly

    Q=B-A J+E,

where the quadratic remainder E is bounded as follows. If f^2=sum_j a_j t^j, the sum of absolute coefficients is 4^k and the greatest shifted index n is N=2(D+1)k+1. Taylor's theorem, sup_n n p^n<infinity and |A|<=1/2 give

    |(1-Ap^n)^(n-1)-1+(n-1)A p^n| <= C_p A^2 n^2.

This includes n=1,2, for which the remainder vanishes. Hence

    |E| <= C_p A^2 N^2 4^k exp(tau N(N-1)/2).

If |A|=exp(-c/tau), this yields

    limsup_(tau->0) tau log |E| <= -2c+R,
    R=epsilon log 4 + 2(D+1)^2 epsilon^2.

We now give rigorous exponential bounds and a sign for B and J.

### Gaussian Laplace bounds

For fixed h>0 define

    F_h(z)=-z^2/2 + 2 epsilon [D log(h exp z)+log|1-h exp z|].

The value at z=-log h is understood as minus infinity. For X_h=h exp Z, the unnormalized positive weight X_h f(X_h)^2 times the Gaussian density is exactly

    h exp(z/2-tau/8)/sqrt(2 pi tau)
      * exp(F_(h,tau)(z)/tau),

where F_(h,tau) is F_h with epsilon replaced by tau floor(epsilon/tau). It follows that

    lim_(tau->0) tau log E[X_h f(X_h)^2]=max_z F_h(z).                 (1)

Here are details justifying the Laplace step, including the singularity. On each compact set away from z=-log h the functions converge uniformly. Near the singularity the logarithm tends to minus infinity uniformly after multiplication by tau k>=epsilon/2 for small tau; its neighborhood can be discarded at an arbitrarily negative exponential rate. The upper bound log|1-h exp z|<=log(1+h)+|z| gives a uniform envelope -z^2/2+C(1+|z|) for F_(h,tau), with a fixed C. Outside sufficiently large compact intervals the Gaussian quadratic dominates; the tail has arbitrarily negative exponential rate, even after multiplication by 1+|z|. On the remaining compact domain the integral upper bound is its length times its maximum exponential bound, with only subexponential prefactors. A small fixed neighborhood of a maximizing nonsingular point supplies the matching lower bound by continuity. The maximum exists by the same tail/singularity properties. These arguments also show that if F_h has a unique maximizer z_h, the probability measure obtained by normalizing the weight concentrates at z_h, and its mean z tends to z_h (the weighted tails have the preceding first-moment bound).

For h=1, use |1-exp z|<=|z|exp(|z|), giving

    F_1(z) <= -z^2/2+2(D+1)epsilon |z|+2epsilon log|z|
           <= -z^2/4+2epsilon log|z|+4(D+1)^2 epsilon^2.

The last expression is maximized at z^2=4 epsilon. Therefore (1) gives

    limsup tau log B <= G,
    G=epsilon(log(4 epsilon)-1)+4(D+1)^2 epsilon^2.                 (2)

For h=p choose r>0 such that p exp r<1. For all sufficiently small epsilon the global maximum of F_p lies strictly within (-r,r): outside this interval, using log|1-p exp z|<=log(1+p)+|z|, the upper bound is <=-z^2/4<=-r^2/4, whereas F_p(0)=2 epsilon[D log p+log(1-p)] tends to zero. On (-r,r), F_p is strictly concave since the second derivative of log(1-p exp z) is -p exp z/(1-p exp z)^2. Its unique global maximizer z_p satisfies

    sign z_p = sign F_p'(0) = sign (D-p/(1-p)) = sign A.

The maximizer is interior and nonzero. Gaussian integration by parts is justified by polynomial-exponential growth of f and its derivative (all lognormal moments are finite). For H(z)=X f(X)^2, H'=H+X^2(f^2)'(X), and E[H']=E[(Z+tau/2)H]/tau. Thus

    J=E[(Z/tau-1/2) X f(X)^2].

Divide this identity by E[X f(X)^2]/tau and use the weighted mean convergence above. The quotient tends to z_p. Consequently sign J=sign A for all sufficiently small tau and

    lim tau log |J|=max F_p >= F_p(0)=-d epsilon,
    d=-2[D log p+log(1-p)]>0.                                     (3)

### Choosing the logarithmic witness scale

As epsilon decreases to zero,

    (R+G+2 d epsilon)/epsilon
      = log 4 + log(4 epsilon)-1+2d+6(D+1)^2 epsilon -> -infinity.

Choose epsilon>0 so small that the unique-maximizer argument holds and R+G+2d epsilon<0. Choose any c satisfying

    R+d epsilon < c < -G-d epsilon;

for example c=(R-G)/2. This is positive. For each small nonzero A of the chosen sign set tau=c/log(1/|A|). Then equations (2),(3) and the remainder bound imply

    limsup tau log B <= G < -c-d epsilon,
    limsup tau log |E| <= -2c+R < -c-d epsilon,
    lim tau log |A J| >= -c-d epsilon.

Also A J>0. Both B and |E| are exponentially smaller than A J, so Q=B-A J+E<0 for all sufficiently small A of that sign. The once-shifted Hankel is not PSD at this tau, and by upward closure no smaller tau can be admissible. Therefore tau_*(A)>c/log(1/|A|). Taking the smaller of the two sign-specific positive c constants proves the theorem. This uses actual unbounded-degree polynomial witnesses, not a finite index cutoff or extrapolation.

## 4. Reproducibility, scope and next obligation

[Diagnostic](../sims/check-logarithmic-removal-director.py) evaluates the exact formula for the shifted quadratic form numerically at p=1/2, epsilon=10^-6, A=+/-10^-L, L=50,100,200. Both signs produce negative forms in all six cases at two independently increased precisions; k=15,31,62. This is a cancellation-sensitive diagnostic, not an exact proof dependency. The analytic estimates above prove the asymptotic theorem.

The classical Gaussian theta-symbol bound and Laplace method are prior techniques. The new result is their combination with growing-degree, sign-adapted polynomial witnesses to prove the logarithmic boundary scaling of the q-SGS maximal removable exponent. Scoped 2026-12-01 searches for q-SGS Gaussian removal found Sokal's source and classical moment/lognormal literature, not a matching asymptotic; priority is provisional. No independent review or Lean formalization yet. The sharp leading constant, extension to W<0 (a nontrivial compact lattice law at A=0), and connectedness of the raw numerical y-frontier remain open. The original joint coefficientwise conjecture 6.5(b) is unchanged.
