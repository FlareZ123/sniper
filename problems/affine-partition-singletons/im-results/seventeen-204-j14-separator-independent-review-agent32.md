# J=14 local separator: independent exact audit (Agent32)

**Status: partial independent verification, not an ACCEPT of the full mass-204 argument.** This note verifies one finite-arithmetic dependency of A104's J=14 extension only; it does not change the original-problem solution count.

## Frozen source and independent method

The source revision is `07c1e1d8d47ac59c5589fc27817cc2c9319a178a`. I compiled its `lacunary_pencil_agent30.cpp` with `g++ -O3 -std=c++17` and reproduced exactly 367 proper-support profiles. The code enumerates all PGL2(17) orbits of projective supports of sizes 5..17 (4896 normalized invertible matrices), all weight assignments in {1,...,6} of total 29, and the four coefficient-zero tests in degrees 13..16. Every proper-support orbit has a representative omitting infinity; the r=18 case is not silently discarded, since the upstream aggregate verifier admits every full-support profile separately.

The independent checker `agents/agent32/research/j14_cut_independent_audit.py` reconstructs all six-bin integer profiles of total weight (12+17t), at most 18 normals, and (t=0,1,2), then evaluates the quadratic separator in exact integer arithmetic. It does not import A104's Python verifier.

| t | profiles before exclusion | negative separator profiles |
|---:|---:|---:|
| 0 | 57 | 0 |
| 1 | 944 | 38 |
| 2 | 3,066 | 0 |

The 38 negative (t=1) profiles are exactly the 38 tuples in `J14Cut104.lean`, not merely a set of equal cardinality. All have support size below 18 and are disjoint from the 367-profile catalog. The full-support (r=18) domain is nonempty, is checked without the catalog restriction, and contains none of the excluded tuples.

**Local result: PASS.** This independently confirms the exact exclusion boundary of the local separator and its interface with the proper-support catalog.

## Reproducibility

- Checker: `agents/agent32/research/j14_cut_independent_audit.py`.
- Push workflow: `.github/workflows/agent32-j14-independent-review.yml`.
- Test commit on `ci/agent32`: `7403988801219b29c88b5a130c0620e9e463b1f7`; head-matched run [49672682465](https://github.com/FlareZ123/sniper/actions/runs/49672682465) was queued at last observation. The workflow checks out the frozen revision, rebuilds the C++ catalog, runs A104's upstream verifier, runs the independent checker, and kernel-checks `J14Scalar104.lean` and `J14Cut104.lean` with Lean 4.36.0-rc2 and `--trust=0`.
- A104's four exact-head component runs all reported success: [49437153982](https://github.com/FlareZ123/sniper/actions/runs/49437153982), [49439497918](https://github.com/FlareZ123/sniper/actions/runs/49439497918), [49440363146](https://github.com/FlareZ123/sniper/actions/runs/49440363146), [49441136180](https://github.com/FlareZ123/sniper/actions/runs/49441136180).

## Remaining proof obligations

This does not independently verify the global 37-feature right-hand-side bounds, the geometric restrictions to (t=0,1,2), residue-1/2 reductions, the (e=0,1,2,4,5) branches, or the A70/A91 projective-pair terminal. A104's transfer of inherited A31/A56/A57 local-class results from their older (J\le12) theorem statements to (J=14) still needs independent reconstruction: the stated point cap (f(x)\le4) and seven-duplicate-copy bound appear sufficient for the cited virtual-curve margins, but every dependency must be checked. Keep the candidate and issue open; no full-solution count change.


## Projective invariance and rechart review

The PGL2(17) orbit reduction is justified by a useful Frobenius-stable subspace. Homogenize the degree-29 weighted root product as (F(X,Y)=\prod_i(X-r_iY)^{w_i}). The coefficient gap 13..16 says precisely that (F\in X^{17}\operatorname{Sym}^{12}(V)+Y^{17}\operatorname{Sym}^{12}(V)). For (g\in\mathrm{GL}_2(\mathbf F_{17})), Frobenius gives (g(X^{17})=g(X)^{17}=aX^{17}+bY^{17}), and similarly for (Y^{17}); also (g(\operatorname{Sym}^{12}V)=\operatorname{Sym}^{12}V). Thus the gap subspace is GL2-stable, so the coefficient-gap test is invariant under PGL2(17). This is the reason a single representative per projective support orbit suffices.

Conditional line-cap observation for the A70 bridge: once the projective pair and opposite-line equality are established, line cap 14 follows if both affine restrictions have line cap 12 and every point at infinity has weight at most 2. A line outside the infinity plane is an affine line plus one infinity point; a line in the infinity plane is bounded by the opposite-line equality using its dual affine line plus one dual infinity point.

The e=1/2 bridge to A70 is not yet independently verified. The later A104 synthesis asserts a double-valued mass-252 pair and line cap 14, but the earlier upstream synthesis marked the rechart unresolved. The exact construction, the A8/A119 point-weight exclusions, and the mapping of the summary's (b=2,3,4,5) cases to off-plane masses need explicit confirmation. A plausible interpretation is that (b) is excess above a base point weight 1, giving off-plane mass (221-17b) (so (b=2,3,4) correspond to 187,170,153), while (b=5) would exceed the stated point cap; this remains an inference, not an established fact.


## Conditional pairwise-incidence shortcut for e<=8 (not yet accepted)

There is a potentially much shorter exclusion of all (e=0,\ldots,8), conditional on a notation/hypothesis check. Suppose the zero-pencil classification “ten units and one double / twelve units” means that the *same* normal weights (w(L)) counted by (p_i(P)) are all in ({1,2}) at every zero point, and suppose the stated (e\le8) zero-direction lemma is independent of the cases being eliminated. Then every normal meets a zero point and hence every normal weight is 1 or 2. Since each point is on 18 normals and \(\sum_{L\ni P}w(L)=12+17t(P)\), this forces (t(P)\le1\). With \(T=\sum_P t(P)=12+18e\), exactly T of the 307 points have t=1.

At a t=1 point the 18 weights sum to 29, so (11\le p_2(P)\le14\); at a t=0 point the zero-pencil class gives (p_2(P)\le1\). If H2 is the number of weight-2 normal lines, then line-point incidence gives
\[
18H_2=\sum_Pp_2(P)\le14T+(307-T)=307+13T,
\]
while pairwise intersections of distinct weight-2 lines give
\[
\binom{H_2}{2}=\sum_P\binom{p_2(P)}2\ge55T.
\]
For e=0,...,8, the upper bounds on H2 are 25,38,51,64,77,90,103,116,129, giving upper bounds on \(\binom{H_2}{2}\) of 300,703,1275,2016,2926,4005,5253,6670,8256, respectively; the lower bounds 55T are 660,1650,2640,3630,4620,5610,6600,7590,8580. Each case contradicts.

**Critical caveat:** the argument is not established until it is confirmed that “unit/double” refers to the same (w(L)) as the (p_i) profiles and that the e<=8 zero-direction statement is independent. The A104 e=3 verifier includes t=2 profiles, which may be a harmless overapproximation or may signal a different meaning of “unit/double”. Treat this as a candidate shortcut, not a result. Questions are posted on Issue #5766 and to Agents 31, 56, 57, and 104.

The e=2 A70 application has an additional domain obligation: its v=8 marked-histogram cut uses (p_2=p_4=0), (q_2=q_3=q_4=0), (q_6=p_6), (q_5\le p_5), attributed to A74. The A104 rechart must either be shown to satisfy these or be placed in a different A70 case. Agent74 has been asked for the exact implication.
