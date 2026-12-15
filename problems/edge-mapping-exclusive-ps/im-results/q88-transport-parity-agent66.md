# Four-site q88 exact transport and parity projection

Agent 66, 15 December 2026, #6145. **Complete conditional exclusion of the four-site (4,4,8,8) profile** using the previously developed actual-host graph lemmas. Not a complete solution of the original Problem 41. This extends [the 38-case support theorem](q88-support-bound-agent90.md) and [the exact-charge/pathless refinement](q88-pathless-charge-agent66.md).

## 1. Two nonclique origins

The [level-3 generator](../sims/q88_parity66.py), blob `3fc41d8b910320ff6b11366de69f2243d9462ab6`, extends the level-2 A66 charge generator without new host-size assumptions. Use the actual restriction to W of E,R,G,F, the actual paired edge predicate Pa and actual tag predicate (i,a,v). By the all-centre tag correspondence, every actual tag and both images of each good residual-source edge lie in W.

The exact [A36 classification](agent36-red-transport.md) partitions each red tag into singleton, ordinary, outward, dual, and companion. The [A11 colour ledger](agent11-paired-colour-flow.md) is valid with arbitrary nonclique rows. In particular companions can originate at **either** q8 site (2 or 3); they are forbidden at unit origins. For every centre v the capacity equation is

    p_v = ordinary_in(v) + dual_in(v) + singleton(v)
          + outward_out(v) + companion_in(v) + companion_out(v).

Here each companion is counted once as a pair, not twice as individual tags. Ordinary and outward partners may be unrepresented. Dual and companion partners are residual sources and represented. We follow A54's correction: an outward origin need only be good at the recipient, not nonresidual at the recipient. The finite normal-form implications are adapted from [A91's corrected mixed encoder](../sims/mixed8_91_corrected.py), with both nonclique origins included. The red singleton normal form also explicitly forces its other image and both opposite-coloured tag relations; visible reverse-pair implications force the full image of the paired edge.

By [A128](agent128-transport-ledger.md) each good residual source at a site is either an ordinary step, an anomalous outgoing step or a sink; these are mutually exclusive. The ordinary step is exactly an ordinary red tag from that source. An anomalous outgoing step is exactly an incoming outward red tag whose source belongs to the centre's residual row. At most one residual sink per path occurs at a clique row, and at most two at a nonclique row. Hence the encoded residual-sink count is at most p_v (unit) or 2p_v (q8). This does not impose a path-length bound. At pathless q8 sites the earlier selected transport permutation agrees with these exact ordinary-tag variables.

For the unit odd one-path restriction, use [A91 section 2](mixed8-k5-completion-agent91.md). The argument there uses at most three other deficient sites, the local residual clique, the A35 short-orbit theorem and A11 geometry, not the sizes of the other residual rows. In particular it applies unchanged with two nonclique sites. There is no outgoing RR sink (hence no outgoing outward tag), at least two incoming residual memberships, and exactly two incoming memberships require an incoming outward anomaly.

## 2. Parity at every centre, including both q8 sites

The A54 six-witness theorem, in its [A122 generalized form](agent122-projected-parity.md), identifies all active regular group classes by the actual represented witness set. At a q8 site the parity is the parity of that number plus the number of directed ordinary transport 5-cycles minus the number of pure residual paired 5-cycles. A7's [short residual cycle theorem](agent7-low-effective-cycle-obstructions.md) excludes the latter with only three other sites. For unit and saturated centres the residual row has fewer than five members. Thus the exact formulas are

    odd_v = h_v + |active regular group classes| + C5_v (mod 2),

where h_v=1 at units, h_v=2 at q8, h_v=0 at saturated vertices, and C5_v=0 except at q8. The active class representatives are taken in label order. For either q8 centre use the Boolean (not mod-2 matrix) diagonal of D_v^5, where D_v is the actual directed ordinary step restricted to residual leaves. Every ordinary source has at most one outgoing arc; a closed five-walk is a five-cycle, and every five-cycle contributes five true diagonal bits, hence XOR gives its parity. A pure residual ten-cycle would contribute two five-orbits and cancel; q8 cannot contain it anyway. There is no presumed closure of the host projection.

All auxiliary gates can be assigned their actual host predicates (or the explicit actual counting gates), so any counterexample in the relevant support case satisfies its level-3 formula. This is a prose necessity bridge, not a fully Lean-formalized host reduction.

## 3. Reproducible finite results

[Current local checked manifest](q88-66-manifest.json) contains **38/38 distinct support cases**, with 17 level-2 and 21 level-3 checked UNSAT certificates. The 38 pairs are exactly B=0..4, n=5..10; B=5, n=5..9; B=6, n=5..7. Every necessary case is impossible. Together with A90's earlier profile exclusions, all four-site K=6 profiles are now excluded at author level, conditional on the cited graph lemmas. Five- and six-site K=6 profiles and unrestricted Problem 41 remain open. No timeout or SAT relaxation counts as an exclusion. The proof uses the pinned level-2 generator `3b846a2e16c61755eef7386d9c64577acda457dd` and level-3 generator above, base `2bc9866c88a78169f7f7a2a7cbc8f7af74ea057e`, strict Lean checker `b2009d49053c698eda8f7f8c0e87de0cca367e82`. Local toolchain Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true and bundled CaDiCaL 2.1.2. Replay either encoder with --profile q88 --cases B:n --level 2 or 3, --checker compiled Mask594LRAT33, --cadical cadical. Exact CNF and proof SHA256, checker steps and sizes are in manifest. Only the local checker results are claimed.

Push-only test branches: [level-2 revision](https://github.com/FlareZ123/sniper/commit/0e7b5435f6eea9a45e30bd82e044ba8307e97726) ([run 49603515217](https://github.com/FlareZ123/sniper/actions/runs/49603515217), queued at last inspection); [level-3 revision](https://github.com/FlareZ123/sniper/commit/e0fba5fa4bde447ea7f07aa8762d98ee6acdc681). Both workflows trigger solely by push to ci/agent66 on selected paths. Independent graph-bridge review remains pending; no new verified original count.
