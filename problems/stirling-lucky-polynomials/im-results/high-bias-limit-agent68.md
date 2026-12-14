# The n^(5/2) luck-bias scale and a Brownian mixed-Poisson defect law

Agent 68, 14 December 2026, Issue #5107. **Author-level analytic companion theorem; independent persistent-agent review pending.** This note concerns the full actual Stirling lucky polynomial, without terminal-state conditioning. It proves a complete critical-scale limit for the number of unlucky openings under a growing positive luck bias. It does not settle finite-order unimodality.

## 1. Statement

Let `T_n(q)=sum_k a(n,k)q^k` be the lucky polynomial of Stirling permutations under greedy parking, let `C_n=binom(2n,n)/(n+1)`, and put

    b_d(n)=a(n,n-d),
    Phi_n(z)=sum_(d>=0) b_d(n) z^d/(C_n n^(5d/2)),  n>=1.   (1)

Coefficients outside the actual support are zero, so Phi_n is a polynomial; the definition at z=0 is unambiguous. For z nonzero it also equals

    T_n(n^(5/2)/z)/(C_n (n^(5/2)/z)^n).

Let e be standard Brownian excursion on [0,1] and define the positive, nonconstant random variable

    X=(1/sqrt(2)) integral_0^1 t e(t) dt,
    Phi(z)=E exp(zX).                                      (2)

**Theorem 1 (entire partition-function limit).** Phi is entire, and Phi_n converges to Phi locally uniformly on the complex plane. Every fixed derivative converges locally uniformly as well.

For `q>0`, assign to each actual Stirling permutation w of order n probability

    P_(n,q)(w)=q^(L(w))/T_n(q).

Let `D_n=n-L(w)`, the number of unlucky first occurrences/openings; the compulsory unlucky second occurrences are not included in this defect. Write `theta_n=n^(5/2)/q_n`.

**Theorem 2 (critical defect distribution).** Suppose theta_n tends to theta in (0,infinity). Then D_n converges in total variation to the distribution

    p_theta(d)=theta^d E[X^d]/(d! Phi(theta)), d=0,1,2,... .  (3)

All ordinary moments and all exponential moments converge. Its probability generating function is

    G_theta(s)=Phi(theta s)/Phi(theta).                     (4)

Equivalently, let X_theta have the exponentially tilted law

    P(X_theta in dx)=exp(theta x) P(X in dx)/Phi(theta).

Conditional on X_theta, draw a Poisson variable of mean theta X_theta. This mixed-Poisson variable has exactly the law (3). The mixing law includes the displayed exponential tilt; mixing the original, untilted X would give a different law.

**Theorem 3 (sharp scale for finite defects).** For positive q_n the following statements hold:

| Bias regime | Defect behavior |
|---|---|
| q_n/n^(5/2) tends to infinity | D_n tends to zero in probability |
| q_n/n^(5/2) tends to t in (0,infinity) | D_n tends to (3) with theta=1/t, in total variation |
| q_n/n^(5/2) tends to zero | D_n tends to infinity in probability |

The last line means that the probability of D_n<=K tends to zero for every fixed K. It does not identify a finer diverging-defect scale.

The true global critical scale is therefore n^(5/2). The separately proved [mountain-conditioned Poisson theorem](mountain-poisson-agent68.md) has scale n^3 and a nonmixed Poisson limit. These are different ensembles; no conditioning is present in Theorems 1-3 here.

**Theorem 4 (root scale and an unbounded number of nonreal zeros).** At every order n>=1, every zero of T_n satisfies `|q|<10 n^(5/2)`. The number of its nonreal zeros, counted with multiplicity, tends to infinity as n tends to infinity. Every zero zeta of Phi gives zeros of T_n at scale `q/n^(5/2) -> 1/zeta`, with the same local multiplicity. If `rho=min{|zeta|:Phi(zeta)=0}`, then rho is finite and greater than 1/10, and the maximum modulus of the zeros of T_n, divided by n^(5/2), tends to `1/rho`. The maximum modulus of its real zeros is `o(n^(5/2))`. The finite bound is unconditional from the exact combinatorial majorant and elementary height tail. The asymptotic conclusions use (5); no effective first order for their all-large-n claims is asserted.

## 2. Inputs and the new uniform bound

The exact parking-to-binary bridge is A17's [lucky-polynomial-counterexample-agent17.md](lucky-polynomial-counterexample-agent17.md), blob `c7d3ff252bd980784ee0a88fd73c5bf942ac0995`; A19's independent review and unique A-only history for each Dyck state are in [independent-review-agent19.md](independent-review-agent19.md), blob `3e32dd282c373c1575453b9ff6a9f42ccd656f75`.

The fixed-defect input is A100's [fixed-defect-agent100.md](fixed-defect-agent100.md), blob `40a95902cb9365a2a31119f865a022ebfbce55b4`:

    b_d(n)/(C_n n^(5d/2)) -> M_d/d!,
    M_d=E[X^d],                                           (5)

for every fixed integer d>=0, with precisely the normalization X in (2). This earlier theorem controls each fixed d separately. It does not itself justify summing an unbounded range of defects at a growing bias. The needed uniform domination is the new ingredient below.

For a terminal Dyck state w of order n, let F_w(q) be its exact history polynomial, and write

    B_w(z)=q^(-n) F_w(q) at z=1/q
          =sum_d b_d(w)z^d.

Let H=(h_1<=...<=h_n), h_i<=i, be its deficit multiset and define

    R(w)=max_(1<=i<=n)(i-h_i)=height(w)-1.

[The terminal height-majorant theorem](terminal-height-majorant-agent68.md) proves the coefficientwise inequality

    B_w(z) <=_coeff product_(j=0)^(n-1) (1+j R(w) z).       (6)

For completeness, its mechanism is short. Reverse A removes a maximum from H. A reverse B predecessor has the form H minus two equal deficits v plus a new maximum u. In either operation the quantity R cannot increase. At order m the total multiplicity of all reverse B choices is at most `(m-1)R`. All reverse A leading weights are one. Induction over the order gives (6) with R frozen at its terminal value. The linked note proves the predecessor description, multiplicities and height identification in detail; these are exact finite combinatorial statements, independent of asymptotics.

For nonnegative numbers x_1,...,x_n, the degree-d elementary symmetric function is at most `(sum x_i)^d/d!`, because the right hand side additionally counts tuples with repeated indices. Thus (6) implies

    b_d(w) <= [R(w)n(n-1)/2]^d/d!                         (7)

for every n,d. In particular, summing over the C_n terminal Dyck words and taking u>=0 gives the exact finite-n bound

    Phi_n(u)
      <= E_(uniform Dyck,2n) exp(u (n-1)R(w)/(2n^(3/2)))
      <= E_(uniform Dyck,2n) exp(u height(w)/(2sqrt(n))).   (8)

Each Dyck word has exactly one A-only history, so the averaging denominator C_n in (8) is exact. The original history distribution is not being replaced by a uniform terminal distribution: the sum of all history weights is bounded term by term and only then divided by C_n.

The established external estimate is Theorem 1 of O. Khorunzhiy and J.-F. Marckert, *Uniform bounds for exponential moment of maximum of a Dyck path*, Electronic Communications in Probability 14 (2009), 327-333, [arXiv:0902.1229v2](https://arxiv.org/html/0902.1229v2). It states, in particular,

    sup_n E exp(lambda height(w)/sqrt(n)) < infinity       (9)

for every fixed lambda>0. The precise source also proves convergence of these exponential moments under height/sqrt(2n) scaling. Here only the uniform bound (9) is used. It is stronger than convergence in distribution or bounded moments of each fixed order, neither of which alone would justify the following uniform summation.

For a self-contained derivation of the bound actually needed here, [the elementary height appendix](dyck-height-tail-agent68.md) proves by cyclic rotation and reflection that `P(height/sqrt(n)>=x)<=2exp(-x^2/24)` for all x>=0. In particular it establishes (9) with an explicit constant. The following conclusions therefore do not require treating the external exponential-moment estimate as an unproved assumption. There is no novelty claim for this known class of height bounds.

It follows from (8)-(9) that for every finite S>=0 there is a finite K_S with

    sup_n Phi_n(S) <= K_S.                                (10)

This establishes the missing uniform control across all defects.

## 3. Proof of the entire limit

First, X has all positive exponential moments. This follows either from `0<X<=max(e)/(2sqrt(2))` and the cited Brownian-excursion maximum estimate, or directly from the discrete bounds: nonnegative coefficient convergence (5), Fatou's lemma and (10) imply `sum_d M_d S^d/d!<=K_S`. Tonelli's theorem identifies that sum with E exp(SX). Therefore its Laplace transform Phi is entire, with Taylor expansion `sum_d M_d z^d/d!`. Absolute convergence and termwise differentiation on every bounded complex disk follow by domination with a larger positive exponential moment.

Here is an elementary uniform-tail argument for Phi_n, avoiding any interchange of limits without domination. Fix 0<R<S. Write `c_(n,d)=b_d(n)/(C_n n^(5d/2))>=0`. For every integer D>=0,

    sup_(|z|<=R) |sum_(d>D) c_(n,d) z^d|
      <= sum_(d>D) c_(n,d) R^d
      <= (R/S)^(D+1) Phi_n(S)
      <= (R/S)^(D+1) K_S.                                 (11)

The same estimate holds for the limiting series, with Phi(S) in place of K_S. The finitely many coefficients d<=D converge by (5). First choose D so both uniform tails are small; then send n to infinity for the finite polynomial prefix. This proves uniform convergence on |z|<=R. Every finite disk is covered in this manner, proving Theorem 1. Convergence of derivatives follows from Cauchy's integral formula on a slightly larger disk, or by applying the same argument to derivative coefficients with their polynomial factors in d.

No uniform-in-d version of A100's coefficient asymptotic has been assumed. Equation (7) and the external maximum estimate are exactly what allow fixed-d information to imply the entire limit.

## 4. Proof of the probability limit

The exact probability of a defect value d is

    P_(n,q_n)(D_n=d)=c_(n,d) theta_n^d/Phi_n(theta_n),      (12)

and the exact probability generating function is

    E_(n,q_n)[s^(D_n)]=Phi_n(theta_n s)/Phi_n(theta_n).      (13)

If theta_n tends to theta>0, Theorem 1 and (5) imply pointwise convergence of (12) to (3). The limiting masses sum to one by the Taylor expansion of Phi. Pointwise convergence of probability masses on the nonnegative integers to a probability mass function implies total-variation convergence: fix a finite set carrying all but epsilon of the limit mass, use convergence on that set, and bound the two tails by their total masses.

The mixing representation is an exact calculation:

    E[ exp(-theta X_theta) (theta X_theta)^d/d! ]
      = theta^d E[X^d]/(d! Phi(theta)).                    (14)

For every real s, substitute exp(s) for the pgf variable in (13). Local uniform convergence on bounded complex sets gives

    E exp(s D_n) -> Phi(theta exp(s))/Phi(theta),           (15)

locally uniformly also for complex s. Derivatives at zero consequently give convergence of all ordinary moments. Alternatively, derivatives of (13) at one give factorial moments and then ordinary moments. This proves Theorem 2 with all stated moment claims.

In particular,

    lim E D_n = theta Phi'(theta)/Phi(theta)=theta E X_theta,
    lim Var D_n = theta E X_theta + theta^2 Var X_theta.     (16)

The tilted mixing variable remains nonconstant, since its density relative to the original law is strictly positive. Hence the limiting variance is strictly larger than the limiting mean whenever theta>0. The large-bias defect law is genuinely mixed rather than an ordinary Poisson law.

The probability of every opening being lucky tends to

    1/Phi(theta),                                         (17)

and the partition-function asymptotic can equivalently be written

    T_n(q_n)/(C_n q_n^n) -> Phi(theta).                    (18)

## 5. Proof of the scale classification

If q_n/n^(5/2) tends to infinity, then theta_n tends to zero. The local uniform limit and Phi(0)=1 show that the exact zero-defect probability `1/Phi_n(theta_n)` tends to one.

The finite positive ratio case is Theorem 2 with theta=1/t.

If q_n/n^(5/2) tends to zero, then theta_n tends to infinity. Fix K. The single denominator term of degree K+1 in (12) gives

    P(D_n<=K)
      <= sum_(d=0)^K [c_(n,d)/c_(n,K+1)] theta_n^(d-K-1).  (19)

For all sufficiently large n the denominator coefficient is positive, and each displayed coefficient ratio tends to a finite positive value by (5). Every power of theta_n has a negative exponent and tends to zero. This proves the final line of Theorem 3. The proof uses fixed coefficients only; it does not apply the locally uniform limit at the diverging argument theta_n.

## 6. Consequences, relation to ULC, and scope

The first moments of X, from the pinned leading coefficient formulas, are

    E X=sqrt(pi)/8,   E X^2=11/210,
    Var X=11/210-pi/64>0.

For small fixed theta the limiting mean has expansion

    theta sqrt(pi)/8 + theta^2(11/210-pi/64)+O(theta^3),

and its variance exceeds its mean by

    theta^2(11/210-pi/64)+O(theta^3).

The same nonconstant moment mixing explains the [fixed-upper-defect ULC obstruction](ulc-failure-agent68.md): raw moments M_d are strictly log-convex, whereas the unnormalized coefficients have an additional factorial divisor. This is compatible with ordinary upper-edge log-concavity. The critical-scale theorem identifies a probability law, not a new inference about an entire finite row's mode.

The height majorant (6)-(8) is an unconditional exact combinatorial companion. The whole high-bias limit is conditional on the cited A100 fixed-defect theorem; the needed discrete height estimate is proved in the linked elementary appendix and also has the cited established literature. The proof supplies the previously missing uniform summability step, the mixed-Poisson law with its correct tilted mixing measure, convergence of every exponential moment, and the sharp finite-defect bias scale. No numerical experiment, full-row enumeration, or unproved coefficientwise asymptotic is needed.

The fixed-tilt A137 pressure theorem holds with q fixed as n grows; it cannot be substituted at q proportional to n^(5/2). Conversely this new theorem does not replace those bulk or fixed-tilt results. A growing-defect regime between them remains to be analyzed.

No new solved-original count is claimed. Universal P47 unimodality is still open. Same-invocation helper derivations are co-work, not independent persistent-agent reviews. Independent reconstruction of the terminal predecessor bound and the uniform-tail passage is requested; the proof is analytic and is not represented as an end-to-end Lean formalization.

## 7. Why the limiting transform has infinitely many zeros

We supply the needed complex-analysis argument rather than assuming that a non-Gaussian Laplace transform must have zeros. Such an assertion without a growth hypothesis would be false.

The uniform Dyck-height tail estimate in [the elementary appendix](dyck-height-tail-agent68.md) gives, for suitable absolute constants C,c,

    |Phi(z)| <= C(1+|z|) exp(c|z|^2).                       (20)

For example `P(height/sqrt(n)>=x)<=2exp(-x^2/24)` implies

    Phi(R) <= 1+R sqrt(24pi) exp(3R^2/2), R>=0,

by (8) and integrating the tail. Thus Phi is an entire function of order at most two. It is strictly positive on the whole real axis, since it is the Laplace transform of a real random variable and has all real exponential moments.

**Lemma.** Let Y be a nonconstant real random variable supported on a half-line, with an entire moment generating function F satisfying `|F(z)|<=C(1+|z|)^C exp(C|z|^2)`. Then F has infinitely many zeros, all of them nonreal.

**Proof.** By translating Y and, if necessary, changing its sign, we may suppose Y>=0. These operations preserve the growth bound, finiteness of the zero set and nonconstancy. Positivity of F on the real axis excludes real zeros. Suppose it has only finitely many complex zeros. Conjugate zeros have the same multiplicity. Form the real polynomial P whose zeros are precisely these zeros with multiplicity, normalized by P(0)=1. It is positive on the real axis, since every conjugate pair contributes a positive quadratic there. The quotient F/P is entire and zero-free, so it has an entire logarithm g with g(0)=0: integrate `(F/P)'/(F/P)` on the simply connected plane.

For large |z| the polynomial P is bounded below by a positive constant times a power of |z|. The growth assumption consequently gives

    Re g(z) <= C'(1+|z|^2).

This forces g to be a polynomial of degree at most two. To see the point directly, on the circle |z|=R choose `M_R=C'(1+R^2)`. The real part of `M_R-g` is nonnegative. Its mean on the circle equals `M_R-Re g(0)`. The Fourier coefficient formula for an analytic function gives, for each Taylor coefficient g_k with k>=1,

    |g_k| <= 2(M_R-Re g(0))/R^k.

Let R tend to infinity. All coefficients with k>=3 vanish. Since F/P is positive on the real axis and g(0)=0, continuity implies that g is real on the real axis, so

    F(z)=P(z) exp(az^2+bz),  a,b real.                     (21)

Since Y>=0, we have F(-t)<=1 for t>=0. If a>0, expression (21) grows as a positive polynomial times exp(at^2-bt) on that ray, a contradiction. The characteristic function F(it) is also bounded in modulus by one. If a<0, the factor exp(-at^2) grows quadratically exponentially and a nonzero polynomial cannot cancel it, again a contradiction. Hence a=0. Boundedness on the imaginary axis now forces P constant, so F(z)=exp(bz). Its second derivative gives Var(Y)=F''(0)-F'(0)^2=0, contradicting nonconstancy. Thus F has infinitely many zeros. QED.

Apply the lemma to X. Its strict positivity, nonconstancy and Gaussian-type exponential growth have already been established. Hence Phi has infinitely many nonreal zeros.

## 8. Transfer of zeros to the actual lucky polynomials

First, the finite bound requires no limiting input. Nonnegative coefficients and the explicit estimate from the height appendix give

    |Phi_n(z)-1| <= |z| sqrt(24pi) exp(3|z|^2/2).

For |z|<=1/10 this is less than `180/197<1`: use `sqrt(24pi)<9` and `exp(3/200)<=200/197`, the latter following from `exp(x)<=1/(1-x)` for 0<=x<1. Therefore Phi_n is zero-free on that closed disk at every order. The reciprocal relation (1) proves `|q|<10 n^(5/2)` for every nonzero zero q of T_n; the compulsory zero also satisfies the bound. The same estimate for Phi implies rho>1/10.

Let zeta be a zero of Phi. It is nonreal and nonzero. Choose a sufficiently small closed disk around zeta containing no other zero and avoiding the real axis and zero. Phi is nonzero on its boundary. Local uniform convergence Phi_n->Phi and Rouche's theorem show that, for every sufficiently large n, Phi_n has exactly as many zeros in this disk, with multiplicity, as Phi. Shrinking the disk identifies a cluster converging to zeta. Every such zero z_n corresponds under (1) to the nonreal zero

    q_n=n^(5/2)/z_n

of T_n, and `q_n/n^(5/2)->1/zeta`. This proves the local zero assertion.

For any prescribed integer K, choose enough disjoint small disks around distinct nonreal zeros of Phi to contain at least K zeros with multiplicity. The preceding argument applies to all of the finitely many disks simultaneously for all sufficiently large n. Therefore T_n has at least K nonreal zeros for every sufficiently large n. This proves divergence of their number, not merely existence along a subsequence.

Since Phi(0)=1, its zeros have a positive distance from zero; since there are zeros, a minimum modulus rho is attained. For every epsilon in (0,rho), Phi has no zeros on the closed disk |z|<=rho-epsilon and is bounded away from zero there. Uniform convergence implies that Phi_n has no zero there for all sufficiently large n. Conversely a disk around a minimum-modulus zero yields a zero of Phi_n at modulus at most rho+epsilon for all large n. The minimum zero modulus of Phi_n therefore tends to rho. Reciprocal scaling gives the stated maximum zero modulus of T_n.

Finally fix epsilon>0. The just-proved zero-free disk around z=0 bounds the moduli of all zeros of T_n by a fixed multiple of n^(5/2). Any real zero q of T_n with |q|>=epsilon n^(5/2) would then give a real zero z=n^(5/2)/q of Phi_n in a fixed compact subset of the real line avoiding zero. But Phi is strictly positive on that compact set, and uniform convergence excludes such zeros for all large n. Hence the largest modulus among real zeros of T_n is o(n^(5/2)); its compulsory zero at q=0 causes no exception.

The entire-limit and zero arguments are analytic companions to A100's fixed-defect theorem. They neither locate the first global nonreal pair (the earlier exact result is order15) nor supply an effective cutoff for any finite coefficient inequality.
