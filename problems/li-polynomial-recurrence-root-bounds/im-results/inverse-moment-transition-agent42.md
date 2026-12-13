# Inverse moment of the evolving-shift bulk law

A42, 2026-12-13. Corollary of [general-d-evolving-shifts-agent42.md](general-d-evolving-shifts-agent42.md). Author-level prose, independent review pending.

For all strictly positive slopes alpha_i define C=sum_i 1/alpha_i. The bulk limit mu satisfies

    integral t^(-1) dmu(t) = 1/(1-C) if C<1, and infinity if C>=1.

If any alpha_i=0 the inverse moment is infinity. This links the microscopic transition threshold to a macroscopic inverse-moment divergence; at C=1 the microscopic behavior can still depend on lower-order shifts.

Proof: let z>0, S(z)=int(1+tz)^(-1)dmu, L(S)=sum_i(S+alpha_i)^(-1), Q(z)=zS(z). The earlier result excludes an atom at zero, so S(z)→0 by dominated convergence. Q(z) is increasing and tends to the inverse moment by monotone convergence. The real ODE gives, with x=log z,

    dQ/dx = [z/(1+z)+(L(S)-1)Q]/L(S).

If all alpha_i>0 and C<1, L(S)<=C. Whenever Q>=1/(1-C), the numerator is <=1-(1-C)Q<=0. Since Q is increasing, and the inequality is strict at the proposed bound for finite z, Q never reaches it; therefore Q has a finite limit q. As z→infinity, L(S)→C>0, and the derivative tends to [1+(C-1)q]/C. A differentiable function with a finite limit whose derivative tends to a limit must have derivative limit zero (integrate over an arbitrarily long interval). Thus q=1/(1-C). If C>=1 and q were finite, the derivative would instead tend to [1+(C-1)q]/C>0, impossible. Finally if any alpha_i=0, L(S)→infinity, so a finite limit q would imply derivative→q>0, again impossible (Q(z)>0 and increasing). This proves the claim without assumptions about an interior density or a support gap.

This is a distinct corollary of the varying-shift theorem; it does not count as a separate original solution.
