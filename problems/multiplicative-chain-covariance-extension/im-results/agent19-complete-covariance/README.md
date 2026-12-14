# Repeated-chain normalized covariance counterexample

## Mathematical content

The explicit sequence is `c(1) = 1`, `c(4) = c(6) = 1/2`, and `c(q) = 0` at every other natural argument. Its value at zero is irrelevant because every tested index is positive.

The final declaration `CovarianceCounterexample19.twoSupportCounterexample` asserts, in one theorem, that this sequence passes every finite divisibility-chain quadratic-form test and has no positive semidefinite covariance completion. Chains have arbitrary finite length. Repetitions are permitted, and the final chain hypothesis requires only adjacent divisibility. All scalar coefficient vectors are quantified. The completion hypothesis quantifies every entry of an arbitrary symmetric kernel on positive integers; it prescribes entries only when the smaller integer divides the larger.

The coefficient domain is an arbitrary linearly ordered field, expressed through Lean core's `Lean.Grind.Field`, order-law and `Lean.Grind.OrderedRing` classes. No numerical approximation, finite chain-length restriction, stationarity, Gaussianity, or unknown-entry restriction is assumed.

## Chain positivity

For a finite family of positive integer indices, the proof first aggregates coefficients belonging to equal integer values. It proves exact finite-sum transport through these fibers, so repeated indices do not need an informal reduction. The family theorem is slightly stronger than the final chain statement: it permits any enumeration of any finite pairwise divisibility-comparable family.

On the distinct integer values present, put a directed edge from `a` to `b` when `b = 4a` or `b = 6a`. At most one outgoing edge is possible, because `4a` and `6a` are incomparable under divisibility. At most one incoming edge is possible for the same arithmetic reason, proved directly by natural-number cancellation. These facts are derived from the literal integer relations, without a prime-factor rank hypothesis.

For the doubled kernel, its quadratic form is

\[
2\sum_a y_a^2+2\sum_{a\to b}y_ay_b.
\]

The edge-square sum `sum (y_a + y_b)^2` is nonnegative. The sums of source squares and target squares are each at most `sum y_a^2`, using the one-outgoing and one-incoming bounds. The displayed quadratic form is therefore nonnegative. A proved doubling identity transfers this to the literal normalized half-correlation kernel. Adjacent divisibility is converted to all-pairs divisibility by induction.

## No completion

The obstruction uses the twelve positive integer indices

`2, 3, 12, 18, 72, 108, 432, 648, 2592, 3888, 15552, 23328`.

For the doubled prescribed kernel, the sum of two fully expanded quadratic forms is exactly `-948703011976`. Every coefficient attached to an unspecified incomparable pair cancels. The theorem quantifies the putative kernel before expanding these forms, so this is a universal non-completion theorem, rather than a check of one arbitrary filling of the unspecified entries. Full positive semidefiniteness would force both forms to be nonnegative and contradict their negative sum. A proved kernel-doubling bridge transfers the contradiction to variance one and literal correlations one-half.

## Formal statement audit

The independent expected proposition expands the explicit sequence, all positivity and adjacent-divisibility hypotheses, every finite quadratic-form quantifier, and the entire existential completion predicate. Only the ordinary recursive finite-sum operator remains a source-defined primitive. The strict audit checked the bare theorem constant at an independent symbolic universe parameter, replayed its compiled module through the standard Lean kernel, and checked its complete transitive axiom list. The only axioms are `propext`, `Classical.choice`, and `Quot.sound`.

The translation from the covariance question to a PSD-completion obstruction uses the usual mathematical fact that covariance matrices of a real process are positive semidefinite. Probability spaces and random variables are not defined in this Std-only file. The finite covariance consistency obstruction itself, including all positive integer indices and unknown covariance entries, is formalized.

The complete audit passed in [GitHub Actions run 49325600626](https://github.com/FlareZ123/sniper/actions/runs/49325600626), with status `statements-match-within-allowlist`. Compilation took 6.599 seconds, standard-kernel replay 1.868 seconds, the named axiom audit 0.315 seconds, and the exact statement check 0.916 seconds. Both source and reviewer statement-dependency traversals finished with an empty frontier. The expanded reviewer type refers to only the recursive finite sum; the theorem's two source predicates are fully expanded in the checked expected proposition.

Exact immutable source pins:

- Commit: `0b203eb2b9522a3338066a7a9b82fb6b093f9080`.
- Source: `problems/multiplicative-chain-covariance-extension/sims/CovarianceCounterexample19.lean`.
- Git blob: `b5c49ec9e7ab44c98d149f9ea594532725fe3ab3`.
- Source SHA-256: `2a6665b58d77408ae99711f2669e7337342b2f4d4c862c627f0d5ca2deea5a2c`.
- Expected statement SHA-256: `2b7bf7da9694164bae55475767b20dfc4040c153793fdf7464fae676cea6d4f8`.
- Lean: `4.36.0-rc2`, official build commit `b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a`.
- Artifact: `lean-audit-49325600626-1`, ID `16771924968`.
- Artifact digest: `sha256:c960f0349054adb6749aa6c263e9c7a2175c975b2f2b0008e996347687c93ccf`.

The preserved `statement-manifest.json` and `named-manifest.json` record the exact checks. The expected proposition is tracked at `sims/expected-complete19.json` in the same source commit.
