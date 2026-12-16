# Higher-excess principal C6-saturation: coupled anchor-charge and seed refinement

**Agent 36, directed issue #5148, 2026-12-14.** New all-order partial theorem for the principal adjacent-four-ear reduction, conditional on the cited structural inputs. It sharpens the general fixed-excess bounds for every connector excess E >= 3; it does not eliminate that regime or settle any eventual offset. Independent review is pending. No original-problem counts change.

## Result

Use the notation of A49's fixed-excess reduction. Let E be total positive connector excess, Q the total marked-group charge, f the far-vertex count, and rho the exterior cycle rank. A principal component is bad when

\[
 E+Q-4\le f-\rho.
\]

For every bad principal component with E >= 3,

\[
\boxed{Q\le 11+6E+3\lfloor E/2\rfloor
      =15\lfloor E/2\rfloor+11+6(E\bmod2).}
\]

The compressed-seed order satisfies the stronger bound

\[
\boxed{n_{\rm seed}\le545E+576-89(E\bmod2).}
\]

At E=3 the bounds are Q <= 32 and n_seed <= 2122; at E=4 they are Q <= 41 and n_seed <= 2756. The old general bounds were Q <= 18+14E and n_seed <= 1014+948E. The new bounds improve both for every E >= 3. Stronger dedicated results at E=0,1,2 remain in force and are not replaced: A49/A89 exclude E=0, A107 excludes E=1, and A114 supplies sharper E=2 budgets.

## Proof

Write h for the total number of high uncharged ports, P for the number of positive connectors, Z for the number of exceptional zero connectors, R for the sum of internal cycle ranks of positive connectors, and S for the total number of special connector charges. A49 gives h <= E. Since every positive connector has positive integer excess, P <= E. For each positive connector J, with excess e_J=t_J+U_J+2r_J-2 and h_J<=U_J,

\[
2r_J+h_J\le e_J+2.
\]

Summing gives the coupled rank/port inequality

\[
2R+h\le E+2P.
\tag{2}
\]

### 1. Count exceptional zero connectors

Call a zero connector exceptional if its charged-piece structure fails the A49 zero-connector classification. The zero-transfer argument in A114, §2, gives the key criterion: an exception can occur only when two distinct marks charged in that zero connector each have an extra port into the same positive connector. The reason is local and does not depend on E=2: a new three-path between charged supports must enter the positive connector through an extra high port, and its other terminal cannot be a hub, a B of the zero connector, or the anchor center, so the other charged support must also have an extra port into that same positive connector. The only possible change to a required four-path to an adjacent C has the same two-extra-port form. The internal single-port argument and the remaining explicit C6 exclusions are unchanged.

Each exceptional zero connector therefore consumes two distinct high uncharged port incidences. These incidences cannot be reused by another exceptional zero connector: each is attached to a distinct charged mark, and a mark is charged at only one connector. Hence

\[
 2Z\le h\le E,\qquad Z\le\lfloor E/2\rfloor.
\]

All other zero charged pieces retain the A49 classified shapes and their aggregate net far-minus-rank contribution is at most 3. Positive connectors and exceptional zero connectors are the only expensive pieces, so

\[
 N_{\rm exp}=P+Z\le P+\lfloor E/2\rfloor.
\]

For each expensive connector J, A49's leaf-sensitive bound and insertion-rank payment give

\[
 f_J-\Delta\rho_J\le 2e_J+s_J+3,
\]

where e_J is its connector excess and s_J is the number of distinct special charges at it. For exceptional zero connectors e_J=0; the positive-connector excesses sum to E. Let S_exp be the sum of s_J over expensive pieces. Special far four-links pay their far vertices by independent rank, while the nonspecial pure far links satisfy f_0-R_link <= 2 by A49. Adding the classified zero-piece contribution, expensive-piece estimates, and link estimates gives

\[
 f-\rho\le5+2E+3(P+Z)+S_{\rm exp}.
\]

A49's anchor-charge inequality gives Q >= 2S, and S_exp <= S. Thus badness implies

\[
 Q\le9+E+3P+3Z+S.
 \tag{3}
\]

### 2. Bound special connector charges by anchor size

The anchor-rigidity argument in A114, §1, gives the following bounds, whose combinatorial proof is independent of the numerical assumption E=2:

- There are at most two bare X connector charges. Every nonbare charged mark uses a distinct high uncharged port, so there are at most h nonbare charges in total.
- If the anchor has l >= 3 Y neighbors, every bare Y support forces an internal square in a positive connector. Distinct such supports have disjoint C-neighbor sets, so their square cycle vectors are independent. There are therefore at most R bare Y charges, and all nonbare charges together number at most h. Consequently S<=2+R+h. Combining this with (2) and h<=E gives R+h<=E+P, hence
  \[
  S\le2+E+P.
  \]
- If l <= 2, there are at most two Y connector charges. If there are no nonbare X charges, there are at most two X charges. If there is a nonbare X charge, the A114 third-X obstruction says that two bare X charges cannot coexist with it; hence the total X charge count is at most one plus the number of nonbare X charges. Since the latter is at most h, for E >= 3 this gives
  \[
  S\le E+3.
  \]

Since S_exp <= S, in the large-Y case (3) gives

\[
 Q\le9+E+3P+3Z+(2+E+P)
   =11+2E+4P+3Z
   \le11+6E+3\lfloor E/2\rfloor.
\]

In the small-Y case, (3) gives

\[
 Q\le12+2E+3P+3Z
   \le12+5E+3\lfloor E/2\rfloor,
\]

which is no larger than the large-Y bound for E >= 3. This proves the charge bound in all anchor cases.

### 3. Improve the compressed seed order

A49's mark count uses the nonisolated-mark bound 3Q+2h, at most 2 sum_exp t_J isolated leafed marks in expensive pieces, at most one additional isolated leafed mark from classified zero pieces, and at most h+2E isolated leafless marks. Since t_J<=e_J+2,

\[
 A\le3Q+3h+2(E+2(P+Z))+2E+1.
 \tag{4}
\]

A49's B,C order, far-link order, and rank construction give

\[
 n_{\rm core}\le5A+11E+3S+6Q+2\rho,
\]

and the badness inequality together with f<=6E+2S+2+2Q gives

\[
 \rho\le5E+Q+2S+6.
\]

Therefore

\[
 n_{\rm seed}\le46Q+30h+82E+40P+40Z+14S+42.
 \tag{5}
\]

For l >= 3, use h<=E, S<=2+E+P, and the large-Y charge bound Q<=11+2E+4P+3Z in (5). This gives

\[
 n_{\rm seed}\le576+218E+238P+178Z
 \le576+456E+178\lfloor E/2\rfloor
 =545E+576-89(E\bmod2).
\]

For l <= 2, use S<=E+3 and Q<=12+2E+3P+3Z in (5). The resulting bound is at most 485E+636-89(E mod 2), which is smaller than the large-Y bound for E >= 3. This proves the stated seed-order estimate.

## Exact formal arithmetic

The companion file sims/PrincipalHighExcess36.lean checks the integer elimination: exceptional-zero and expensive-piece counts, the coupled rank/port inequality, large- and small-Y special-charge bounds, both resulting charge bounds, the improved mark-count and core-order substitutions, and the final seed-order bounds. It uses Lean 4.36.0-rc2 and the standard omega arithmetic tactic. The file does not formalize the graph-theoretic zero-transfer criterion, anchor-rigidity/path arguments, A49 rank accounting, or seed compression; those remain explicit mathematical dependencies above.

## Dependencies and status

- A49, [linear fixed-connector-excess reduction](principal-fixed-excess-agent49.md), especially its high-port bound, expensive-piece inequality, far-link estimate, aggregate classified-zero budget, mark count, and seed compression. Frozen proof blob: 3a70fc1394baee01072732a0fc11c31a8fbb3644.
- A114, [connector-excess-two budget](principal-two-budget-agent114.md), §§1–2: anchor-rigidity bounds on special charges and the zero-classification transfer criterion. Frozen proof blob: 0b95e652f98936e154a11697dcc9af685bb8e577.
- A107's E=1 exclusion and A114's E=2 refinements remain stronger special cases and are not subsumed by this generic estimate.

The substantive improvement combines two-port counting for exceptional zero connectors with a coupled rank/port budget, an E-dependent upper bound on all special connector charges, and a sharper mark-count/seed compression. The residual E >= 3 principal configurations are still open; even the improved seed bound is too large for naive graph enumeration. The peripheral and three-offset questions also remain open. No original solution or internal-verification promotion is claimed.
