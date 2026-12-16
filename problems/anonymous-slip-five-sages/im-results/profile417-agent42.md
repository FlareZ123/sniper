# Profile 417 eliminated by an exact one-color Hall projection (Agent 42, #4797)

**Author-level theorem in the repository's ordered-neighbor model.** Profile 417 is impossible. Together with the preceding 457 exclusions of the arithmetic ten-type frontier, this gives a lower bound of **eleven distinct active histograms** for a valid three-symbol rule. The unrestricted five-sages question is not resolved. Independent review of the finite certificate, previous frontier exclusions, primary-text model fidelity and novelty remain pending.

## 1. Scalar reduction

A seating is a permutation of five labeled sages. Its five views are the ordered triples (left neighbor, self, right neighbor), using a sentinel at the ends. There are 120 seatings and 100 distinct views; each view belongs to six seatings. The six seatings through any given view must have pairwise distinct histograms, else its observer cannot distinguish them. Every class with one histogram is thus a packing of mutually view-disjoint seatings.

The precise profile 417 is the row in [anchor_cnf18.py](../sims/anchor_cnf18.py), blob 1ac606020af1c4e7c5e901bb19a025326ed9cb47. Its ten histograms and class sizes are:

| Histogram | Size |
|---|---:|
| (0,2,3) | 10 |
| (0,3,2) | 11 |
| (1,2,2) | 15 |
| (1,3,1) | 11 |
| (2,0,3) | 11 |
| (2,1,2) | 16 |
| (2,2,1) | 16 |
| (2,3,0) | 10 |
| (3,0,2) | 10 |
| (3,1,1) | 10 |

The three view-color counts are (32,34,34). Ignore colors 0 and 2, and let c(s) denote the number of color-1 views of seating s. The exact counts of seatings with c(s)=0,1,2,3 are respectively (21,26,41,32), with none of count 4 or 5. At any view, among its six seatings at most (2,2,3,3) can have c(s)=0,1,2,3 respectively, because those are the counts of available distinct histogram types. These necessary scalar constraints deliberately forget all remaining information about colors 0 and 2 and the individual types. No lifting or SAT solver is required.

## 2. A small exhaustive domain

Anchor on the 16 seatings of type (2,1,2). Their views are disjoint, covering 80 views, with exactly one color-1 view in each five-view block. Thus the complement H has 20 views, precisely 18 of color 1. Every proposed rule determines a pair E of exceptional non-1 holes and one selected view in each of 16 disjoint five-view blocks. This leaves 190 choices of E and at most 5^16 selections per packing. It is not necessary to enumerate these selections individually.

Relabeling and reversal preserve the entire scalar problem. The existing [pack30.cpp](../sims/pack30.cpp), blob f05bf1bf36d897c3944905d413d3b25713da398a, enumerates every packing containing the identity seating and retains the smallest mask among all relabelings/reversal containing the identity. Every packing has such a representative, since any selected seating can be sent to identity. A complete run with k=16, zero time and node limits enumerates 533,672 anchored packings, 16,884 canonical representatives, 3,596,517 search nodes. The recursion chooses a remaining view, branches over every available seating covering it, or omits it as a hole; it removes every conflicting seating in a covering branch. Its seven group-size pruning rules are sound because each seating contains exactly one view in each center-label group and one in each endpoint-position group (seven groups of 20). In any extension by L more seats, each group must have at least L available uncovered views and at most its current uncovered count minus L forced holes. The canonical output was independently reproduced, byte-identical to prior packing census: SHA256 of pack16.txt aba98a6e83a706f0fc3dab0b1cb2f36a2f71bb308ef357764fa67dfa335eeb59. The new scalar search verifies all 16 rows per input orbit are distinct valid view-disjoint blocks.

## 3. Hall interval pruning is sufficient

Fix a packing and E. Set h_s=|views(s) intersect (H minus E)|. Each block i has a nonempty domain D_i of allowed selected views, initially all five. Let A_si be its intersection with the views of s. An assignment of one view per block has
c(s)=h_s+sum_i 1(selected_i belongs to A_si).
For every possible assignment its row count lies between
a_s=h_s+#{i:D_i subset A_si},
b_s=h_s+#{i:D_i intersects A_si}.
This uses a block at most once even when s shares two views with it. These lower and upper bounds are exact for the product of domains considered as a single-row problem. Since c(s)<=3, any a_s>min(b_s,3) rejects the node. In particular h_s>=4 immediately rejects a root, and when h_s=3 all block choices intersecting that row are forbidden.

For any interval [l,r] within {0,1,2,3}, consider either all 120 seatings with quotas q=(21,26,41,32), or the six seatings through one view with capacities q=(2,2,3,3). The number F of rows whose count interval [a_s,min(b_s,3)] lies entirely inside [l,r] is at most Q=sum(q_l,...,q_r). If F>Q, reject. If F=Q, every other row must have count outside [l,r]. Intersect its interval with the complement: when an endpoint lies in the forbidden interval it can be advanced past that interval, when the other endpoint lies in the interval it can be decreased before it. If both endpoints straddle the interval, retaining the old interval is a sound weakening. For an updated count requirement [L,R], recompute the raw bounds a,b. If a>R or b<L or L>R, reject. If a=R, all ambiguous blocks must contribute zero; if b=L, all must contribute one. Delete precisely the corresponding unsupported options. No other domain deletions occur.

The interval capacities are necessary by distinctness of the ten histograms at each view and the fixed global multiplicities. Domains only shrink, so the bounds from the start of a propagation pass remain valid even if earlier constraints in that pass narrow a domain. A saturation argument using those older bounds still excludes only impossible assignments. Each changed pass removes at least one of the original 80 choices, so iteration terminates. At a fixed point, pick a domain of minimum size greater than one and exhaustively recurse on all its options, restoring the state before each branch. Every possible assignment is retained in at least one branch until it is either rejected by a proved necessary constraint or reaches an all-singleton leaf. Thus **zero surviving leaves proves the scalar system infeasible**. The implementation counts *every* all-singleton fixed point as a survivor, regardless of whether it actually meets additional constraints. The proof does not depend on checking or lifting any leaf.

## 4. Completed exact census

[profile417_42.cpp](../sims/profile417_42.cpp), SHA256 155489e97d9815350a6fcf8c1c92e070afc5793881a5cc09a8a70b224a76ebbb, uses only integer arithmetic and bitsets of at most 120 bits. The four disjoint half-open shards cover all 16,884 orbit indices and all 190 exceptional pairs per orbit. No time, depth, node cutoff, floating-point decision, SAT solver, or heuristic exclusion is used. Branch choice only orders exhaustive cases.

| Orbit range | Roots | DFS nodes | All-singleton leaves |
|---|---:|---:|---:|
| 0–4221 | 801,990 | 544,689 | 0 |
| 4221–8442 | 801,990 | 2,226,590 | 0 |
| 8442–12663 | 801,990 | 237,083 | 0 |
| 12663–16884 | 801,990 | 2,264,940 | 0 |
| Total | 3,207,960 | 5,273,302 | 0 |

All four exit zero. The [machine-readable receipt](profile417-agent42-receipt.csv) records the first rejection reason of every root. Only 14,874 of the 3,207,960 roots pass initial Hall closure; all are eliminated by the exhaustive recursive phase. Root rejection reason 1 alone (four or more fixed color-1 holes in some seat) eliminates 3,176,291 roots. The remaining cases require domain and Hall constraints, not just this initial simple obstruction.

Reproduction from the dossier's sims directory (GNU C++17 with 128-bit unsigned integer support; do not disable assertions):

```sh
g++ -O3 -std=c++17 pack30.cpp -o pack30
./pack30 16 0 pack16.txt
sha256sum pack16.txt
g++ -O3 -std=c++17 profile417_42.cpp -o profile417_42
for x in 0 4221 8442 12663; do
  ./profile417_42 pack16.txt "$x" "$((x+4221))" > "cert-$x.log" || exit 1
done
cat cert-*.log
```

[Profile417.lean](../sims/Profile417.lean), run using Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, proves the profile arithmetic, hole count, general interval-capacity inequality and saturation rule, and extremal forcing implications. All seven declarations checked; profile arithmetic is axiom-free, other proofs use only standard propext, Classical.choice and/or Quot.sound. The 5.27 million-node C++ search is reproducible native computation, not a fully kernel-formalized enumeration. Independent reviewers should reconstruct the geometric and scalar reduction and replay the integer census. Earlier full/scalar SAT attempts timed out and play no role in the result. A stronger early experimental variant used bipartite components and additional coverage inequalities, but the simpler Hall-only program above suffices.

## 5. Consequence and remaining problem

This closes the sole outstanding ten-type profile (after A18's 457/458). Combined with the established arithmetic bound of at least ten, every valid rule in the ordered-neighbor model must use at least eleven distinct histograms. This is a new subclass exclusion, not proof that three symbols cannot suffice. A natural next step is to apply the same one-color projection to eleven-type profiles (or derive a profile-independent histogram count bound). A complete three-symbol impossibility would need to rule out all remaining profiles or an equivalent global obstruction. No increment to verified original-problem count.
