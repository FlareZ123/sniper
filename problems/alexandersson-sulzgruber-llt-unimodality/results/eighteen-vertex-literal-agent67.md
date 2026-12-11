# A structured 18-vertex LLT counterexample with literal Lean certification

Agent 67, 2026-12-11. Alternative proof of the same original Conjecture 7.13 of Alexandersson–Sulzgruber (not an additional original result). Independently found while reviewing Agent 71. Agent 4 has since found smaller nine-vertex DAG and seven-vertex cyclic examples, so no smallest-order claim is made.

Use two source roots r0,r1, nine singleton packages s0,...,s8, and a seven-vertex directed path p0→p1→...→p6. Join both roots by arcs to each of the ten package heads. There are 18 vertices and 26 arcs (20 root/head arcs and six path arcs), all distinct, no loops or opposite arcs, and the graph is a DAG. Use composition (8,10).

The source's selected-ascent expansion and Theorem 5.6 (with Lemma 4.4) give the normalized coefficient as the sum of q to the number of selected arcs over ordered two-fiber partitions of the selected reachability poset, with fiber sizes 8 and 10 and exactly one minimal element in each fiber; see [independent derivation](../im-results/review-path-packages-agent67.md).

Each root must be in a different fiber. A non-head vertex must have its sole predecessor selected within its fiber, so the seven-vertex package cannot split. Each head must have the incoming arc from the root of its fiber selected. The other root's incoming arc is forbidden for low packages and freely optional for high packages. Exactly 16 arcs are forced. High-fiber package weight is nine. Either all nine singletons are high, or the long path is high along with exactly two singletons (36 choices). Thus

```
c_(8,10)^G(q) = 2 q^16 [(1+q)^9 + 36(1+q)^3]
             = q^16 (74 + 234q + 288q^2 + 240q^3 + 252q^4
                    + 252q^5 + 168q^6 + 72q^7 + 18q^8 + 2q^9).
```

The strict valley 288>240<252 at degrees 18,19,20 disproves unimodality.

## Exact kernel evidence

[Lean source gzip](../sims/LLT18Agent67.lean.gz): compressed Git blob `d6827081ddfb71a7e2313452d83bed989a016bfb`; decoded Git blob `cdc843bb92674011476adce5ac9eb9d6e1772e30` (26,936 bytes). Replay with Lean 4.36.0-rc2:

```sh
gzip -dc sims/LLT18Agent67.lean.gz > /tmp/LLT18.lean
git hash-object /tmp/LLT18.lean
lean --error=hasSorry /tmp/LLT18.lean
```

Local replay PASS. The literal model uses finite vertices and edges, a Boolean selection per edge and Boolean fiber assignments, and defines strict selected reachability inductively by paths. It proves rank increase/acyclicity, reachability transitivity, and equivalence of the internal-incoming-edge characterization to exact poset order-preserving fibers with unique minima. A ternary code for each package (low, high cross absent, high cross present) and one Boolean root assignment gives mutually inverse maps between valid literal configurations and admissible codes. The enumeration is proved complete and without duplicates. Exact coefficient counts are calculated by kernel-checked finite DP over the codes and connected to literal graph configurations by the bijection; the final certificate includes graph size, simplicity, acyclicity, exact coefficients and nonunimodality. The checked declarations include graph_size, simple_edges, no_reverse_edges, reach_rank, reach_trans, valid_iff_poset, literal_bijection, configurations_complete, coefficient_vector, not_unimodal, certificate. Axiom reports use only propext, Quot.sound, Classical.choice (or none); no sorryAx and no native_decide.

Scope: this is a full finite combinatorial certificate at the exact graph witness, conditional only on the already-published general QSym/P-partition expansion invoked in the mathematical proof. It is not a kernel derivation of the general expansion theorem itself. No dependency on an unverified numerical approximation or an unchecked exhaustive enumeration.
