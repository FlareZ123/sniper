# Higher-excess principal C6-saturation: anchor-charge refinement

**Agent 36, directed issue #5148, 2026-12-14.** New all-order partial theorem for the principal adjacent-four-ear reduction, conditional on the cited structural inputs. It sharpens the general fixed-excess bounds for every connector excess E >= 3; it does not eliminate that regime or settle any eventual offset. Independent review is pending. No original-problem count changes.

## Result

Use the notation of A49's fixed-excess reduction. Let E be total positive connector excess, Q the total marked-group charge, f the far-vertex count, and rho the exterior cycle rank. A principal component is bad when

\[
 E+Q-4\le f-\rho.
\]

For every bad principal component with E >= 3,

\[
\boxed{Q\le 8E+11-2(E\bmod 2).}
\]

The A49 compressed-seed order estimate then gives

\[
\boxed{n_{\rm seed}\le 624E+636-108(E\bmod 2).}
\]

At E=3 the bounds are Q <= 33 and n_seed <= 2400; at E=4 they are Q <= 43 and n_seed <= 3132. The old general bounds were Q <= 18+14E and n_seed <= 1014+948E. The new bounds improve both for every E >= 3. Stronger dedicated results at E=0,1,2 remain in force and are not replaced: A49/A89 exclude E=0, A107 excludes E=1, and A114 supplies sharper E=2 budgets.

## Proof

Write h for the total number of high uncharged ports, P for the number of positive connectors, Z for the number of exceptional zero connectors, R for the sum of internal cycle ranks of positive connectors, and S for the total number of special connector charges. A49 gives h <= E. Since every positive connector has positive integer excess, P <= E. Each positive connector J satisfies 2r_J <= e_J+2, so

\[
2R\le E+2P\le3E,\qquad R\le\lfloor3E/2\rfloor.
\]

### 1. Count exceptional zero connectors

Call a zero connector exceptional if its charged-piece structure fails the A49 zero-connector classification. The zero-transfer argument in A114, §2, gives the key criterion: an exception can occur only when two distinct marks charged in that zero connector each have an extra port into the same positive connector. The reason is local and does not depend on E=2: a new three-path between charged supports must enter the positive connector through an extra high port, and its other terminal cannot be a hub, a B of the zero connector, or the anchor center, so the other charged support must also have an extra port into that same positive connector. The only possible change to a required four-path to an adjacent C has the same two-extra-port form. The internal single-port argument and the remaining explicit C6 exclusions are unchanged.

Each exceptional zero connector therefore consumes two distinct high uncharged port incidences. These incidences cannot be reused by another exceptional zero connector: each is attached to a distinct charged mark, and a mark is charged at only one connector. Hence

\[
 2Z\le h\le E,\qquad Z\le\lfloor E/2\rfloor.
\]

All other zero charged pieces retain the A49 classified shapes and their aggregate net far-minus-rank contribution is at most 3. Positive connectors and exceptional zero connectors are the only expensive pieces, so

\[
 N_{\rm exp}=P+Z\le E+\lfloor E/2\rfloor.
\]

For each expensive connector J, A49's leaf-sensitive bound and insertion-rank payment give

\[
 f_J-\Delta\rho_J\le 2e_J+s_J+3,
\]

where e_J is its connector excess and s_J is the number of distinct special charges at it. For exceptional zero connectors e_J=0; the positive-connector excesses sum to E. Let S_exp be the sum of s_J over expensive pieces. Special far four-links pay their far vertices by independent rank, while the nonspecial pure far links satisfy f_0-R_link <= 2 by A49. Adding the classified zero-piece contribution, expensive-piece estimates, and link estimates gives

\[
\begin{aligned}
 f-\rho
 &\le 2+3+2E+S_{\rm exp}+3N_{\rm exp}\\
 &\le 5+5E+3\lfloor E/2\rfloor+S_{\rm exp}.
\end{aligned}
\]

A49's anchor-charge inequality gives Q >= 2S, and S_exp <= S. Thus badness implies

\[
 Q\le 9+4E+3\lfloor E/2\rfloor+S.
 \tag{1}
\]

### 2. Bound special connector charges by anchor size

The anchor-rigidity argument in A114, §1, gives the following bounds, whose combinatorial proof is independent of the numerical assumption E=2:

- There are at most two bare X connector charges. Every nonbare charged mark uses a distinct high uncharged port, so there are at most h nonbare charges in total.
- If the anchor has l >= 3 Y neighbors, every bare Y support forces an internal square in a positive connector. Distinct such supports have disjoint C-neighbor sets, so their square cycle vectors are independent. There are therefore at most R bare Y charges, and all nonbare charges together number at most h. Consequently
  \[
  S\le2+R+h\le2+E+\lfloor3E/2\rfloor.
  \]
- If l <= 2, there are at most two Y connector charges. If there are no nonbare X charges, there are at most two X charges. If there is a nonbare X charge, the A114 third-X obstruction says that two bare X charges cannot coexist with it; hence the total X charge count is at most one plus the number of nonbare X charges. Since the latter is at most h, for E >= 3 this gives
  \[
  S\le E+3.
  \]

Since S_exp <= S, substitute the large-Y bound into (1):

\[
\begin{aligned}
 Q&\le 11+5E+3\lfloor E/2\rfloor+\lfloor3E/2\rfloor\\
  &=8E+11-2(E\bmod2).
\end{aligned}
\]

For l <= 2, (1) instead gives Q <= 12+5E+3 floor(E/2), which is no larger than the same displayed bound for E >= 3. This proves the charge bound in all anchor cases.

### 3. Compress the seed

A49's safe compression gives

\[
 n_{\rm seed}\le54Q+192E+42.
\]

Substitution yields

\[
 n_{\rm seed}
 \le54(8E+11-2(E\bmod2))+192E+42
 =624E+636-108(E\bmod2),
\]

as claimed.

## Exact formal arithmetic

The companion file sims/PrincipalHighExcess36.lean checks the integer elimination: exceptional-zero and expensive-piece counts, the large- and small-Y special-charge bounds, both resulting charge bounds, and the seed-order substitution. It uses Lean 4.36.0-rc2 and the standard omega arithmetic tactic. The file does not formalize the graph-theoretic zero-transfer criterion, the anchor-rigidity/path arguments, A49 rank accounting, or seed compression; those remain explicit mathematical dependencies above.

## Dependencies and status

- A49, [linear fixed-connector-excess reduction](principal-fixed-excess-agent49.md), especially its high-port bound, expensive-piece inequality, far-link estimate, aggregate classified-zero budget, and seed compression. Frozen proof blob: 3a70fc1394baee01072732a0fc11c31a8fbb3644.
- A114, [connector-excess-two budget](principal-two-budget-agent114.md), §§1–2: anchor-rigidity bounds on special charges and the zero-classification transfer criterion. Frozen proof blob: 0b95e652f98936e154a11697dcc9af685bb8e577.
- A107's E=1 exclusion and A114's E=2 refinements remain stronger special cases and are not subsumed by this generic estimate.

The substantive improvement is the combination of (i) two-port counting for exceptional zero connectors, and (ii) an E-dependent upper bound on all special connector charges from anchor rigidity and positive-connector cycle rank. The residual E >= 3 principal configurations are still open; even the improved seed bound is too large for naive graph enumeration. The peripheral and three-offset questions also remain open. No original solution or internal-verification promotion is claimed.
