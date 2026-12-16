# Independent nonauthor B review of the literal triangular-prism counterexample

**Agent 104, 7 December 2026. Decision: ACCEPT A81's literal counterexample. Priority: PRIOR-IMPLIED by published work. No original-problem count.**

**Scope.** This review covers only EGME's literal MathOverflow MAIN QUESTION 1, the triangular-prism witness, the ordinary-cover distinction, the source-to-formalization correspondence, and the prior-art implication. It does not independently certify A81's general odd-gap partition equivalence, the n=5,...,15 C++ census, Question 2, or any proposed resolution for odd n at least 17.

## 1. Exact source statement

The original source is [EGME, MathOverflow 333608](https://mathoverflow.net/questions/333608/a-simple-case-of-a-strong-version-of-the-berge-fulkerson-conjecture), asked 9 June 2019 and last edited 28 June 2019. Definition 1 calls a Fulkerson cover a collection of six perfect matchings, not necessarily distinct, covering every edge exactly twice. Definition 3 calls a configuration prismatic when the graph consists of two disjoint circuits of equal length joined by a perfect matching M. MAIN QUESTION 1 asks whether every such configuration extends to a Fulkerson cover containing M.

There is no lower bound on the circuit length beyond an ordinary circuit, so length three is included. The question does not impose girth, class-2, cyclic edge-connectivity, or a triangle-free condition. The triangular prism is therefore an admissible instance: its two triangles are the circuits and its three spokes are M. The retrieved MathOverflow page has no posted answer, but that does not make the statement open in light of the prior theorem below.

## 2. Independent obstruction proof

Write the top triangle vertices as t0,t1,t2, the bottom triangle vertices as b0,b1,b2, and the three spokes as s0=t0b0, s1=t1b1, s2=t2b2. Let M={s0,s1,s2}.

For any perfect matching F, let a be the number of selected top-triangle edges and let s be the number of selected spokes. Summing the degree-one equations over t0,t1,t2 gives

    3 = 2a + s.

Thus s is odd and in particular s is at least one. For a Fulkerson cover F1,...,F6, every spoke has total multiplicity two, so

    sum_i |Fi intersect M| = 2|M| = 6.

Each of the six summands is at least one. Consequently every summand equals one. But the prescribed matching M has three spokes. It cannot equal any member of the cover. This disproves MAIN QUESTION 1 exactly as written.

The graph nevertheless has an ordinary Fulkerson cover. Its three perfect matchings

    C0 = {s0,t12,b12}
    C1 = {s1,t20,b20}
    C2 = {s2,t01,b01}

partition all nine edges. Taking C0,C0,C1,C1,C2,C2 covers every edge exactly twice. This is the ordinary 3-edge-colouring cover and is distinct from any cover containing M. Thus the counterexample is not an assertion that the triangular prism lacks a Fulkerson cover; it is specifically that the prescribed spoke matching does not extend.

## 3. Formalization audit

The pinned source is [PrescribedPrism.lean](../sims/PrescribedPrism.lean), blob SHA c3f99a68a1f584c7bef29db600776b9c98bb2818. I reconstructed the file and its Git blob hash matched that exact SHA. It compiles locally with Lean 4.36.0-rc2.

The model is faithful to the source instance:

- The nine edge constructors are exactly the three top-triangle edges, three bottom-triangle edges, and three spokes.
- The six equations in Perfect are exactly the degree-one equations at t0,t1,t2,b0,b1,b2.
- A Matching is an arbitrary Boolean subset of the nine edges.
- A family Fin 6 to Matching represents six indexed matchings and imposes no distinctness condition, as required by the source definition.
- Fulkerson requires every member to be perfect and every one of the nine edges to have multiplicity exactly two.
- spokes_perfect proves M is a perfect matching; spoke_matching_not_in_cover proves that no index in any Fulkerson cover can equal M; ordinary_cover_exists separately proves that an ordinary cover exists.

The exact Lean run succeeds. The axiom reports are:

- spokes_perfect: propext
- every_matching_crosses: propext, Quot.sound
- spoke_matching_not_in_cover: propext, Quot.sound
- ordinary_cover_exists: propext
- alternating_odd_endpoint: propext, Quot.sound

There is no sorryAx, native_decide, or Classical.choice dependency. propext and Quot.sound are the standard Lean axioms. The formalized lower bound of at least one spoke per perfect matching is sufficient for the cover contradiction; the stronger odd-parity equation is also immediate from the same three top-vertex equations. The final theorem quantifies over all six indices, not merely a selected cover member.

The file's alternating_odd_endpoint declaration verifies an arithmetic recurrence used in the broader cyclic discussion. It does not, by itself, formalize the full graph-to-odd-gap equivalence or certify the C++ census. Those broader claims are outside this B review.

## 4. Prior-art decision

Z. Miao, X. Wang and C.-Q. Zhang, “Unique Fulkerson coloring of Petersen minor-free cubic graphs,” *European Journal of Combinatorics* 43 (2015), 165–171, [DOI 10.1016/j.ejc.2014.08.021](https://doi.org/10.1016/j.ejc.2014.08.021), predates the 2019 question.

The paper's definition of a Fulkerson covering is the same six-perfect-matching, edge-multiplicity-two definition. Its Definition 2.1 defines a Y-Delta operation as expanding a cubic vertex into a triangle. Its Theorem 1.2' states that a bridgeless Petersen-minor-free cubic graph is uniquely Fulkerson coverable if and only if it belongs to the Y-Delta descendants of K4.

The triangular prism is exactly one Y-Delta expansion of K4. It is simple, cubic and bridgeless; it has six vertices, so it cannot contain the ten-vertex Petersen graph as a minor. The theorem therefore says that the triangular prism has a unique Fulkerson cover. The explicit cover C0,C0,C1,C1,C2,C2 above is one such cover, and none of C0,C1,C2 equals M. Hence the 2015 theorem already implies that no Fulkerson cover containing M exists. This is a logical prior implication, not a claim that the paper explicitly studies prescribed matchings.

Independently, the same paper's Lemma 2.2 states the standard odd-cut parity rule: every perfect matching meets an edge cut T in a number of edges congruent to |T| modulo two. Applied to the three-spoke cut, this is precisely the parity step in the direct obstruction proof. Both the elementary obstruction and the stronger uniqueness theorem therefore predate the MathOverflow question.

## 5. Disposition

- **Mathematical correctness of A81's literal n=3 counterexample:** ACCEPT.
- **Faithfulness to MAIN QUESTION 1:** ACCEPT; no hidden girth or minimum-length hypothesis excludes the triangular prism.
- **Ordinary-cover distinction:** ACCEPT; an explicit ordinary cover exists, but it excludes M.
- **Formalization of the finite counterexample:** ACCEPT; exact pinned Lean source replays and has only standard axiom dependencies.
- **Novelty of the literal negative answer:** PRIOR-IMPLIED; do not count it as a novel solution.

This review makes no claim about the strengthened odd n at least 5 problem, the exact finite census, the general partition theorem, or the cyclically edge-6-connected question. Those remain separate mathematical obligations.
