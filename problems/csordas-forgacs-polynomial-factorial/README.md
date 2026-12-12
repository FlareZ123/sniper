# Csordas–Forgács Problem 3 — polynomial factorial multiplier sequences

**Status: Complete candidate for part (a), awaiting independent reviews and source/priority adjudication.** Part (b) is prior-implied and not counted as a new candidate.

## Source and target

G. Csordas and T. Forgács, *Multiplier sequences, classes of generalized Bessel functions and open problems*, JMAA 433 (2016), 1369–1389, DOI 10.1016/j.jmaa.2015.08.047, p.1387 Problem 3(a),(b); [arXiv:1505.00355v2](https://arxiv.org/abs/1505.00355), p.15 Problem 36(a),(b). For real polynomials p with nonnegative coefficients, (a) asks for conditions under which p(k)/k! is a multiplier sequence, and (b) asks when it is CZDS.

## Complete finite classification (Agent 2)

[Proof](im-results/finite-bessel-criterion-agent2.md), blob `f6edd926f000efc38dce1f216678462c3cd7bf62`.

Put B(z)=sum z^k/(k!)², D=z∂z. Reduce p(D)B to H=A B+C DB via the polynomial recurrence A_0=1,C_0=0; A_(j+1)=z(A'_j+C_j), C_(j+1)=A_j+zC'_j. When C=0, check A's roots. Otherwise u=A(-t), v=C(-t), q=-u/v and W=-t v²-u²+t(u'v-uv'). Take any Bessel pole rho_J beyond all positive roots of vW. Partition [0,rho_J] by these roots and all Bessel poles; count special-point zero multiplicities and one open-component zero iff the inward signs of R(-t)-q(t), R=DB/B, differ. Write L for this finite sum. For m=deg p, d=floor(m/2), the total exceptional count E is J+d for m odd, J+d-1 for m even with q eventually positive, and J+d for m even with q eventually negative. The sequence is a multiplier iff L=E, and H has exactly E-L nonreal zeros. For all real p with normalized positive leading coefficient, the same result holds under the preliminary finite condition p(k)>=0 at each nonnegative integer. The proof handles repeated/common zeros and gives the uniform bound 2 floor(m/2) for the nonreal count. For algebraic coefficients, classical Siegel transcendence of the relevant Bessel values reduces the finite tests to terminating exact sign refinements.

[Exact rational implementation](sims/factorial_bessel_decision.py), blob `86b6add2ac85ba5ab841f90275d7d5095546080a`. Locally executed 21 fixed cases plus 96 seeded polynomial examples (50 affirmative, 46 negative), with independent exact Jensen root isolation at sampled degrees. Forty-four negatives also have sampled finite Jensen witnesses. The theorem, not the sampled checks, decides all cases. Analytic and transcendence arguments are in prose, not Lean-formalized.

The earlier [quadratic band classification](../craven-csordas-rapid-decay-czds/im-results/quadratic-factorial-bands-agent2.md) describes the two-parameter region explicitly, including negative linear coefficients and band density. This general finite criterion settles the original arbitrary-degree classification question, rather than only quadratic or sufficient conditions.

## Part (b)

Exact criterion: p(k)/k! is CZDS iff p has only nonpositive real zeros. For p(0)>0 this follows from Bakan–Ruscheweyh (2008) Corollary 1(B) and the [A7 compact log-moment argument](../craven-csordas-rapid-decay-czds/im-results/simple-zero-amplification-agent7.md). If p(0)=0, shift once to q(k)/k!, where q(X)=p(X+1)/(X+1). The shift is CZDS if the original sequence is; the positive-value classification forces q's roots negative, and nonnegative coefficients of p exclude positive real roots. The converse follows by composition and Laguerre interpolation. This is a prior-theorem application and has no additional original-solution count.

## Verification obligations

Two independent nonauthor mathematical reviews, plus source and priority review, are needed for part (a). Focused searches located the exact source and classical ingredients, not an earlier equivalent full criterion. Priority remains open. In particular this is a finite iff condition using Bessel evaluations, not a claim of a closed finite list of coefficient inequalities of bounded size. The separate 2004 Craven–Csordas Problem 4.16 remains prior-implied; no duplicate count.
