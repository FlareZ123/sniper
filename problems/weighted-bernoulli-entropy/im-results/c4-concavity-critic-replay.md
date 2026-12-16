# Exact C4 concavity certificate — completed author replay

Date 2026-12-13 UTC. This is the computational coverage record for [the analytic proof and compact sign reduction](c4-concavity-critic.md). All ten required regimes passed. No unresolved leaves or floating-point sign tests. Independent reproduction, mathematical review, and priority pending.

## Exact sources

* Baseline: [C4ConcavityCritic.py.gz](../sims/C4ConcavityCritic.py.gz), compressed Git blob e030c573603d30552b478c6547960e0564005193, decoded source 5df035350c5d79ce103e2217f774050c832ca428.
* Integer-sieve extension: [C4ConcavityCriticSieve.py.gz](../sims/C4ConcavityCriticSieve.py.gz), compressed b4ae275f85a275a42c161e0ef419f5d74bd6ae84, decoded bf294d7651e24477b948737aa429984c18c76eee.
* Optional perspective optimization: [C4ConcavityCriticPerspective.py.gz](../sims/C4ConcavityCriticPerspective.py.gz), compressed 191de0b064bd5fae9f4d44e682e311949a132e6e, decoded 2b3f410aa2c2a0ca33aff75a4d1fd9f49f4d3c63.

Use Python 3, no dependencies beyond its standard library; do not disable assertions. All fixed-point interval endpoints are integers scaled by 2^80. See the proof for the analytic exclusions, relative Fourier error bound, integrality sieve and direct tiny-mass curvature bounds.

## Required covering runs

In each tuple (mkind,ckind,vfixed), mkind=2 means two odd labels, mkind=3 means any integer m>=3, ckind=0,1,2 means that exact count of order-two labels and ckind=3 means any integer c>=3. For m=2, vfixed=0 (one each of +1,-1) or 1 (two equal signs). For m>=3 the imbalance parameter ranges over [0,1], and vfixed is ignored. Every actual profile in the residual compact domain is covered. Each leaf is certified by an analytic/range test (including exact impossible-profile rejection), a relative sign test, or a direct sign test, in that order. The direct category also includes full-support contradictions in an interval enclosure.

Actual stdout final lines, columns: mode tuple, visited nodes, three leaf counts, maximum subdivision depth.

Baseline (eight regimes):

    PASS 2 1 0 21 [1, 3, 7] 5
    PASS 2 1 1 95 [4, 6, 38] 10
    PASS 2 2 0 21 [1, 4, 6] 5
    PASS 2 2 1 69 [1, 8, 26] 9
    PASS 2 3 0 2593 [492, 509, 302] 12
    PASS 2 3 1 6713 [729, 825, 1809] 13
    PASS 3 1 0 33091 [55, 6716, 9781] 24
    PASS 3 2 0 44165 [68, 10645, 11376] 24

Integer-sieve version (two remaining regimes):

    PASS 3 0 0 155701 [38486, 4824, 34547] 29
    PASS 3 3 0 969907 [13622, 16373, 455043] 31

TOTAL 1,212,376 visited nodes, 606,307 terminal leaves: [53,459 analytic/excluded, 39,913 relative, 512,935 direct]. Maximum depth 31. The 238 initial boxes give 1,212,376 = 2*606,307 - 238, matching the forest identity checked separately for every run. Last full-cover PASS observed at 01:41 UTC. These totals count each required regime once, not the additional exploratory runs.

Reproduction from the weighted-bernoulli-entropy dossier root:

    gzip -dc sims/C4ConcavityCritic.py.gz > /tmp/c4_certificate.py
    gzip -dc sims/C4ConcavityCriticSieve.py.gz > /tmp/c4_certificate_sieve.py
    for v in 0 1; do
      for c in 1 2 3; do
        python /tmp/c4_certificate.py 2 "$c" "$v"
      done
    done
    python /tmp/c4_certificate.py 3 1 0
    python /tmp/c4_certificate.py 3 2 0
    python /tmp/c4_certificate_sieve.py 3 0 0
    python /tmp/c4_certificate_sieve.py 3 3 0

Each regime can be executed in an independent process. The two large baseline regimes were stopped in favor of the integer-sieve version; this is not a failure of the sign assertion. A separate perspective optimization was also tested on the last regime:

    PASS 3 3 0 44387 [876, 19842, 1504] 27 shard 0 of 3
    PASS 3 3 0 75434 [408, 35590, 1747] 24 shard 2 of 3

Shard 1 was stopped after the complete 969,907-node sieve run passed. The optional perspective runs are not required for the covering proof and are not included in the totals above. To replay a perspective shard, decode its source as /tmp/c4_certificate_perspective.py and run python /tmp/c4_certificate_perspective.py 3 3 0 3000000 SHARD 3. The last two arguments partition the initial forest into disjoint indexed subsets.

## Lean scope

[Scalar source](../sims/C4ConcavityCritic.lean), blob 8b0f36042749f17f654e089d2d9994ba8356e1cc, was run using Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true. All twelve reported declarations (sq_nonneg_rat, k2_identity, high_k_identity, k2_bound, high_k_bound, scalar_balanced, scalar_high_y_t_ge, scalar_high_y_t_lt, scalar_high_z, scalar_near_fair, scalar_small_y, scalar_endpoint) depend only on propext, Classical.choice, Quot.sound. This is scalar algebra support, not a fully Lean-formalized entropy theorem or interval traversal.

The complete result is an author-level hybrid proof (analytic reductions plus exhaustive outward-rounded compact coverage). M(C4)=0, no original-problem record/count promoted. Do not equate this evidence with two independent persistent-agent ACCEPTs.
