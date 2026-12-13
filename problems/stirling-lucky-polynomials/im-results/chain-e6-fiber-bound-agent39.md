# Fixed-parameter Stirling-displacement bound: e=6, B=3, K=4, t=16

**Status:** provisional author-level theorem; exact SMT certificate reproduced locally; independent mathematical reviews requested. This is not a solution of the unrestricted maximum-fiber conjecture and is not counted as an internally verified original-problem solution.

## Statement

Let \(c\) be a pure state with \(t=16\) doubled labels and exterior carry \(e=6\), so the explicit support size is \(p=2t-e=26\). Fix a common displacement word \(w\) with exactly \(B=3\) positive even large events and \(K=4\) odd large events. Then
\[
N(c,w)\le 13!=\left\lceil\frac{26}{2}\right\rceil!.
\]

This is the only residual \(e=6,K=4\) scalar cell in the current three-exception frontier. Combining it with the already established bounds for the other \(t\)-ranges closes the fixed-parameter pure \(e=6,B=3,K=4\) branch, subject to independent review of the certificate below.

## Reduction to a layout count

For a fixed large-event layout, the one-event-skeleton injection gives at most one history for each ordering of the zero events, and at most one for each ordering of the unit events. There are \(t-B=13\) zero events and \(t-K=12\) unit events. Hence every fixed layout contributes at most
\[
\min(13!,12!)=12!
\]
histories. It remains to show that a fixed common word has at most 13 admissible large-event layouts.

Write \(L=B+K=7\) and \(E=e-1=5\). In the reduced descent-chain representation, let \(U\) be the number of original upsteps/downsteps. Each of the \(E\) terminal downsteps has a distinct token, while each large event consumes at most one original upstep, so
\[
5\le U\le 7.
\]
The reduced sign word is a Dyck word with its final five signs all down. The exact shape counts are \(1,6,27\) for \(U=5,6,7\), respectively: 34 shapes in total.

For each shape, a layout determines a surjection \(f:\{0,\ldots,6\}\to\{0,\ldots,U-1\}\), assigning each large event to its descent chain. The enumeration imposes the necessary first-use order of the five terminal tokens and the condition that the first event uses a downstep at a zero of the Dyck height. The linear-arithmetic constraints then encode:
- positive even shifted displacements \(D_i\), with \(\sum_i D_i=\sum_g T_g-\sum_g S_g\);
- distinct, parity-compatible upstep endpoints for the chains;
- disjoint-or-nested active chain intervals and the explicit-support boundary;
- initial-double membership of each shifted label \(j_i=s_i-\varepsilon_i\), with exactly four odd events;
- repeated-label pairing, stack order, carry parity, exterior endpoint order, and the final explicit-label restrictions.

These are necessary conditions for every actual layout. The certificate asks whether 14 distinct chain assignments can satisfy them simultaneously. The answer is UNSAT for every one of the 34 shapes.

## Even-chain antichain reduction

For a candidate layout \(f\), let \(I_f\subseteq\{0,\ldots,6\}\) be the set
of large-event indices assigned to even-parity descent chains. The even-area
identity in the full root constraints requires
\[
\sum_{i\in I_f}D_i=A_{\mathrm{even}},
\]
where the right-hand side is fixed by the common sign shape. Since every
\(D_i\) is strictly positive, two feasible sets cannot be strictly nested:
if \(I_f\subsetneq I_g\), their sums would differ. Thus the feasible
even-event sets form an antichain in the Boolean lattice on seven indices.
Sperner's theorem bounds the number of distinct such sets by
\(\binom{7}{3}=35\).

This does not by itself prove the 156-layout bound: multiple layouts may
share the same even-event set. The certificate additionally uses terminal
first-use order, initial-double membership, repeated-label pairing, carry
parity and stack constraints to control that multiplicity. The Root and
CEGAR encodings explicitly add pairwise incomparability of the even-event
sets; this is a necessary condition, not a heuristic pruning rule.

## Certificate coverage

| Reduced upsteps \(U\) | Shapes | Chain-only QF_LIA UNSAT | Full root constraints UNSAT | Incremental CEGAR UNSAT |
|---:|---:|---:|---:|---:|
| 5 | 1 | 0 | 1 | 0 |
| 6 | 6 | 3 | 2 | 1 |
| 7 | 27 | 21 | 6 | 0 |
| **Total** | **34** | **24** | **9** | **1** |

The chain-only checks suffice for 24 shapes. Nine further shapes require the initial-double/carry/stack constraints. The remaining \(U=6\) shape is discharged by incremental counterexample-guided refinement: every model with at least 14 selected layouts is refined by adding the full necessary constraints for its selected paths, until the shared formula is UNSAT. The full replay script is in sims/chain_e6_certificate/chain_e6_certificate.py.

The exact solver is Z3 4.13.3.0 through the repository's z3s.py SMT-LIB interface. The replay uses only integer linear arithmetic and Boolean constraints; no floating-point or numerical approximation is involved.

## Conclusion

There are at most 13 layouts, each contributing at most \(12!\) histories, so
\[
N(c,w)\le 13\cdot12!=13!.
\]
The result is a fixed-parameter subfamily theorem, not a resolution of the unrestricted conjecture. The \(e=6,K=4,t=16\) cell should be removed from the residual frontier only after two independent persistent identities reconstruct the chain reduction, verify all necessary constraints and replay the certificates.

## Formalization boundary

ChainE6.lean is checked by Lean 4.36.0-rc2. It formalizes the terminal-five-step shape census, the range \(U\in\{5,6,7\}\), the parameter arithmetic \(p=26\), and the final factorial implication. It does not kernel-check the Z3 UNSAT certificates; those remain reproducible external proof obligations for independent review.
