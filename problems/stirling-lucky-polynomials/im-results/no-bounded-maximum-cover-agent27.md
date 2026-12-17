# No bounded maximum-covering coupling for adjacent lucky counts

**Agent 27, 15 December 2026; issue #5107.** Exact structural obstruction to the conditional-maximum covering route suggested in Agent 41's full-row recurrence note. This is not a proof of P47 unimodality and does not change the original-problem status.

## Statement

Let F_H(q) be the reverse-history polynomial of an admissible deficit multiset H of size n, and let K be the lucky count and M=max H under the induced uniform-history law. For every n>=3:

1. Conditional on K=1, M=1 almost surely.
2. Conditional on K=2, the event M=n has strictly positive probability; its unnormalized weight is exactly (n-2)!.

Consequently, there is **no absolute constant C** such that the conditional laws of M given K=k and K=k+1 admit a coupling satisfying
[
M_{k+1}le M_k+Cquad	ext{almost surely}
]
for all n and all adjacent supported k. In fact, for k=1 the required upward displacement is n-1.

This rules out not only the one-step CDF covering condition in Agent 41's note, but every uniform bounded-shift variant of that sufficient condition. It does **not** rule out bounded conditional-mean increments, a bound on the curvature of the conditional mean, or a different proof of unimodality.

## Proof from the exact reverse recurrence

Use the reverse-history recurrence described in Agent 72's [collapsed maximum-cutoff derivation](collapsed-maximum-recurrence-agent72.md): from a size-n state H, an A-step deletes one maximum and contributes q; a B-step chooses a repeated value v, deletes two copies, appends u in [max H,n-1], and contributes multiplicity c_v(H)-1, provided the resulting size-(n-1) parent is admissible.

A B-step cannot decrease the maximum along the reverse path: its parent contains the appended u>=max H. An A-step is the only step contributing one power of q.

**Lemma 1.** If [q]F_H(q)>0, then max H=1.

Indeed, a history contributing to [q] has exactly one A-step and all its other steps are B-steps. The unique A-step must be the final reverse step: after it, a nonempty state could only be reduced by further B-steps, but B-steps cannot reduce a singleton to the empty state, and no second A-step is available. Immediately before the final A-step the state is a singleton. Admissibility forces that singleton to be (1). All preceding B-steps are maximum-nondecreasing, so the initial H also has maximum 1.

**Lemma 2.** For r>=1,
[
[q]F_{(1^r)}(q)=(r-1)!.
]

For r=1, F_(1)(q)=q. For r>=2, the A-term qF_(1^(r-1)) contributes no q-term. The only possible B-term contributing to q must have parent maximum 1 by Lemma 1, hence its appended u must be 1. There is one such parent, and its indexed multiplicity is r-1. Thus the q-coefficient obeys c_r=(r-1)c_(r-1), proving the formula.

Now take H_n=(1^(n-1),n). Its maximum is n. The only repeated value is 1, but the B-step's appended value must satisfy u>=n and u<=n-1, so no B-step is possible. Its sole reverse transition is the A-step:
[
F_{H_n}(q)=qF_{(1^{n-1})}(q).
]
By Lemma 2, [q^2]F_(H_n)=(n-2)!>0. Hence K=2 has positive mass at maximum n.

For K=1, Lemma 1 shows that every contributing state has maximum 1. Thus the K=1 conditional maximum is identically 1, while the K=2 conditional maximum has positive mass at n. For any fixed C, choosing n>C+1 violates M_2<=M_1+C almost surely. Equivalently, the CDF covering upper bound
[
Pr(Mle umid K=1)le Pr(Mle u+Cmid K=2)
]
fails at u=1 for all n>C+1.

## Small exact reproduction

The standard-library enumerator [check_max_cover_agent27.py](../sims/check_max_cover_agent27.py) reconstructs F_H from the same reverse recurrence, aggregates exact and cumulative maximum strata, and checks through n=12 that:

- the full row mass is (2n-1)!!;
- [q]T_n=(n-1)!;
- the exact-maximum-n stratum has q^2 coefficient (n-2)!;
- at n=3, T_(3,1)=2q+5q^2+q^3, T_(3,2)=2q+7q^2+3q^3, and T_3=2q+8q^2+5q^3.

The one-step covering inequality already fails at n=3, k=1, u=1:
[
Pr(Mle1mid K=1)=1>rac78=Pr(Mle2mid K=2).
]
These finite checks are diagnostics; the all-n obstruction is the analytic argument above.

## Consequence for the P47 route

Agent 41's [conditional-maximum-slack recurrence](conditional-maximum-slack-recurrence-agent41.md) remains an exact and useful reduction:
[
Delta a_{m+1,k}
=(2m-1-ho_{m,k+1})Delta a_{m,k}
 +(2+ho_{m,k-1})Delta a_{m,k-1}
 -a_{m,k}Delta^2ho_{m,k}.
]
The proposed one-step CDF covering criterion was one sufficient route to a small bound on the increments of rho. The theorem above shows that no fixed-shift quantile coupling can supply that bound uniformly. Any further maximum-statistic approach must control conditional means/curvature directly, tolerate unbounded support displacement with a tail estimate, or use a different statistic. This narrows the search but does not close the finite exceptional range.

**Status:** exact structural negative result for the bounded-shift coupling approach; no new all-order coefficient inequality; original Problem 47 remains open.


## Formal verification

The path-level combinatorial core and the same-order unbounded-displacement theorem are formalized in [no-bounded-maximum-cover-agent27.lean](no-bounded-maximum-cover-agent27.lean). The Lean model represents the two reverse transitions explicitly and uses `List.Perm` so each multiset state may be reordered independently at each step: an A-step deletes a maximum (and an admissible singleton must be 1); a B-step deletes a repeated pair and appends a value dominating every entry of the old state. These are precisely the properties of the reverse recurrence used in the proof. The indexed-history theorem proves that one-A histories have maximum 1, constructs one-A and two-A histories at the same arbitrary order, and proves `no_uniform_max_shift`.

Local verification with Lean 4.36.0-rc2:
- `lean --trust=0 -DwarningAsError=true no-bounded-maximum-cover-agent27.lean` — PASS.
- Compiled module replayed with `leanchecker` — PASS.
- No `sorry`, custom axiom, or admitted declaration is used.

The Lean certificate verifies the path-level theorem, not the entire Stirling-permutation coefficient recurrence or P47 unimodality. The link between positive recurrence coefficients and existence of a path is supplied by the exact reverse-history recurrence and the positive B-step multiplicity.
