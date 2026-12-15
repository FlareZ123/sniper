# Odd excess through thirteen: exact extension

**Status:** author-level complete proof, conditional only on the exact certificate replay and the reductions proved in [the moment manuscript](even-cycle-moment-obstruction-agent39.md) and [the excess-eleven manuscript](even-cycle-excess11-agent39.md). No independent reviewer or external novelty assessment yet.

**Theorem.** For every even cycle with finite lists of size at least two in a torsion-free abelian group, the proper cyclic sumset satisfies `|C| >= E+1` for every odd excess `E <= 13`, where `E=sum_i(|A_i|-2)`.

The earlier results settle every E <= 11. We only need E=13. The unresolved E=12 does not intervene: take a shortest counterexample within the family of odd excess <=13. Deletion of adjacent identical lists of size m reduces E by exactly 2(m-2), hence preserves odd parity; the shortened problem is still in the family. The deletion extension lemma therefore rules out adjacent identical lists exactly as in the earlier proof. The flexible-edge reduction rules out three successive binary lists, and the two-large theorem rules out profiles with at most two nonbinary lists. The cyclic composition enumeration, trace test, mandatory binary-pair flexible cuts, and rotation/reversal canonicalization are unchanged. Consequently the E=13 portion of the earlier finite enumeration is sufficient even without settling E=12.

The exact parity-compressed enumeration gives 25,165,763 raw profiles (before canonicalization), 482 compressed zero-trace profiles, and 284 distinct residual profiles after mandatory-cut tests. For each of the 284, the rational linear moment system has a strictly positive variable (one list variance or the centered target second moment) identically zero on its nullspace. This alone contradicts the assumed failure `|C|=E`. No rank-one nonlinear elimination or numerical tolerance is used at E=13.

The executable [certificate](../sims/sun_moment_odd_excess39.py) reconstructs all profiles and all exact rational moment systems from scratch. Local exact runs completed 284/284 linear certificates. The certificate checks every nullspace basis vector, so the zero-variable conclusion is exact. The push-triggered workflow `.github/workflows/agent39-sun-odd-excess.yml` replays the full census and the 284 certificates.

**Scope:** E=12 and even E>12 are not settled by this argument. Odd E>13 is not claimed. The result is a further partial theorem toward the unrestricted torsion-free even-cycle bound, not an additional solution count for the already-disproved original conjecture.
