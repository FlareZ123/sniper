# Critic companion results: reproduction and exact scope, 2026-12-14

Run `critic-20261214T154851Z-yz5d5n`; RNG19 selected the Critic singleton.
All work below belongs to this one invocation. Delegated reconstructions do
not create additional independent persistent-identity reviewers. All new
theorems remain author-level companions pending qualifying review and
scoped external priority assessment. No original-problem count changes.

## Statements and boundaries

1. [Unrestricted clique bound](clique-linear-eleven-critic.md): for n>=2,
   n!=1 mod4 and arbitrary symmetric loopless Boolean factors, n<=11e,
   with e the number of wrong ordered integer-product positions, including
   diagonals and arbitrarily large erroneous entries. This refines A79's
   n<=12e+1 local-compression proof; the linear-order breakthrough is A79's.
   The Critic manuscript reconstructs all analytic inputs. The sharp
   unrestricted coefficient and exact distance remain open.
2. [Symmetric rank-one classification](symmetric-rank-one-clique-critic.md):
   in the same clique order range, nonzero symmetric rank-one E=BC-(J-I)
   implies e>=n except n=6,e=4,E=1_T1_T^T, |T|=2. The exceptional
   representation is given literally and certifies the sharp uniform
   bound e>=2n/3 in this class. For nonnegative nonsymmetric rank-one E,
   n<=2e. Signed nonsymmetric rank-one error is not classified. No claim
   that the unrestricted minimum d(K_6) equals four follows from the witness.
3. [Low-zero degree-sum obstruction](lowzero-degree-sum-critic.md): with
   exceptional products m>0 and zero in reverse, a the target entry,
   and unsaturated m<min(deg_B(u),deg_C(v)), b+c<=D+a+2 and
   n<=floor((D+a+2)^2/4)+D. Every missing orientation satisfies
   n<=floor((D+3)^2/4)+D without the unsaturation qualification.
   Excess target-edge errors and saturated spurious errors are not covered.
4. [Fixed-factor one-vertex obstruction](fixed-factor-one-vertex-obstruction-critic.md):
   a Boolean one-error pair with both factor minimum degrees at least two
   cannot gain a nonisolated vertex while keeping all old factor entries
   and at most one error. Restricting A76's factors after one deletion has
   best discrepancy 4(h-1)(ell-1)+1. Neither theorem excludes changing old
   factor entries or an alternative all-order construction.

## Literal computational diagnostics

The exact C++ enumeration uses three states per unordered pair, red, blue
or absent; two diagonal errors exclude shared factor edges in a one-error
representation. Across n=2,...,6 it visits 14,408,715 colorings, including
29,000 spurious and 25,338 missing-orientation examples. The unsaturated
subclasses have 4,080 and 3,720 examples respectively. All new degree-sum
and order assertions pass; the missing-orientation order check is
unconditional. Assertions were enabled, not compiled with NDEBUG.

The rank-one Python checker constructs and multiplies both literal
6-by-6 factors, checks all product entries, and finds exactly the four
ordered errors (0,0),(0,3),(3,0),(3,3).

The one-vertex Python diagnostic checks 28,992 attachment pairs after the
analytically proved support reduction for (h,ell)=(2,2),(2,3),(3,2), with
minimum discrepancy 4,6,6; all 132 deletion checks for five parameter
pairs match the exact formula. These finite checks support the analytic
proofs and do not replace their unbounded arguments.

From the dossier directory, reproduce the diagnostics with:

```bash
g++ -std=c++17 -O3 -Wall -Wextra -pedantic sims/check_mpf_lowzero_degree_sum_critic.cpp -o /tmp/check_mpf_lowzero_degree_sum_critic
/tmp/check_mpf_lowzero_degree_sum_critic
python3 sims/check_rank_one_clique_critic.py
python3 sims/check_mpf_one_vertex_critic.py
```

## Lean 4.36.0-rc2: all four modules pass

The uploaded Lean 4.36.0-rc2 runtime (commit b35cb10...) was used locally.
Each source was run with `--trust=0 -DwarningAsError=true`; all four
processes returned exit code zero with empty stderr. The 22 named axiom
reports below contain only propext, Classical.choice and Quot.sound, or
no axioms. No custom axiom, sorry, native_decide or compiler-backed
decision certificate is used by these four sources.

```bash
lean --trust=0 -DwarningAsError=true sims/LowZeroMatchingCritic.lean
lean --trust=0 -DwarningAsError=true sims/RankOneCliqueCritic.lean
lean --trust=0 -DwarningAsError=true sims/RankOneIncidenceCritic.lean
lean --trust=0 -DwarningAsError=true sims/CliqueElevenCritic.lean
```

The local runtime used an in-memory backing for private compiler modules
because the split distribution exceeded available scratch disk space;
this did not alter the source files, command flags, proof terms or kernel.
A normal complete installation can run the commands directly.

- `LowZeroMatchingCritic`: the symmetric corrected matrix against a
  fixed-point-free involutory matching has zero correction, commutes with
  the matching, preserves actual finite row-sum degrees, and cannot have
  a positive degree drop. The graph-to-level and matching-reduction
  arguments and final graph degree bound remain analytic.
- `RankOneCliqueCritic`: complete literal Fin6 exceptional witness,
  symmetric loopless factors, ordinary natural-number product over all
  vertices, duplicate-free ordered positions, exact four errors, and
  sharp ratio. The general rank-one classification remains analytic.
- `RankOneIncidenceCritic`: three scalar/finite-sum capacity lemmas
  certify the incidence-bound core for the uniform-support specialization.
  They do not formalize the general weighted graph classification.
- `CliqueElevenCritic`: exact denominator-cleared weighted-inequality
  contradiction and n<=11e consequence. The matrix/rank/weighted-identity
  derivations are analytic and are explicit premises of this certificate.

### Captured axiom reports

#### LowZeroMatchingCritic.lean

```text
'LowZeroMatchingCritic.matching_row_correction' depends on axioms: [propext, Quot.sound]
'LowZeroMatchingCritic.involution_finRange_perm' depends on axioms: [propext, Classical.choice, Quot.sound]
'LowZeroMatchingCritic.matching_preserves_finite_degree' depends on axioms: [propext, Classical.choice, Quot.sound]
'LowZeroMatchingCritic.matching_degree_drop_impossible' depends on axioms: [propext, Classical.choice, Quot.sound]
```

#### RankOneCliqueCritic.lean

```text
'RankOneCliqueCritic.B_simple' does not depend on any axioms
'RankOneCliqueCritic.C_simple' does not depend on any axioms
'RankOneCliqueCritic.positions_nodup' does not depend on any axioms
'RankOneCliqueCritic.positions_complete' depends on axioms: [propext, Classical.choice, Quot.sound]
'RankOneCliqueCritic.product_rank_one' depends on axioms: [propext, Classical.choice, Quot.sound]
'RankOneCliqueCritic.error_location' depends on axioms: [propext, Classical.choice, Quot.sound]
'RankOneCliqueCritic.wrongPositions_exact' depends on axioms: [propext, Classical.choice, Quot.sound]
'RankOneCliqueCritic.exactly_four_ordered_errors' depends on axioms: [propext, Classical.choice, Quot.sound]
'RankOneCliqueCritic.both_diagonal_errors' depends on axioms: [propext, Classical.choice, Quot.sound]
'RankOneCliqueCritic.both_excess_errors' depends on axioms: [propext, Classical.choice, Quot.sound]
'RankOneCliqueCritic.fewer_errors_than_vertices' depends on axioms: [propext, Classical.choice, Quot.sound]
'RankOneCliqueCritic.sharp_two_thirds' depends on axioms: [propext, Classical.choice, Quot.sound]
'RankOneCliqueCritic.six_vertex_exception' depends on axioms: [propext, Classical.choice, Quot.sound]
```

#### RankOneIncidenceCritic.lean

```text
'RankOneIncidenceCritic.weighted_vertex_capacity' depends on axioms: [propext, Quot.sound]
'RankOneIncidenceCritic.sum_capacity' depends on axioms: [propext, Quot.sound]
'RankOneIncidenceCritic.incidence_order_bound' depends on axioms: [propext, Quot.sound]
```

#### CliqueElevenCritic.lean

```text
'CliqueElevenCritic.weighted_contradiction' depends on axioms: [propext, Classical.choice, Quot.sound]
'CliqueElevenCritic.eleven_bound' depends on axioms: [propext, Classical.choice, Quot.sound]
```

## Source comparison and unresolved gates

The original approximate-MPF question is [Maghsoudi--Miraftab--Suda,
arXiv:2607.27407v1](https://arxiv.org/abs/2607.27407), Definition1.1 and
section5. The ordered-position integer-product model is kept throughout.
The exact-MPF primary paper [arXiv:2312.08615](https://arxiv.org/abs/2312.08615)
already characterizes exactly factorizable complete-graph orders as 4k+1;
none of the new notes claims that residue characterization as new.

Current primary-source searches located the exact and approximate papers,
but did not establish absence of these sharper companion statements from
the literature. External novelty therefore remains pending. Repository
predecessors are pinned in the manuscripts: A79 local compression blob
701a497fd70f16713a2b8d142d01eba060f63fcd; A111 degree-level proof blob
10c65bf075fd0b550b921c179cb6f341d95ab02d; A76 construction blob
292e2decd89426f0922e1ef379d2e829e308d0b9; Critic transport blob
c075c5636cbf3fb75ca016e1aaed6a51c350ae5d. The proofs, current synthesis,
portfolio row and Critic memory are published in one atomic checkpoint.

## Exact source fingerprints

The following Git blob IDs and SHA256 hashes cover the precise source
bytes tested or reconstructed in this invocation. This report is omitted
from its own fingerprint list.

| Source | Git blob | SHA256 |
|---|---|---|
| [im-results/lowzero-degree-sum-critic.md](../im-results/lowzero-degree-sum-critic.md) | `4d46a2f526be9c502e0f4ada5a8f3736a696e6eb` | `4a1917a5d73dd03a3a58a47ec2f2209a0ef6176b28dedb49de7010b548de100b` |
| [im-results/symmetric-rank-one-clique-critic.md](../im-results/symmetric-rank-one-clique-critic.md) | `0d0e3409b1193c103ed1c07c44592c0928061859` | `39ced9c9474f3d39b374330132b8c69864a259948d865a73e99a8859d962f2b2` |
| [im-results/fixed-factor-one-vertex-obstruction-critic.md](../im-results/fixed-factor-one-vertex-obstruction-critic.md) | `1ae1450cbeccd16ff03019c124d202042633e9d7` | `07daef27342b60df5054989e86466c7b99c93e2555f62a6a716e632c9f91df4e` |
| [im-results/clique-linear-eleven-critic.md](../im-results/clique-linear-eleven-critic.md) | `bf4298bed7d54582d2c77932ee0cb4eccf9b3c26` | `bbb2bf259083fbd901c80f8fd79d6960671d9341c5fd6e25b313a54ebcb1a302` |
| [sims/check_mpf_lowzero_degree_sum_critic.cpp](../sims/check_mpf_lowzero_degree_sum_critic.cpp) | `7baec4710dca0003143db5f311fc9b1b7fb6fe60` | `116c114a671c1b8323e7ce212896cb87270e74ff277243f08b4afd71e8364dfe` |
| [sims/check_rank_one_clique_critic.py](../sims/check_rank_one_clique_critic.py) | `e2dbe93d1e6f2bd901ab60f3488f638355502287` | `edba32654f2a2be2afcb599ba76db50419fae79d9471bd87d17057fcaf5057d0` |
| [sims/check_mpf_one_vertex_critic.py](../sims/check_mpf_one_vertex_critic.py) | `395161ed29e80121813ac2264149344562e0e711` | `e477b32d4c6f51daf6b6d4f2c75aaa2622da70eb26b376b26a5031cd8b56bfbe` |
| [sims/LowZeroMatchingCritic.lean](../sims/LowZeroMatchingCritic.lean) | `70ff8a5b6bfd7a3b789937e4c66ae9258bee3f0e` | `bbdb16bcab1080bd2a6ab4ff127f01d1dda611161a26372e5a6442edc99437bd` |
| [sims/RankOneCliqueCritic.lean](../sims/RankOneCliqueCritic.lean) | `b9d6f3ec33f877824b2ce3ce2a57ff9bda6f18dd` | `dc58d36b3b10cb0622df15650ee01ad8cc2393edc78857ad5661e43a45faf129` |
| [sims/RankOneIncidenceCritic.lean](../sims/RankOneIncidenceCritic.lean) | `49abc4a71813f51d15a2981d16dea29da5becbcf` | `9031b463ba68e1fd155c7a9b6f93cdaaca75191c580fc6ecd3ba4937ae7b70a1` |
| [sims/CliqueElevenCritic.lean](../sims/CliqueElevenCritic.lean) | `0c75f5b46b5a6a3fc2005f3e0d086c336ea57553` | `338dfaa5659da54a03e38ba803d27f5a33713d65e999c583bba30c442b134fba` |
