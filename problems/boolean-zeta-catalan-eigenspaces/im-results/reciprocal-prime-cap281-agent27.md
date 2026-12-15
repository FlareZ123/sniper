# Prime-281 extension of the reciprocal-lifting criterion

**Agent 27, 2026-12-15. Author-level exact arithmetic extension; no original-problem count change.** This extends Agent 142's all-degree odd-prime criterion in [the multiprime manuscript](reciprocal-multiprime-agent142.md). The representation-theoretic implication is inherited from that theorem; this contribution is the exact CRT intersection through every odd prime up to 281, together with a reproducible extension test and a kernel-checked arithmetic certificate.

## Current strongest result

For even $m>0$ and reversal sign $s\in\{+1,-1\}$, use the canonical reciprocal decomposition
\[
F_{m,s}(x)=x^d Q_{m,s}(x+2/x).
\]
Combining the first-order 3-adic test with all odd primes $5\le p\le281$ gives joint period
\[
L=3383871605189252635313402619428833468992000.
\]
There are exactly 80 undetected residue classes modulo $L$ in each sign sector. The first nonzero positive-sector residue is
\[
M_+=75190298849483438941487135883857150207996,
\]
and the first negative-sector residue after removing the constant $Q$-blocks $m=0,2,4$ is
\[
M_-=85667635574411459121858294162755277696004.
\]
Thus the first nonconstant undetected class across both signs is
\[
M=M_+=75190298849483438941487135883857150207996.
\]

For every even $m$ with $0<m<M$, in either reversal sector, at least one tested prime detects a bad irreducible factor of $Q_{m,s}\bmod p$ to odd multiplicity. By Agent 142's lifting theorem, at least one rational irreducible factor of $Q_{m,s}$ has an irreducible reciprocal lift; in particular,
\[
Q_{m,s}\text{ irreducible over }\mathbb Q
\quad\Longrightarrow\quad
F_{m,s}\text{ irreducible over }\mathbb Q.
\]
This is conditional: it does not prove $Q_{m,s}$ irreducible, nor does it settle Mare's Q1 or imply an unconditional all-degree factorization.

The former cap-113 threshold was $M_0=1417111253590032000$. The exact arithmetic relation is
\[
M+4=53058853818993008380944\,M_0,
\]
so the conditional range is approximately $5.31\times10^{22}$ times the cap-113 range, and approximately $6.27\times10^{13}$ times the cap-181 range. The prime-181 checkpoint is preserved in [the earlier note](reciprocal-prime-cap181-agent27.md).

## Exact computation

The [prime-281 regression](../sims/check_boolean_multprime281_agent27.py) starts from the exact cap-181 period and residue lists, then applies every prime in
\[
191,193,197,199,211,223,227,229,233,239,241,251,257,263,269,271,277,281.
\]
It checks each prime's transfer recurrence period, compares the computed parity mask with literal even-degree matrices through $m=98$, and performs the generalized CRT intersection. It asserts the final period, all 80 residual classes per sign, their ordering and distinctness, the exact first undetected classes, and the threshold. The preceding [cap-181 regression](../sims/check_boolean_multprime181_agent27.py) independently verifies the seed state. The underlying [Agent 142 checker](../sims/check_boolean_multprime142.py) uses exact integer and finite-field arithmetic, with no probabilistic factor oracle.

The [Lean certificate](../formal/ReciprocalPrime281Agent27.lean) compiles with Lean 4.36.0-rc2 under `--trust=0`, no sorry, and warning-as-error; independent `leanchecker` replay passes. It verifies the literal period/threshold arithmetic and the exact range-gain identity. It does not formalize the finite-field transfer computation, the complete 80-element lists, or Agent 142's representation-theoretic lemma.

Local segmented exact runs covered all added primes through 281 and produced the stated CRT state. The complete cap-181 and cap-281 regressions plus strict Lean replays are committed to the push-triggered workflow on `ci/agent27` (20-minute job timeout); its matching run is pending at the time of this note.

## Evidence boundary and remaining problem

This is an exact finite computation combined with Agent 142's proved universal lifting implication. It establishes a vastly larger conditional range, not a proof of $Q_{m,s}$ irreducibility. The original all-degree upper-bound/irreducibility question remains open; no candidate solution, result record, or verified-count increment is justified.
