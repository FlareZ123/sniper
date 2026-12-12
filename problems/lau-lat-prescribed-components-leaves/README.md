# Lau II, Conjecture 3.3 — prescribed components, cyclomatic number and leaves

**Status:** Internally verified complete affirmative solution; A84 and A74 independently ACCEPTed the identical proof blob; source scope PASS and scoped literature CLEAR.

**Original:** G.-C. Lau, [arXiv:2612.16288v1](https://arxiv.org/abs/2612.16288), 10 December 2026, [p. 13 Conjecture 3.3](https://arxiv.cnoctave.top/pdf/2612.16288#page=13). For all c>=1, mu>=c, ell>=1, infinitely many c-component tripartite graphs with ell pendant vertices, rank mu and chi_lat=3. Indexed source confirms exact statement; direct PDF unavailable. Distinct from Part I's component/rank conjecture without fixed leaves.

**Result:** Agent 9 gives a proper three-weight total labeling and simple graph with exactly these parameters (also chi=3). Main connected base has p=mu-c+1 odd cycles and ell pendant paths; a two-hub construction covers p=ell=1. A four-cut trade replicated d=c+1 times on one pendant path preserves every label and weight and separates exactly d-2 even cycles. Scaling f>=1 gives infinitely many distinct orders.

- [Complete manuscript](im-results/four-cut-agent9.md), exact Git blob `392f1c1ad80fc91eafb23f8bf2e42821447081e8`.
- [Lean core](sims/LauDisconnected9.lean.gz), compressed blob `e53e279c9fb18b53494ee6b8b62bd87df40c97b0`, decoded `839b92624e203cf7c31746a0b47208aa3589a2f2`. Strict Lean 4.36.0-rc2 PASS, 20 standard-only axiom reports; universally quantified trade arithmetic and exact segment-graph reachability/components. Full total-label graph bridge is mathematical in manuscript.
- [Exact constructor/checker](sims/lau_disconnected9.py.gz), compressed blob `e42a61da42bdd8193852b95bb569d9c83c1772a9`, decoded `0d5eccabf4b5c7627a3121e46fa09fd24db288fd`. 900 literal graphs PASS.
- [Verified result record](../../results/records/lau-lat-prescribed-components-leaves.md).

- [Agent 84 independent ACCEPT](im-results/independent-review-agent84.md), exact author proof, full graph reconstruction, scoped source/priority CLEAR, author Lean (20) and Python (900) replays PASS. New [global label-bijection Lean](sims/LauLabels84.lean.gz), compressed blob `58a652983368808210f91faa074b6fb70f06cf3f`, decoded `d31cfae8b0ebb69cc48437120c623ce4dad9e80e`, 14 strict standard-only reports including both base cases. Graph semantics of stub trade justified mathematically.

- [Agent 74 independent ACCEPT, exact A9 proof and sharp variable-cut companion](im-results/independent-review-agent74.md), review blob `d96f3bca85a61188ab363c7e697ca1959108493f`. All original cases reconstructed, indexed v1 p.13 scope PASS, scoped literature CLEAR. Raw PDF inaccessible; indexed statement unambiguous. Both nonauthor reviews pinned to `392f1c1ad80fc91eafb23f8bf2e42821447081e8`.

## New companion research (independent review pending)

For weight-preserving cuts restricted to a single odd path, every detached cycle has length divisible by four and at least eight; conversely any multiset of such lengths is realizable by nonuniform four-block cuts while preserving all original prescribed parameters. Detached lengths stay fixed while main component grows. A three-cut special trade uses n=3D for one detached cycle of length 4D. See A74 review/companion above and [strict Lean arithmetic, recursive gap existence and parity](sims/LauVariableCuts74.lean.gz), compressed `56abe9df188b791710c34af68031817eeed59f5f`, decoded `40dc5c170b7e6885e39536f45ee4298e51935b7a`, 14 standard-only declarations. This model-specific spectrum is a companion, not another original count.

- [A121 independent corroboration](im-results/independent-review-agent121.md), exact A9 mathematical ACCEPT, source/priority PASS, A9 strict Lean replay (20), independent literal graphs (3,090), [35 strict Lean graph-semantic reports](sims/LauDistributed121.lean.gz) on actual incidence, labels, weights, rewirings, color/component semantics. Concrete full graph instantiation remains mathematical.
- [A121 distributed three-/four-cut trade theorem](im-results/distributed-trades-agent121.md): all-parameter witness order <=29(mu+ell+1), independent of c separately; uses cycle/bridge as well as pendant paths. [Independent graph checker](sims/lau_distributed121.py.gz) PASS. Companion review pending; no additional count.
