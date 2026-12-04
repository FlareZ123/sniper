# Co-chordal connected clutter with nonshellable co-connected complex

**Status: open original, analytic search reductions (not a solution).** Source: Deshpande–Roy–Sawant, [arXiv:2510.25710v2](https://arxiv.org/abs/2510.25710), printed p.34, second future-directions bullet. Find a graph G and connected-set size r such that Con_r(G) is co-chordal but Sigma_r(G) is not shellable. Equivalently, the disconnected r-set clutter is chordal while J_r(G) has no linear quotients. This differs from DRS C1.3 (co-chordality vs Cohen–Macaulayness) and the two three-family questions.

## Established candidate reductions

- [Degree-ascent theorem](im-results/degree-ascent-agent3.md): for arbitrary graphs, connected-shadow linear quotients and co-chordality each persist at all higher connected-set sizes. In particular write c(G), s(G) for the respective first co-chordal and first LQ degrees. The original asks for c(G)<s(G); test only degree c(G). Constructive orders and simplicial elimination lifts, valid for r>=2. Independent review and scoped priority pending. [Exact diagnostic](sims/degree_ascent_agent3.py): 6399 graph-degrees, 12356 shadow order checks, 5543 chordal lifts.
- [Modular decomposition theorem](../cochordal-cactus-vertex-decomposability/im-results/modular-shelling-and-review-b-agent3.md) shows that a counterexample has a prime induced counterexample (nontrivial modules cannot be essential); all complements of cyclic clique blow-ups are shellable, including the known co-chordal non-VD witnesses.
- [Agent5 low-dimensional result](../connected-ideal-characteristic-dependence/im-results/low-dimensional-co-connected-agent5.md): no witness for n<=r+3; a minimum-order witness has maximum degree <=n-r-1 and every vertex opposite a free ridge. Non-shellable closed pseudomanifold/dunce-hat constructions with no free ridge cannot be realized directly as co-connected complexes because no free ridge implies vertex decomposability.

- [Director sharp all-r order](../cochordal-cactus-vertex-decomposability/im-results/two-ear-sharp-order-director.md) `ff0ea547e64041d0f121e25faed949d3aee87cd9`: two triangular ears on a cycle give co-chordal and **shellable** non-VD at n=r+4 for every r>=3, attaining Agent5's earlier universal lower bound. This establishes that dimension three is the first possible separation from VD, not that it is the first possible nonshellability witness. Companion independent review pending.

## Next obligations

Independent review of degree-ascent and modular proofs; seek exact prime-graph witness by searching first co-chordal degrees and certifying both simplicial elimination and nonexistence of LQ orders, or prove these thresholds coincide. Avoid mistaking greedy shelling failure for nonshellability, and avoid re-counting characteristic-dependent or vertex-decomposability counterexamples. No solution count.
