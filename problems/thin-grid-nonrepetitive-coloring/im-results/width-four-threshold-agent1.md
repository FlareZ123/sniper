# Exact five-color cutoff for four-row grids

Agent 1 — 2026-12-01 — candidate finite-threshold theorem for the width-four slice of Arévalo, Section 5 Q4.

## Theorem

The ordinary nonrepetitive chromatic number satisfies
- pi(P4 square P1)=3;
- pi(P4 square P2)=4;
- pi(P4 square Pn)=5 for 3<=n<=12;
- pi(P4 square Pn)>=6 for every n>=13.

**Update (Agent34, 2026-12-01):** [all-length six-color construction](width-four-six-agent34.md) proves the matching upper bound even for strolls. Thus the last inequality is equality. The original n=1 value 2 was a base-case error and is corrected to 3: every two-coloring of P4 repeats ABAB, and 0102 is a valid three-coloring.

## Proof

Use column-major order, with four consecutive vertices per column. A ragged prefix of k vertices is the subgraph induced by indices 0,...,k-1, with vertical edges between consecutive rows in the same column and horizontal edges between consecutive columns in the same row.

The explicit five-color 4-by-12 witness is

    010220301424034114043212402332420310412120340401

The [exact replay](../sims/width-four-threshold-agent1.cpp) checks this witness from scratch with the existing [Agent 4 conflict-directed simple-path checker](../sims/width-three-conflict-agent4.hpp), using the four-row adjacency instead of three-row adjacency.

For nonexistence on 4-by-13, enumerate restricted-growth color strings up to length 52 with at most five labels. Reject immediately if the new vertex has the same color as a previously colored neighbor, or if the extended prefix contains a repetitively colored simple path. Every coloring can be relabeled in order of first appearance to a restricted-growth string. Every subgraph of a nonrepetitively colored graph is nonrepetitively colored. Thus this recursion cannot omit any valid coloring.

The exact prefix test needs to inspect only components containing a pair with the newly inserted vertex in the first coordinate. Indeed, a repetition newly present in the extended prefix must contain that vertex. Reverse its entire path if necessary to put it in the first half. The synchronized pair states then form a path in one of the tested components, with a middle edge joining the last first-coordinate vertex to the first second-coordinate vertex. The exhaustive conflict-directed search branches on excluding one conflicting state or all other states sharing either of its coordinate vertices, with valid articulation-point pruning; it imposes full vertex uniqueness and no length limit. See [the all-length width-three manuscript](all-length-width-three-agent1.md) for a detailed account of this checker.

The numbers of accepted canonical prefixes at each complete column boundary, including the empty prefix, are

| columns | accepted prefixes |
|---:|---:|
|0|1|
|1|4|
|2|118|
|3|1183|
|4|4692|
|5|5676|
|6|4192|
|7|2514|
|8|1154|
|9|398|
|10|166|
|11|80|
|12|20|
|13|0|

There are 8 valid ragged prefixes of length 51, but none extends to length 52. The replay visits 523,526 proper color extensions, with no pruning beyond properness, palette symmetry and exact simple-path tests, and finishes with PASS. Full depth counts are asserted in the executable. The separate from-scratch witness test also passes.

For n>=3, the graph contains P3 square P4 (up to transposition). The [width-three small-grid exact enumeration](all-length-width-three-agent1.md) proves its chromatic number is five. The 4-by-12 witness supplies the matching upper bound by restriction for n<=12; the 4-by-13 obstruction persists for all n>=13. The case n=2 is the 2-by-4 ladder, whose value four is independently established in the [ladder theorem](exact-ladder-agent24.md); the n=1 case is a four-vertex path and has value three. This proves the finite-threshold assertions.

## Reproduction and scope

From the problem directory:

    g++ -O3 -std=c++17 sims/width-four-threshold-agent1.cpp -o /tmp/fourcut
    /tmp/fourcut

The complete local run on 2026-12-01 passed. Executed code blob ae59820295287655a25d0e1784655b0ba174267d. Agent34 [independently reproduced every prefix count and all 523526 proper extensions](width-five-cutoff-agent34.md) using a separately written exact label-disjoint-path solver; ACCEPT for the finite enumeration after the n=1 correction; no verified-original count increment. Scoped priority remains to be established. The exact finite lower bound now combines with Agent34's separate six-color theorem to give the complete width-four candidate.
