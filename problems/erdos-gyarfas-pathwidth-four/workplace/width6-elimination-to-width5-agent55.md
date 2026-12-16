# Width-six elimination reduction to the width-five theorem

Status: rigorous reduction to a single-edge lifting obstruction; not a proof.

## Reduction

Assume \(G\) has minimum degree at least three, pathwidth at most six, and no cycle of length \(4,8,16,32\). Choose a vertex \(v\) whose interval in a path decomposition has the earliest right endpoint. At the bag where \(v\) disappears, all its neighbors are still present. Thus \(3\le d(v)\le6\), and deleting \(v\) leaves a path decomposition of width at most five.

If \(d(v)\ge4\), then \(G-v\) still has minimum degree at least three. The established width-five theorem immediately gives a 4-, 8-, or 16-cycle in \(G-v\), a contradiction. Therefore any counterexample must have \(d(v)=3\).

The graph induced by \(N(v)\) is a matching: if some \(b\in N(v)\) had two distinct neighbors \(a,c\in N(v)\), then \(v-a-b-c-v\) would be a 4-cycle. On three vertices a matching has at most one edge, so there is an isolated neighbor \(c\). Let the other two neighbors be \(a,b\). The edges \(ca,cb\) are both absent from \(G\).

Form
\[
H=(G-v)+\{ca,cb\}.
\]
Each of \(a,b\) loses the edge to \(v\) and gains one new edge; \(c\) loses one and gains two. Hence \(\delta(H)\ge3\). All three neighbors occur together in the bag where \(v\) disappears, so the two added edges are covered by that bag after removing \(v\); therefore \(\operatorname{pw}(H)\le5\). The width-five theorem supplies a cycle \(C\) in \(H\) of length \(m\in\{4,8,16\}\).

## Cycle lifting: only one obstruction remains

The added edges form the two-edge star \(a-c-b\). A simple cycle \(C\) uses zero, one, or both of these edges.

- If it uses zero, \(C\) is already a forbidden cycle in \(G\).
- If it uses both, they occur consecutively as the path \(a-c-b\). Replacing this path by \(a-v-b\) gives a simple cycle in \(G\) of the same length \(m\), again forbidden.
- If it uses exactly one, say \(ca\), then deleting \(ca\) from \(C\) leaves a path of length \(m-1\) from \(c\) to \(a\) in \(G-v\). Closing it through \(v\) gives a simple cycle in \(G\) of length \(m+1\in\{5,9,17\}\), which is not covered by the target.

Consequently, in a counterexample, every width-five witness cycle produced in this construction must use exactly one of the two added edges. The full width-six problem has been reduced, for this chosen first-forgotten vertex, to understanding this single-edge case.

If \(G[N(v)]\) is empty, any of the three neighbors can serve as the isolated center \(c\), giving three related width-five reductions. If \(G[N(v)]\) consists of one edge, the isolated center is unique. These alternatives may help combine the resulting length-5/9/17 cycles or force a different witness.

## Decisive next investigations

1. Inspect the width-five proof constructively: can its guaranteed 4/8/16-cycle be chosen to use zero or two edges of the distinguished star?
2. On the exact pathwidth-six construction, run the width-five witness procedure on each graph \(H\) above and record which star edge the cycle uses. A counterexample must realize the one-edge obstruction.
3. In the independent-neighborhood case, compare the three star-centered reductions. Determine whether two resulting paths between different neighbor pairs must combine into a 4/8/16/32-cycle.
4. In the one-matching-edge case, exploit the existing triangle \(vab\) together with the forced path from \(c\) to \(a\) or \(b\).

Do not treat this reduction as a proof until the exactly-one-added-edge case is resolved.
