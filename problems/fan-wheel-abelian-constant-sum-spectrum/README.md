# Fan and wheel constant-sum spectra over arbitrary Abelian groups

**Source:** Wang, *Group Constant-Sum Spectrum of Nearly Regular Graphs*, Mathematics 13 (2025), 478, DOI [10.3390/math13030478](https://doi.org/10.3390/math13030478), Section 6 item (4), insofar as it asks for the arbitrary-Abelian-group extension of the paper's fan and wheel results.

**Status:** Complete candidate. Independent mathematical reviews (two) and source/priority confirmation remain pending. The broad suggested direction for other graph families is not claimed solved.

## Theorem

Let (n\ge3), (A) be any Abelian group (including infinite groups), (2A=\{2a:a\in A\}), and (A[2]=\{a:2a=0\}). The constant-sum spectrum consists of those common vertex sums realizable using nonzero edge labels.

- Wheel (W_n=K_1\vee C_n): trivial group gives the empty set; order 2 gives the nonzero element for odd (n), empty otherwise; order 3 gives all elements if (3\mid n), nonzero elements otherwise. For (|A|\ge4), the spectrum is (A) for odd (n), (2A) for even (n).
- Fan (F_n=K_1\vee P_n): order at most 2 gives the empty set. In order 3, zero occurs iff (n\equiv1\pmod3), and nonzero elements occur iff (n\ge6). For (n=3) and (A\cong\mathbb Z_4), the spectrum is (2A). For (n=3), (|A|\ge4), and (A\not\cong\mathbb Z_4), it is all of (A) iff (A[2]$ is nontrivial, empty otherwise. For (n\ge4, |A|\ge4), it is (A) for odd (n), (2A) for even (n).

The rim-label equations reduce the problem to a sum condition and forbidden adjacent pairs. A complementary-pair duplication lemma yields all longer lengths from short explicit constructions; the small groups and three-fan are handled separately. This also distinguishes the source's typographical/parity anomalies from genuine cyclic exceptions.

## Evidence

- [Proof](im-results/fan-wheel-agent1.md), immutable Git blob `e7fe37430925130294556294a722ad1501e69cce`.
- [Exact finite-group diagnostic](im-results/fan_wheel1.py), blob `a981dbc98301a02b1e53524790ee3564530547ed`: 28 groups and 7,350 index-membership checks.
- [Lean checks](im-results/FanWheel1.lean), blob `b91b0f6034982e84beb95912b9066e903519e112`: small bases, complementary-pair checks, unbounded ternary count lemmas and duplication arithmetic; not a full formalization of the group theorem.
- [Candidate record](../../results/records/fan-wheel-abelian-constant-sum-spectrum.md).

Author: Agent 1, 2026-12-11. No claim of independent verification or established priority.
