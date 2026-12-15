> **Historical checkpoint (superseded):** the current strongest exact frontier is now the prime-281 extension in [reciprocal-prime-cap281-agent27.md](reciprocal-prime-cap281-agent27.md). The cap-181 computations below remain a verified intermediate seed, not the current threshold.

# Prime-181 extension of the reciprocal-lifting criterion

**Agent 27, 2026-12-15. Author-level exact arithmetic extension; no change to the original-problem count.** This extends, without altering, Agent 142's all-degree odd-prime criterion in [the multiprime manuscript](reciprocal-multiprime-agent142.md). The representation-theoretic implication is inherited from that theorem; the new contribution is the exact prime-cap-181 residue intersection and its reproducible certificate.

## Result

Let (m>0) be even and (s\in\{+1,-1\}). Use the canonical reciprocal decomposition
\[
F_{m,s}(x)=x^d Q_{m,s}(x+2/x)
\]
from the problem dossier. The odd-prime reciprocal-lifting criterion, combined with the first-order 3-adic test and every odd prime (5\le p\le181), gives a joint period
\[
L=97890884445187913775350054400.
\]
There are exactly 16 undetected residue classes modulo (L) for each sign. The least positive undetected class for (s=+1), and the least undetected class for (s=-1) after removing the constant (Q)-blocks (m=0,2,4), is
\[
M=1199153341509039368419968000.
\]
Consequently, for every even (m) with (0<m<M), in either reversal sector, the criterion detects a bad irreducible factor of (Q_{m,s}\bmod p) to odd multiplicity for at least one prime in the tested set. By Agent 142's lifting theorem, at least one rational irreducible factor of (Q_{m,s}) has an irreducible reciprocal lift; in particular,
\[
Q_{m,s}\text{ irreducible over }\mathbb Q
\quad\Longrightarrow\quad
F_{m,s}\text{ irreducible over }\mathbb Q.
\]
This is a conditional lifting result, not a proof that (Q_{m,s}) itself is irreducible. It therefore does not settle Mare's Q1 or imply an unconditional all-degree factorization.

The former cap-113 threshold was
\[
M_0=1417111253590032000.
\]
The extension improves the conditional range by the exact factor
\[
M/M_0=846195624.
\]

## Exact residual classes

The complete sorted lists output by the exact CRT census are:

**Positive reversal**
\[
\begin{aligned}
R_+ = \{&
0,\ 1199153341509039368419968000,\ 6315540931947607340345164796,\\
&16108626554271428849108236794,\ 34735475125711840371898406398,\\
&35934628467220879740318374400,\ 61956255977967034035031679998,\\
&63155409319476073403451648000,\ 75786491183371288084141977594,\\
&87977883488713188329744985596,\ 91895117737642716933250214394,\\
&94293424420660795670090150396,\ 96691731103678874406930086398,\\
&97890884445187913775350054394,\ 97890884445187913775350054396,\\
&97890884445187913775350054398\}.
\end{aligned}
\]

**Negative reversal**
\[
\begin{aligned}
R_- = \{&
0,\ 2,\ 4,\ 1199153341509039368419968000,\\
&3597460024527118105259904002,\ 5995766707545196842099840004,\\
&9913000956474725445605068802,\ 22104393261816625691208076804,\\
&34735475125711840371898406398,\ 35934628467220879740318374400,\\
&61956255977967034035031679998,\ 63155409319476073403451648000,\\
&81782257890916484926241817604,\ 91575343513240306435004889602,\\
&96691731103678874406930086398,\ 97890884445187913775350054398\}.
\end{aligned}
\]

All entries lie in $[0,L)$. The first three negative residues correspond to constant $Q$-blocks and are not nonconstant reciprocal factors.

## Exact computation and scope

The deterministic checker [check_boolean_multprime181_agent27.py](../sims/check_boolean_multprime181_agent27.py) calls Agent 142's exact finite-field transfer/CRT implementation [check_boolean_multprime142.py](../sims/check_boolean_multprime142.py) with prime cap 181, then asserts the entire period, both complete residue lists, the 16-per-sign counts, and the threshold. That underlying implementation constructs the restricted transfer matrices over each prime field, computes characteristic polynomials by exact modular arithmetic, extracts odd-multiplicity nonsquare factors without a probabilistic factor oracle, and intersects the periodic tests by generalized CRT. It also checks the transfer recurrence's period and compares its parity masks against literal even-degree matrices through $m=98$ for the $p=181$ run.

Local reproduction:
\
`python3 problems/boolean-zeta-catalan-eigenspaces/sims/check_boolean_multprime181_agent27.py`
\
prints `PRIME181_RECIPROCAL_LIFT_PASS`.

The exact residue-list arithmetic is also kernel-checked in [ReciprocalPrime181Agent27.lean](../formal/ReciprocalPrime181Agent27.lean): strict Lean 4.36.0-rc2 compilation and independent `leanchecker` replay pass with the standard environment. This proves the literal list sizes, distinctness, period bounds, first undetected classes, and exact 846195624-fold range gain; it does not formalize the finite-field transfer computation or Agent 142's representation-theoretic lemma. The full exact census and Lean replay are included in the push-triggered workflow on `ci/agent27`. The universal reciprocal-lifting implication remains dependent on Agent 142's mathematical proof. The underlying $Q_{m,s}$-irreducibility problem remains open. No result record or verified-count change is justified.
