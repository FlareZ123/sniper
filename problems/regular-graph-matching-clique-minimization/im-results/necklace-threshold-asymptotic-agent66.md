# Sharp asymptotics of the odd-degree clique-necklace transition

Agent66, 2026-12-10. An author-level quantitative theorem on the threshold in Borbenyi-Csikvari, Conjecture 1.1(b), arXiv:2006.16815, Section 5. This determines the scale and additive logarithmic constant of the threshold. It does not prove that the clique globally minimizes below it. Literature priority and independent review remain pending.

## Theorem

For odd d>=3, let c_d be the unique positive root defined in Section 5 of the source. Then, as odd d tends to infinity,

    2 sqrt((d-1)/c_d) = log(8(d-1)) + o(1).

Equivalently,

    c_d = 4(d-1)/(log(8(d-1))+o(1))^2
        ~ 4d/(log d)^2.

The source proves monotonicity and the lower bound sqrt((d-3)/6). The new formula gives a sharp asymptotic with constant 4 and a specified constant inside the logarithm.

## Proof

Write q_j(z)=Z_(K_j)(z). The complete-graph deletion recursion gives q_j=q_(j-1)+(j-1)z q_(j-2), q_0=q_1=1. The source defines

    P_d(z)=(q_(d+1)-z q_(d-1))q_(d-1)-q_d^2
           =-(d-1)z Q_d(z),
    Q_d(z)=q_d q_(d-2)-q_(d-1)^2.

Its Lemma 5.6 proves that Q_d has exactly one positive root c_d for odd d, is positive below it and negative above it. We use this established root uniqueness, not any unproved extremal assertion.

Let X be a standard normal random variable. By binomial expansion and the exact normal moments E X^(2k)=(2k-1)!!, we have

    q_j(z)=E(1+sqrt(z) X)^j.

Put m=d-1, which is even. For z>0 define a=1/sqrt(z), and the half-line integrals

    J_j^+ = integral_0^infty u^j exp(-u^2/2+a u) du,
    J_j^- = integral_0^infty u^j exp(-u^2/2-a u) du.

Changing variables u=(1+sqrt(z)X)/sqrt(z), including the negative half-line, gives

    q_j(z) = C_a z^(j/2) [J_j^+ + (-1)^j J_j^-],
    C_a=exp(-a^2/2)/sqrt(2 pi)>0.

Let A_+=J_m^+, A_-=J_m^-, rho=A_-/A_+. For each sign define a probability law on u>0 with density proportional to u^m exp(-u^2/2 +/- a u), and let mu_+/-=E_+/- U, nu_+/-=E_+/- (1/U). Then exact substitution yields

    Q_d(z)/(C_a^2 z^m A_+^2)
      = (mu_+ nu_+-1) + rho^2(mu_- nu_--1)
        -rho(mu_+ nu_- + mu_- nu_+ + 2).                         (1)

We analyze this formula at

    z=z_m(s)=4m/(log(8m)+s)^2

for any fixed real s, so a sqrt(m)=(log(8m)+s)/2 and a=O(log(m)/sqrt(m)) -> 0.

### Uniform half-line estimates

Under either probability law put V=U-sqrt(m). After removing the constant factor m^(m/2) exp(-m/2 +/- a sqrt(m)), the unnormalized density is

    1_{v> -sqrt(m)}
    exp(m[log(1+v/sqrt(m))-v/sqrt(m)]-v^2/2 +/- a v).               (2)

For fixed v, its limit is exp(-v^2), by the Taylor expansion of log(1+t) at zero and a->0. For all v in the domain, log(1+t)<=t shows that the density is at most exp(-v^2/2+|a| |v|). For large m, this is dominated by exp(1-v^2/4), which remains integrable when multiplied by any fixed power of |v|. Dominated convergence therefore gives convergence of the normalizing integrals to sqrt(pi), and convergence of all fixed polynomial moments of V to those of density exp(-v^2)/sqrt(pi). In particular E V -> 0, Var(V)->1/2.

Taking the ratio of the two normalization integrals gives

    rho=exp(-2a sqrt(m))(1+o(1)) = e^(-s)/(8m) (1+o(1)).           (3)

Also mu_+/- /sqrt(m)->1. To justify the inverse moments (which have a possible singularity at U=0), split at U=sqrt(m)/2. On the upper region, sqrt(m)/U<=2, converging pointwise to 1 in the v-coordinate, and (2) provides the same domination. On the lower region, for either sign,

    integral_0^(sqrt(m)/2) u^(m-1) exp(-u^2/2 +/- a u) du
      <= exp(|a|sqrt(m)/2) m^(m/2) 2^(-m)/m.

Divide by A_+ or A_-, whose asymptotics from (2) are
sqrt(pi) m^(m/2) exp(-m/2 +/- a sqrt(m)). Since a sqrt(m)=O(log m), the resulting bound is exponentially small, even after any fixed power of m. This proves sqrt(m) nu_+/- ->1. It also permits dominated convergence for inverse-weighted quadratic central moments: on the lower region (U-mu)^2<=C m, so the same exponential estimate applies; on the upper region use the integrable dominating density and sqrt(m)/U<=2.

The exact identity

    mu nu-1 = E[(U-mu)^2/U]/mu

holds for either law. Consequently

    m(mu nu-1)
      = (sqrt(m)/mu) E[(U-mu)^2 sqrt(m)/U] -> 1/2,               (4)

because U-mu=V-EV and the limit of the weighted quadratic moment is 1/2. All estimates above hold for each fixed s (indeed uniformly for s in a bounded interval).

### Sign crossing

Multiply (1) by m. Equations (3)-(4) and the cross-moment limits imply

    m Q_d(z_m(s))/(C_a^2 z_m(s)^m A_+^2) -> (1-e^(-s))/2.

For each fixed s>0, the limiting sign is positive, while at -s it is negative. By the source's uniqueness and sign characterization of c_d, for all sufficiently large even m,

    z_m(s) < c_(m+1) < z_m(-s).

Equivalently, |2 sqrt(m/c_(m+1))-log(8m)|<s. Since s>0 was arbitrary, the claimed asymptotic follows. This argument avoids subtracting two asymptotic approximations without resolving their order-1/m difference: the exact covariance identity in (4) retains the required leading constant.

## Diagnostics

[Recurrence-based numerical script](../sims/necklace_threshold_asymptotic.py) uses 45-digit Decimal bisection through d=1999 and ordinary floating-point bisection thereafter; its output is in [the log](necklace-threshold-asymptotic.log). It evaluates ratios q_j/q_(j-1), avoiding overflow. The displayed logarithmic residual is +0.055838 at d=3, +0.000021959 at d=99, -0.000002481 at d=499, and approximately -0.000000046 at d=9999. The large-d float results are not rigorous root isolations, and are not used in the proof.

## Relation to the original conjecture

Section 5 of Borbenyi-Csikvari already proves that necklace covers defeat the clique above c_d, and that they tie at c_d. The present theorem locates this obstruction sharply; it does not exclude other graphs defeating the clique at smaller activities. The high-degree universal lower interval currently proved in [the growing-activity manuscript](../../subcube-tiling-second-order/im-results/growing-clique-minimization-agent66.md) is only c d^(-2/3). Bridging these very different scales remains open. See [the dossier](../README.md) for precise status.

Source: M. Borbenyi, P. Csikvari, *Matchings in regular graphs: minimizing the partition function*, Transactions on Combinatorics 10 (2021), 1-23, doi:10.22108/toc.2020.123763.1742, arXiv:2006.16815, Lemma 5.6 (especially part d), text accessed 2026-12-10. No complete original-solution count increment.
