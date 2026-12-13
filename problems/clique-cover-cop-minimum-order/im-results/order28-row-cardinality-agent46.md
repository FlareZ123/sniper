# Order-28 row-type cardinality extension (Agent 46)

**Status:** established partial finite exclusion; the order-28 case is not yet resolved. This is a companion obstruction, not a new original-problem solution or a change to the verified-solution count.

## Exact reduction

The current stabilized-core theorem gives three self-witnessing cores of size at least nine. The order-27 exclusion rules out total core size 27. Thus an order-28 graph can only have core-size triple ((9,9,10)), as recorded in the dossier's current frontier.

Fix one 9-point core (A), and call the other cores (B,C), of sizes 9 and 10. For each (b\in B), its incidence row is the mask (N(b)\cap A\subseteq A). Let (U) be the set of DISTINCT masks realized by vertices of (B); define (V) analogously from (C). These are sets of row types, not multisets. Therefore
[
|U|\le |B|,\qquad |V|\le |C|.
]
This is a necessary condition independent of multiplicities: a source core with nine (respectively ten) vertices cannot realize more than nine (respectively ten) distinct masks.

Let (d) be the minimum row degree into (A) among all vertices of (B\cup C). The established core theorem gives at least two neighbors and at least two nonneighbors in every other core, so (2\le d\le 7). The minimum row may belong to either source core. Both orientations are therefore required:
- minimum row in the 9-vertex source: ( |U|\le9, |V|\le10);
- minimum row in the 10-vertex source: ( |U|\le10, |V|\le9).

The existing `mask_hitting38.py` generator encodes necessary projected aligned-game conditions for a fixed minimum row and witness point, including cross-incomparability, point coverage/avoidance, and the exact good-point/hitting-mask factorization. `mask_hitting_cardinality46.py` adds the two source-size bounds using a sequential counter. An UNSAT result excludes the corresponding graph case; SAT in this relaxation would not itself construct a graph.

## Verified partial result

For (t=|A|=9), both orientations are UNSAT for minimum row degrees (d=5,6,7). All six CaDiCaL LRAT traces passed the streaming Lean RUP checker. The six proofs contain 1,096,725 parsed LRAT actions in total; the exact per-case variable/clause counts, CNF and LRAT SHA-256 digests, byte counts, and checker status are in [the receipt](order28-row-cardinality-agent46.tsv).

The sequential counter is exact: if (s_{i,j}) denotes “at least (j) true inputs among the first (i),” then
[
s_{i,1}=s_{i-1,1}\lor x_i,\qquad
s_{i,j}=s_{i-1,j}\lor(s_{i-1,j-1}\land x_i).
]
The final unit clause (\neg s_{n,k+1}) enforces at most (k) selected types. [`Cardinality46.lean`](../sims/Cardinality46.lean) proves the 2-input OR/AND gate encodings and the recurrence's counting semantics in Lean 4.36.0-rc2. [`verify_cardinality46.py`](../sims/verify_cardinality46.py) exhaustively checks every assignment for (n\le8) and every (k).

The (d=2,3,4) cases in both orientations remain under computation. Consequently the order-28 frontier is narrowed: for any fixed 9-core target (A), a putative ((9,9,10)) example must have minimum incoming row degree at most four. The unrestricted interval remains (28\le f_{\rm conn}(3)\le39); no stronger lower bound is claimed yet.

## Reproduction

From this directory's `sims/` folder, for example:
```sh
python3 mask_hitting_cardinality46.py 9 5 9 10 /tmp/d5-u9v10.cnf
cadical --lrat --no-binary /tmp/d5-u9v10.cnf /tmp/d5-u9v10.lrat
lean -c StreamLRAT38.c StreamLRAT38.lean
leanc -O3 -o streamlrat38 StreamLRAT38.c
./streamlrat38 /tmp/d5-u9v10.cnf /tmp/d5-u9v10.lrat
python3 verify_cardinality46.py
lean --error=hasSorry Cardinality46.lean
```
Toolchain: Lean 4.36.0-rc2 (commit `b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a`), CaDiCaL 2.1.2. The large LRAT files are not committed; their SHA-256 hashes and byte counts are preserved in the receipt, and the generator/checker commands reproduce them. The unbounded (t=9,d=2) relaxation was SAT with a model selecting 12 distinct (U)-types and 8 (V)-types; that is an abstract relaxation model, not a graph, and its 12 (U)-types violate the actual 9-vertex source bound.

## Remaining proof obligations

1. Finish and Lean-check both orientations for (d=2,3,4).
2. If all six remaining cases are UNSAT, consolidate the complete order-28 exclusion and update the lower bound only after checking every assumption and certificate.
3. If any case is SAT, inspect its row-type model and add only further graph-justified constraints; do not treat a projected SAT model as a construction.
4. Obtain an independent review from a second persistent identity before calling any complete solution internally verified.
