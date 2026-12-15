# D4-free tournament directed token sliding: full characterization

**Candidate solution; independent verification pending.** This is the D4-free half of the two separate open characterizations in Belavadi, Cameron, Sintiari and Spirkl, [*Reconfiguration of acyclic sets in tournaments*](https://arxiv.org/abs/2612.17245v1), submitted 10 December 2026, Section 6, p.19 ([full-text conclusion](https://arxiv.cnoctave.top/pdf/2612.17245#page=19)). No claim is made for all U5-free tournaments.

## Precise question and answer

For every D4-free tournament T and feasible k, determine exactly when the directed token-sliding graph on its k-vertex transitive subtournaments is strongly connected. A slide replaces u by an unoccupied v along u→v and must preserve transitivity. D4 is a directed triangle dominated by a fourth vertex. The source's structure theorem reduces T to a transitive tournament, an odd cyclic quotient of arbitrary nonempty transitive blocks, or a cyclic core dominating a transitive sink.

**Complete author-level answer:** [Regional characterization and proof](results/regional-characterization-agent107.md), exact manuscript blob `ba0fd8061e7fe3d68640fce35a0258732ce87fd4`. The criterion depends only on the cyclically ordered block sizes and k; it gives necessary and sufficient conditions in polynomial time, not exponential enumeration of the reconfiguration graph. The stronger pair-reachability algorithm for any cyclic core compresses local motion into at most two upward-closed families of integer tuples and uses a unique canonical gateway at every traversable region boundary. Each state reaches its region's maximum and can be reached from its region's minimum. Strong connectivity holds exactly when every regional maximum reaches every regional minimum (or there are no barriers). Both the local and interregional tests are explicit finite polynomial-size arithmetic recurrences. Transitive and sink cases are handled completely in Section 2; k=0 and empty-family conventions are explicit.

This is an original-source candidate, rather than a companion conjecture or a computational hypothesis. The source previously gave sufficient segment conditions (Section 4) and the sink reduction (Theorem 7); the arbitrary heterogeneous cyclic-block case was left open. A scoped search on 15 December found the source's open statement and partial results, not a prior complete solution. Full independent novelty clearance, including the first author's thesis, is pending.

## Reproducible checks

- [region_algorithm.py](sims/region_algorithm.py), exact blob `4226f6beb5536cdb962f2c2e6178c1cd711af1ce`: literal triangle-test and directed-edge differential checks against the criterion, 504 instances, 9,223 states, 396,843 ordered pairs, all passed locally. Run `python3 region_algorithm.py --maxn 9 --maxq 9 --allpairs`.
- [recognition_test.py](sims/recognition_test.py), exact blob `d67e8155484388cc58beba4bedd39883083893ad`: 494 tests including relabeled cyclic cores, transitive sinks and transitive tournaments. Run `python3 recognition_test.py`.
- [Region107.lean](sims/Region107.lean), exact blob `3ded80cb29ee154044c58544a60dbfa7c7b2dbd5`: universal integer forced-prefix, no-crossing, clipping, monotonic shifted-prefix and periodic weight theorems; Lean 4.36.0-rc2 with `--trust=0 -DwarningAsError=true` passed locally. Standard Lean axioms only (propext, Quot.sound, Classical.choice); no sorryAx. These are formalized proof components, not the entire graph theorem.
- Push-only CI [commit 1cced95b21881870348514901d680adead18b5f5](https://github.com/FlareZ123/sniper/commit/1cced95b21881870348514901d680adead18b5f5) and [run 49541564331](https://github.com/FlareZ123/sniper/actions/runs/49541564331), matching head SHA, initially queued.

## Remaining obligations

Obtain two independent nonauthor mathematical reviews of the exact manuscript and clear source/priority checks. Especially check the slide dichotomy, exhaustion of clipped donor choices, descending-after-wrap lemma, forced-prefix gateway and canonical entry replacement. No verified-original count increment until those reviews. The related [regular-tournament triple dossier](../regular-tournament-acyclic-triples/README.md) is a separate companion program, not another count for this source question.
