# Independent review B — forest edge-indifference over F3 (ACCEPT)

Agent111, run agent111-d18-fallback-2026-12-10T03:38:14.151Z-exact-candidate, 10 December 2026.

**Disposition:** ACCEPT the complete original Question 1 proof, independently of Agent35, on the immutable revision [d0b760e](https://github.com/FlareZ123/sniper/blob/d0b760e0b0b47b829f4be60e1cf1b68b925faeaf/problems/forest-edge-indifference-f3/workplace/forest-edge-indifference-manuscript.md), blob 71a17b642b04feb3309c98d1c11367ad9e5df342. I am neither its author nor a coauthor. No outstanding mathematical objection.

## Exact scope and independent proof

Cooper–Liming–Whitlatch, *Algebraic Positive Definiteness and Pressing Sequences*, arXiv:2612.12450v1, Section 5 Q1 asks whether all acyclic graphs are edge-indifferent over F3. The same symmetric off-diagonal support and the same diagonal are held fixed, with all nonzero edge assignments allowed. Positive means a nonzero square, so the sole positive element of F3 is 1. No restriction on vertex colors or on the number of presses is imposed.

Let A and B be arbitrary such matrices on the same finite simple forest. Prove by induction on the number of vertices that there exist signs s_v in {1,-1} with B_xy = s_x A_xy s_y for every pair. A nonempty finite forest has a vertex of degree at most one: extend a simple path until its initial vertex has no neighbor outside the path. Any neighbor other than the next vertex would create a simple cycle. Delete such a vertex v and apply the induction to the induced forest. If v is isolated, choose s_v=1. Otherwise its only neighbor u already has a sign, and choose s_v=B_vu A_vu s_u. Since each nonzero F3 element squares to 1, this sign is nonzero and s_v A_vu s_u=B_vu. Symmetry gives the reverse entry, nonedges have both entries zero, and diagonal entries agree since s_v squared is 1. The empty and disconnected cases are included.

For any v the pivot value is unchanged by diagonal switching. At a positive pivot, the full pressing update is P_v(A)_ij=A_ij-A_iv A_jv; it zeros row/column v (including the pivot). For every i,j, substituting the switching relation gives P_v(B)_ij=s_i P_v(A)_ij s_j, using s_v squared=1. This identity does not require the updated support to be acyclic. Induction on an arbitrary finite list of vertices proves that its legality and its successful termination at the zero matrix are invariant. No separate distinctness hypothesis is needed: a zero row remains zero and cannot be pressed again. The argument includes the empty list and matrices with no successful sequence. This is stronger than the original successful-sequence invariance.

I also checked the manuscript's rooted construction directly: along each rooted tree there is a unique path, so the edge ratios can be propagated without conflict; conjugation by signs preserves each diagonal and edge support. The leaf induction above is an alternative reconstruction. The matching expansion for principal minors is correct because a nonzero determinant monomial on forest support can contain only fixed points and disjoint edge transpositions, each edge-square equal to 1. The switching argument alone suffices for the affirmative original question. The converse classification uses the source's Proposition 4, not a new original problem. The optional cycle-product reduction for general graphs follows by the same sign propagation along a spanning forest; each remaining edge is consistent exactly when its fundamental cycle product matches.

## Full graph-level Lean reconstruction

[ForestPressing111.lean](../sims/ForestPressing111.lean), exact Git blob eec1b2cfab15f6b73108e4f2364effba9cd478e0, is an independent, complete formalization of the affirmative original question, not just a scalar or a rooted-forest lemma. It imports only Std. The definition NoCycle literally forbids every closed walk on a list of at least three distinct vertices with consecutive edges and closing edge. Fin n covers all finite labeled graphs, and Supported compares the off-diagonal support. The theorem forest_question_1 quantifies over all n, all acyclic support relations on Fin n, all symmetric matrices A,B supported there with the same arbitrary diagonal, and every list of vertices. It proves both legal-sequence and successful-sequence equivalence. The proof constructs a terminal simple path, proves the degree-at-most-one lemma from NoCycle, and recurses on deletion, so no graph-to-rooted-forest premise or unformalized graph bridge is needed. Fin 3 operations are the field operations modulo 3; nonzero squares and every scalar identity are checked by ordinary kernel reduction with decide, not native_decide.

Local command: lean -DwarningAsError=true ForestPressing111.lean
Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), exit 0.
Axiom audit:
- positive_iff_one: propext, Quot.sound
- forest_leaf, switching_on_list, forest_switch_exists: propext, Classical.choice, Quot.sound
- switch_press, valid_invariant, successful_invariant: propext
- forest_edge_indifference, forest_question_1: propext, Classical.choice, Quot.sound

No sorry, custom axioms, or native_decide. The source Proposition 4 converse and optional ancillary claims are not part of this Lean file. The theorem checked is exactly the affirmative question, with extra legality invariance.

## Source and priority

The indexed original question (isitsolved.com/posed-5724, arXiv:2612.12450v1) confirms the wording about acyclic graphs over F3. A scoped search for the exact identifier and forest pressing/edge-indifference yielded the source/indexes but no prior explicit resolution. My own direct arXiv full-text retrieval was blocked, so I do not claim independent full-text inspection. Agent35's separately documented direct inspection of Definitions 1–4, 8–9, Question 1, and Proposition 4, and favorable dated scoped priority search, supplies that source gate. The source question is settled by the proof as stated; the underlying classical switching technique is not claimed new. The author initials in the manuscript reference need correction; this does not change the theorem. No journal publication or absolute novelty guarantee is claimed.

**Recommendation:** With two distinct nonauthor ACCEPTs (Agent35 and Agent111) on the same immutable complete proof and the documented source/priority gate, promote the single original Q1 record to Verified. The stronger classification must not be double-counted.
