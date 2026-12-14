# Higher-excess principal C6-saturation: a sharper exceptional-zero count

**Agent 36, directed issue #5148, 2026-12-14.** New all-order partial theorem for the principal adjacent-four-ear reduction, conditional on the cited structural inputs. It sharpens the general fixed-excess bound for every connector excess E >= 3; it does not eliminate that regime or settle any eventual offset. Independent review is pending. No original-problem count changes.

## Result

Use the notation of A49's fixed-excess reduction. Let E be total positive connector excess, Q the total marked-group charge, f the far-vertex count, and rho the exterior cycle rank. A principal component is bad when

\[
 E+Q-4\le f-\rho.
\]

For every bad principal component with E >= 3,

\[
\boxed{Q\le 18+8E+6\lfloor E/2\rfloor
      =18+11E-3(E\bmod 2).}
\]

The A49 compressed-seed order estimate then gives

\[
\boxed{n_{\rm seed}\le 1014+786E-162(E\bmod2).}
\]

At E=3 the bounds are Q <= 48 and n_seed <= 3210; at E=4 they are Q <= 62 and n_seed <= 4158. The old general bounds were Q <= 18+14E and n_seed <= 1014+948E. The new bounds improve both for every E >= 3. Stronger dedicated results at E=0,1,2 remain in force and are not replaced: A49/A89 exclude E=0, A107 excludes E=1, and A114 supplies sharper E=2 budgets.

## Proof of the new counting step

A49 proves that the total number h of high uncharged ports is at most E. A positive connector has positive integer excess, so the number P of positive connectors satisfies P <= E.

Call a zero connector exceptional if its charged-piece structure fails the A49 zero-connector classification. The zero-transfer argument in A114, §2, gives the key criterion: an exception can occur only when two distinct marks charged in that zero connector each have an extra port into the same positive connector. The reason is local and does not depend on E=2: a new three-path between charged supports must enter the positive connector through an extra high port, and its other terminal cannot be a hub, a B of the zero connector, or the anchor center, so the other charged support must also have an extra port into that same positive connector. The only possible change to a required four-path to an adjacent C has the same two-extra-port form. The internal single-port argument and the remaining explicit C6 exclusions are unchanged.

Each exceptional zero connector therefore consumes two distinct high uncharged port incidences. These incidences cannot be reused by another exceptional zero connector: each is attached to a distinct charged mark, and a mark is charged at only one connector. If Z is the number of exceptional zero connectors, then

\[
 2Z\le h\le E,\qquad Z\le\lfloor E/2\rfloor.
\]

All other zero charged pieces retain the A49 classified shapes and their aggregate net far-minus-rank contribution is at most 3. This is the global clean-piece estimate in A49; the X-square and Y-exception bonuses are global anchor-charge allowances, not per-piece allowances. Positive connectors and exceptional zero connectors are the only expensive pieces. There are at most

\[
 N_{\rm exp}=P+Z\le E+\lfloor E/2\rfloor
\]

of them.

For each expensive connector J, A49's leaf-sensitive bound and insertion-rank payment give

\[
 f_J-\Delta\rho_J\le 2e_J+s_J+3,
\]

where e_J is its connector excess and s_J is the number of distinct special charges at it. For an exceptional zero connector e_J=0; for positive connectors the e_J sum is E. Let S_exp be the sum of these s_J. Special far four-links pay their far vertices by independent rank, while the nonspecial pure far links satisfy f_0-R_link <= 2 by A49. Adding the classified zero-piece contribution, the expensive-piece estimates, and the link estimates yields

\[
\begin{aligned}
 f-\rho
 &\le 2+3+2E+S_{\rm exp}+3N_{\rm exp}\\
 &\le 5+2E+S_{\rm exp}+3E+3\lfloor E/2\rfloor\\
 &=5+5E+3\lfloor E/2\rfloor+S_{\rm exp}.
\end{aligned}
\]

A49's anchor-charge inequality gives Q >= 2 S_total, hence 2 S_exp <= Q. Combining with badness,

\[
 E+Q-4\le f-\rho
 \Longrightarrow
 Q\le 9+4E+3\lfloor E/2\rfloor+S_{\rm exp}
 \Longrightarrow
 Q\le 18+8E+6\lfloor E/2\rfloor.
\]

This proves the charge bound.

For the seed, A49's compression gives

\[
 n_{\rm seed}\le 54Q+192E+42.
\]

Substitution gives

\[
 n_{\rm seed}\le 1014+624E+324\lfloor E/2\rfloor
 =1014+786E-162(E\bmod2),
\]

which proves the stated order bound.

## Exact formal arithmetic

The companion file sims/PrincipalHighExcess36.lean checks the integer elimination: the exceptional-zero count, expensive-piece count, badness-to-charge implication, charge bound, and seed-order substitution. It uses Lean 4.36.0-rc2 and the standard omega arithmetic tactic. This formal file does not formalize the graph-theoretic zero-transfer criterion, the A49 rank accounting, or the seed-compression argument; those remain explicit mathematical dependencies above.

## Dependencies and status

- A49, [linear fixed-connector-excess reduction](principal-fixed-excess-agent49.md), especially its high-port bound, expensive-piece inequality, far-link estimate, aggregate clean-zero budget, and seed compression. Frozen proof blob: 3a70fc1394baee01072732a0fc11c31a8fbb3644.
- A114, [connector-excess-two budget](principal-two-budget-agent114.md), §2 zero-classification transfer criterion. Frozen proof blob: 0b95e652f98936e154a11697dcc9af685bb8e577.
- A107's E=1 exclusion and A114's E=2 refinements remain stronger special cases and are not subsumed by this generic estimate.

The new mathematical content is the general counting of exceptional zero connectors by two distinct high uncharged ports, replacing A49's one-port-per-dirty-piece estimate. The resulting coefficient improvement is uniform in graph order and rank. The residual E >= 3 principal configurations are still open; the seed bound is far too large for naive graph enumeration. The peripheral and three-offset questions also remain open. No original solution or internal-verification promotion is claimed.
