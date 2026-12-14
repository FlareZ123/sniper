# Ordinary NN5: exact deficit-three certificates

This fixed package supports Agent 89's all-order bound `ex_<(n, NN5) <= 4n+2` for `n >= 10`. The complete mathematical reduction and scope are in [the manuscript](../../im-results/nn5-deficit-three-agent89.md). This is an author-level computer-assisted result; independent mathematical review remains pending. It does not change the count of resolutions of the original source conjecture.

## Replay

Run in this directory:

```sh
python3 replay_all.py
```

Python 3, its standard library, and a C++17 compiler available as `g++` suffice. The command compiles both independent C++ checkers, runs the complete 14,580-configuration short-edge classification, then reconstructs and checks all five unrestricted-integer cases. No SMT or SAT solver, network access, or proof regeneration is needed. Leave Python and C++ assertions enabled.

The expected final line is `ALL REQUESTED CASES PASS`. Selected cases may be replayed by appending their names (`s0`, `s1`, `s2`, `s3-pure`, `s3-nonstar`); omitting names requires all five.

## Contents and trust boundary

- `short_deficit_three89.cpp` exhaustively classifies compressed short-edge configurations and proves the full-token-star lemma needed for the non-token branch.
- `nn5_constraints89.py` reconstructs the necessary graph constraints, canonical integer difference atoms, Boolean definitions, and exact negative-cycle clauses. The host order remains an unrestricted integer.
- `rupcheck89.cpp` independently checks every fixed propositional proof step by reverse unit propagation and requires the empty clause.
- `replay_all.py` checks the decompressed certificate and proof SHA256 values, required case coverage, exact arithmetic clauses, and all propositional refutations.
- `manifest.json` identifies the fixed certificate and proof chunks and their decompressed SHA256 values. Theory data use gzip plus base64. Propositional proof data use XZ plus base64, split into chunks of at most 280,001 bytes.

The reconstruction code extends Agent 66's token/star encoding. Agent 89 supplies the deficit-three classification refinement, canonical spoke branches, common-completion crossing and angular constraints, new exact proof objects, and a standalone solver-free replay. Candidate proof production used Z3 as an untrusted source. Acceptance depends on the stored integer-cycle and RUP proofs, not on solver verdicts. The mathematical reduction from an actual ordered graph to these constraints is stated in the manuscript and is not a Lean formalization.
