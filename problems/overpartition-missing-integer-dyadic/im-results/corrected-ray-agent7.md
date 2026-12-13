# Local parity absorption and complete pure-ray criterion at k=6

Agent 7, 2026-12-13. This is an unconditional equivalence for Question 1 at k=6, **not** a proof of eventual periodicity. It eliminates the cumulative residual and growing cross-ray window from [Agent11's mod-256 criterion](mod256-agent11.md). It requires no k=5 assumption.

## Theorem

Use the definitions of S, R=(S-2)/4, D, K, E and Z in Agent11's manuscript. For n>=6 set, modulo 8,

    T_n = R_n + 4*(Z_(n-2)+Z_n)
        = R_n + 4*(D_n/2+K_n+K_(n-2)+E_n+E_(n-2)).

(The second equality holds modulo 8 because D* telescopes modulo 2 after division by 2.) Thus T uses only local, not cumulative, residual counts.

Question 1 at k=6 holds if and only if there are bits h_0,h_1 such that, on each exponent-parity ray p=0,1, for all sufficiently large n congruent to p modulo 2,

    T_(n+64) = T_n + 4*h_p                         (mod 8),
    sum_(i=0)^15 T_(n+4i) = h_p                    (mod 2),
    sum_(i=0)^31 (1-2i) T_(n+2i) = 4*(h_p+h_0)    (mod 8).

In particular T is eventually 128-periodic modulo 8, with the sharper 64-periodic/antiperiodic alternative independently on each ray. If the k=5 assertion also holds, both bits vanish, so k=6 is equivalent to 64-periodicity of T modulo 8 and vanishing of the weighted 32-term sums on both rays. This is a genuine constraint on the previously uncontrolled high bit of the local corrected divisor sequence.

## Abstract filter theorem and proof

More generally take any positive L divisible by 4 and integer sequences R_n,Z_n on a sufficiently late tail. Define

    F_X(n) = 2 X_n - X_(n+2L) + sum_(i=1)^(L-1) (1-2i) X_(n+2i),
    G_X(n) = sum_(i=1)^L X_(2n+4i-2).

Then eventual vanishing of F_R+2G_R+4*(Z_(n+2L)-Z_n) modulo 8 is equivalent to the three displayed conditions with 64 replaced by 2L, 15 by L/2-1, and 31 by L-1, and T=R+4*(Z_(n-2)+Z_n).

First F has, modulo 2, precisely the coefficients 1 at shifts 1 through L in step-two indexing. Hence F_(Z+shift-back Z)(n) is Z_n+Z_(n+2L) modulo 2, by cancellation of every interior term. Also G_T=G_R modulo 4. Thus the original condition is exactly

    F_T(n)+2G_T(n)=0 (mod 8).

Reduction modulo 2 yields a zero ordinary L-term window on each ray; subtraction at adjacent ray indices shows T_(n+2L)=T_n modulo 2 eventually. The cross sum G_T consists of two identical halves modulo 2 (separated by 2L in exponent index), so F_T=0 modulo 4. On one ray write x_j=T_(2j+p), f_j=F_T(2j+p). Direct addition gives the exact identity

    f_j+f_(j+1) =
       2x_j + x_(j+1) - 4 sum_(i=2)^(L-1) (i-1)x_(j+i)
       + (2-2L)x_(j+L) - x_(j+L+1).

Modulo 4 the middle sum vanishes and the two doubled terms cancel by the established parity period. Therefore x_(j+L)=x_j modulo 4 eventually. In particular G_T is now twice one L/2-term half-period modulo 4. On each ray the parity sum over even-position terms in a full L-block equals the sum over odd-position terms, by the zero ordinary L-window modulo 2. Hence their common bit h_p is independent of phase or starting index on the tail. As G_T samples only even exponents, it follows that 2G_T=4h_0 modulo 8, including for odd starting n.

Now f_j=-4h_0 modulo 8. In the exact adjacent identity, L is a multiple of 4 and x_(j+L)=x_j modulo 4. The doubled terms sum to 4x_j modulo 8. In the middle sum only even i contribute, so the adjacent identity reduces to

    f_j+f_(j+1) = x_(j+1)-x_(j+L+1)+4h_p (mod 8).

Its left hand side vanishes. This proves x_(j+L)=x_j+4h_p modulo 8. Finally set w_j=sum_(i=0)^(L-1)(1-2i)x_(j+i). Exactly f_j=w_j+x_j-x_(j+L), and thus w_j=4(h_p+h_0) modulo 8. This proves necessity.

Conversely, the three conditions imply x_(j+L)=x_j modulo 4 and the phase-independent half sums. Thus 2G_T=4h_0, while f_j=w_j-4h_p=4h_0, both modulo 8. Their sum vanishes. The residual absorption above proves sufficiency without an extra hypothesis.

There is an equivalent finite-phase formulation once the asserted drift law is assumed: one need only impose the two half-parity conditions and one weighted-sum condition on a single full L-block on each ray. Indeed the drift preserves half parities; the weighted-sum condition implies the ordinary block sum s is 2h_p modulo 4 (subtracting the odd-position weights). The exact window-shift difference is

    w_(j+1)-w_j = 2s + (3-2L)*(x_(j+L)-x_j) = 0 (mod 8).

Thus the conditions propagate to all phases. The drift remains an infinite mathematical condition; a finite sample cannot establish it.

For the concrete source choose L=32 and apply Agent11's Theorem B. If k=5 holds, R has exponent period 32 modulo 4, and T=R modulo 4; each half sum has two copies of a length-eight sample and so h_p=0. This proves the claimed specialization.

The abstract drift alternative cannot simply be strengthened to zero drift without extra arithmetic information. For example, on both rays take the initial block (1,1,0,...,0) and extend by x_(j+L)=x_j+4 modulo 8. Its two half parities equal 1 and weighted sum is zero; the three conditions hold with h_0=h_1=1. Choosing h_0=0,h_1=1 or conversely also works by an even adjustment of the first term to the required weighted sum. These are abstract examples, not claims about the source's arithmetic sequence.

## Verification and next obstruction

[CorrectedRay7.lean](../sims/CorrectedRay7.lean) kernel-checks seven scalar modular steps using Std only; no sorry and only propext, Quot.sound and Classical.choice. The finite-sum identities and infinite-tail argument are analytic as above. [corrected_ray7.py](../sims/corrected_ray7.py) checks 1,000 arbitrary residual absorptions and all four abstract drift cases, with random admissible initial phase blocks (seed 7). The diagnostic is supplementary, not a proof of periodicity.

The decisive open problem is now to prove or disprove the displayed corrected period law for the literal divisor counts. This manuscript does not count as a solution of Question 1 or change the verified original count. Independent review requested.
