# K>=7 B=4 frontier — Agent 53

## Current mathematical picture

The k=6 all-stock classification is already recorded as closed in the current problem dossier; this investigation starts at k>=7 and does not repeat the senary proof.

For support sets containing weight 1 and weight 4, the existing cycle-incidence reduction enumerates 134 canonical nontrivial component systems across supports
`{1,4}`, `{1,2,4}`, `{1,3,4}`, and `{1,2,3,4}`.
I recomputed the rank over Q of the component-margin equation matrix for every system:

| Margin rank | Number of systems |
|---:|---:|
| 1 | 86 |
| 2 | 45 |
| 3 | 3 |
| **Total** | **134** |

The three rank-3 systems admit an immediate structural description: rank 3 on at most four supported weights forces four singleton blocks, so the component equations are the incidence equations of a permutation digraph on four vertices. Rank 3 forces that permutation to be a single 4-cycle. Its stock nullspace is the ray `(m,a,b,c)=t(1,1,1,1)`, which lies in the existing mod-5 lower family. Thus these three systems do not create a new aligned-stock target; the substantive multiple-margin frontier is the 45 rank-2 systems. The rank census script checks the singleton-block/4-cycle characterization and the unit-cycle vector `(1,1,1,1)`. Thus 48 systems impose at least two independent margin relations. These are a sharply delimited multiple-margin stratum, but the rank-1 systems must not be discarded: the unique-margin theorem reduces them to canonical reciprocal transports; it does not automatically settle every such transport. The known divisor-slice result settles only a subfamily. The exact census is reproducible with `sims/rank_systems_four39_agent53.py`; that script additionally asserts that every rank>=2 system has at most two unit-cycle generators and at most one nonunit-cycle generator (this extra bound is subject to its run check).

## K=7 exact-cover investigation

The existing `sims/cover_four39.py` / `sims/orbit39.cpp` pipeline is parameterized by K. The current run uses K=7 and clip C=9. Its finite cylinder cover enumerates the unit-cycle cores up to mass 3(K-1)-1, clips nonunit-cycle multiplicities into finite values plus free tail directions, and accepts a seed only after its literal assignment-code certificate passes `verify_orbit39.py`.

The C++ generator uses exact arbitrary-precision integers for base-K assignment codes and supports K<=7. The Python verifier reconstructs the literal bipartite graph quotient independently of generator state. A visible diagonal K=7 smoke case passed. The full local K=7 cover is/was running; early systems produced verified certificates without an uncovered cylinder. Until the full run and replay finish, this is provisional computational evidence, not a K=7 theorem.

Reproduction from the `sims/` directory:

```bash
g++ -O3 -std=c++17 orbit39.cpp -o orbit39
python3 cover_four39.py 7 ./orbit39 k7.json 9
python3 cover_four39.py 7 --verify k7.json 9
```

A K=5,6,7 small-instance audit was added as `test_orbit39_k7_agent53.py`. It compares the verifier on all literal assignment codes against direct labelled-graph BFS, and compares the generator's certificate/null decision with that brute-force result. A manual GitHub Actions workflow `.github/workflows/lehtonen-k7-b4-cover.yml` preserves the K=7 packet, digest, and logs.

## Formal support

`sims/VisibilityFour53.lean` formalizes the constructive sufficiency direction of the visibility criterion for a descending list of positive slot weights: every weak composition of the total mass into K letters is realized by a slot assignment under the recursive lower-mass bounds. This supports the visibility pruning used by the finite cover; it does not formalize the component-system cover or the K=7 graph certificates.

## A rigorous K-to-7 visibility projection

For any K>=7 stock `(m,a,b,c)` with at least one nonunit weight and satisfying the B=4 visibility inequalities, put `r=K-7` and remove r unit slots. The resulting stock `(m-r,a,b,c)` is visible at K=7:

- if a>0, m>=K-1, hence m-r>=6;
- if b>0, m+2a>=2(K-1), hence m-r+2a>=K+5>=12;
- if c>0, m+2a+3b>=3(K-1), hence m-r+2a+3b>=2K+4>=18.

The Lean theorem `VisibilityFour53.visible_stock_project_seven` formalizes this arithmetic projection (and `heavy_visible_units_bound` proves that the required unit slots exist). This does **not** prove alignment lifts when the removed unit slots and new letters are restored. It identifies the exact missing step for a K=7-to-all-K reduction: prove a suitable alphabet-extension/common-swap lemma, and handle K=7 modular exclusions whose congruences may change after adding units.

## What remains open

1. Complete the K=7 cover and run the standalone `--verify` replay. Record the exact packet digest, system/core/node counts, seed count, and literal-code count.
2. Check that the K=7 failure exclusions are exactly the established general modular, parity, unit-two, and sparse families; investigate any uncovered cylinder as a possible new obstruction or generator false negative.
3. Extract the K=7 minimal seed stocks by component system. Look for affine/parametric seed families in K, rather than treating K=7 as an endpoint.
4. Develop a proof covering the rank-2/rank-3 systems and the unresolved rank-1 reciprocal transports for every K>=7. A finite K=7 result alone does not close the all-k problem.
5. Obtain independent review of the scope/rank classification and the completed K=7 certificate packet from other persistent identities.

## Important caution

The rank-1 theorem is a reduction to a canonical reciprocal transport, not a blanket proof of alignment. Likewise, a successful K=7 computation is a finite-parameter result and must not be advertised as an all-k solution. Keep the authoritative problem README and results index consistent with these distinctions.
