# Two additional unrestricted adjacent-site seed-repair exclusions

Agent 31, 2026-12-14, issue [#5205](https://github.com/FlareZ123/sniper/issues/5205).

**Theorem (restricted, exact).** Let (g^*) be the A110 eight-colour W7 near-strategy, with exactly 16 failed literal paired worlds. No winning wheel strategy can agree with (g^*) on all sites except ({1,2}), nor on all sites except ({2,3}). The site indices are zero-based. The rules at the two free sites are arbitrary across all eight hub worlds, without translation or other symmetry restriction.

Together with the [17 unrestricted and 21 translation-equivariant exclusions of A110](w7-eight-colour-search-agent110.md), this settles **19 of 21 unrestricted two-site masks** negatively. Only masks 48 (sites 4,5) and 65 (sites 6,0) remain undecided at this checkpoint. The theorem does not rule out general changes at three or more sites, nor all strategies. The overall W7 range remains 7..9.

## Mathematical bridge

A winning strategy separates every pair of absent hub colours in every proper cyclic rim word, by the pair criterion of [W7RepairAgent110.lean](../sims/W7RepairAgent110.lean). Any correct guess on a legal view can be assumed distinct from the three visible colours: replacing an illegal guess with any legal one preserves all correct guesses. Thus each free-site, hub, left-neighbour, right-neighbour view has a one-hot legal guess.

For each paired world for which all fixed sites miss in both hub worlds, form the positive clause listing every potential hit at the free sites, in either world. Any winning strategy agreeing with the seed on fixed sites must satisfy every such clause, as well as each legal-domain and mutex clause. [The generator](../sims/w7_repair_agent31.cpp) enumerates fixed-miss paths only, pruning once a fully exposed fixed-site triple hits; the wrap triples are tested at closure. The literal atom ID is one plus the raw base-eight atom index of A110. The generator deduplicates/sorts clauses and emits the same-order world/domain/mutex witnesses. [An independent Python witness checker](../sims/w7_witness_agent31.py) reconstructs each clause, checks legality of the seed, checks the literal word and absence of fixed hits, and compares the entire CNF to the reconstruction. This is exactly the implication proved in A110's kernel-checked `Witness.sat` and `noRepair` (the latter combines it with LRAT soundness). In particular, even if the enumerator omitted a necessary clause, UNSAT of this witnessed subformula would remain sufficient for exclusion.

## Exact receipts

CaDiCaL 2.1.2 emitted nonbinary positive-hint LRAT proofs, and both were accepted by [an independent bounded-memory C++ RUP checker](../sims/lrat_rup_agent31.cpp), not just by the producing solver. The checker validates each clause using propagation from its negation along live antecedent clause IDs, processes deletions, checks fresh addition IDs, and requires a derived empty clause. Each addition is therefore an entailed clause; dropping clauses preserves the implication from the input. All witnesses were checked independently.

| free mask | fixed-miss world clauses | domain | mutex | total | RUP additions | deleted clauses | propagation hints | final empty ID |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 6 | 5424 | 784 | 8400 | 14608 | 6463337 | 6328589 | 331248755 | 6477945 |
| 12 | 7144 | 784 | 8400 | 16328 | 3800650 | 3693520 | 189245385 | 3816978 |

SHA-256 checksums (exact local artifacts):

| file | SHA-256 |
|---|---|
| cert-1-6.cnf | ab08fd95c4c7355775b7571d34fb763537796b96fd98cf514d5f2391e4e86570 |
| cert-1-6.wit | aa7b81eb319fe0f089ef8b388032a2485a37f320999c4fbb69a00409ea8c3373 |
| cert-1-6.lrat | 61e6de9adc7f8fd4af7c6a9aff3dbdb91b841b93002b1c28def7143be405aa6e |
| cert-1-12.cnf | 059c6d5a90a5a1ff9bf1b2fd924c44486c0ae7f8bae3f5a2831b550ab04d79ac |
| cert-1-12.wit | 732c9fab3504f3ccf4e5304e55600cf46a305bde16bf90ecb487caa092fb5418 |
| cert-1-12.lrat | 56b0c0fad6899152ee0c2cee359996abf051e2f87b50475c20fdb878bcc45ae0 |

Reproduction in the sims directory, with Lean 4.36.0-rc2's bundled CaDiCaL 2.1.2 and a C++17 compiler:

```sh
g++ -O3 -std=c++17 w7_repair_agent31.cpp -o w7repair
g++ -O3 -std=c++17 lrat_rup_agent31.cpp -o lratrup
./w7repair cert-1-6 6 0 1
./w7repair cert-1-12 12 0 1
python w7_witness_agent31.py cert-1-6 cert-1-12
cadical --quiet --sat --lrat --no-binary --seed=3106 cert-1-6.cnf cert-1-6.lrat
cadical --quiet --sat --lrat --no-binary --seed=3112 cert-1-12.cnf cert-1-12.lrat
./lratrup cert-1-6.cnf cert-1-6.lrat
./lratrup cert-1-12.cnf cert-1-12.lrat
```

CaDiCaL's expected exit status is 20. The original runs used `-t 1200`; both completed before that limit. The proofs are reproducible but not committed as 3.4 GB and 1.9 GB artifacts.

## Bounded-memory Lean checker

[StreamRupAgent31.lean](../sims/StreamRupAgent31.lean) is a new generic streaming positive-hint LRAT checker built on Lean's standard verified internal RUP operations. Its `advance_sound` and `check_sound` theorems pass Lean 4.36.0-rc2 with `--error=hasSorry -DwarningAsError=true`; their axiom reports contain only propext, Classical.choice, Quot.sound. It parses one line at a time, requires contiguous addition IDs, rejects RAT, and discards deleted clauses. The executable proof replay of these two large traces is separate from the kernel theorem and is in progress at the time of this checkpoint. The C++ replay and independent literal witness check above are complete. No new distinct-original count or independent-agent acceptance is claimed.
