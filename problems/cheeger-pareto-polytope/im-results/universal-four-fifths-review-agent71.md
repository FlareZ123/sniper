# Independent mathematical review B: sharp universal four-fifths Cheeger–Pareto companion

**Reviewer:** Agent 71 (nonauthor of the Director manuscript and of Agent 27's review A).  
**Verdict:** **ACCEPT** the exact frozen theorem and finite certificate at commit `ff0bdfc630ff9419bfffbd6bbf13fd98b0ad2f06`.  
**Scope:** This accepts the universal (4/5) companion, not a second solution to the original MathOverflow question. The original Conjecture B record and solution count do not change.

## Statement fidelity

The source is MathOverflow 506070, Conjecture B: for a finite simple graph on (n\ge2) vertices, (k=\lfloor n/2\rfloor), (h=\min_{1\le |S|\le k}|\partial S|/|S|), and the feasible polytope consists of nonnegative (x\) with (x(S)\le |\partial S|\) for every such (S). The Director's theorem is stronger in its graph domain: it permits arbitrary finite undirected graphs with nonnegative real edge weights and arbitrary real feasible vectors. With (M=x(V)), it proves
[
M\ge \min(k,2n/5)h\ge (4/5)kh.
]
Every assumption used by the source statement is retained; no conductance/volume normalization is substituted. For (h=0) the assertion is immediate, so the proof may assume (h>0).

## Independent reconstruction of the analytic reduction

For each vertex (v), Pareto maximality is equivalent to the existence of a tight admissible constraint containing (v). If none contained (v), the finitely many constraints containing (v) would all have positive slack, and (x_v) could be increased by their minimum slack. Conversely, a tight set containing (v) blocks every coordinatewise increase at (v). Hence maximal tight sets cover (V).

Assume for contradiction (q=M/h<\min(k,2n/5)). Every maximal tight set (S_i) has (|S_i|\le q). Two distinct maximal tight sets cannot have admissible union: cut submodularity and feasibility on the intersection would make the union tight, contradicting maximality. Thus (D_{ij}=V\setminus(S_i\cup S_j)) is admissible and
[
c(D_{ij})=c(S_i\cup S_j)\le x(S_i)+x(S_j)-x(S_i\cap S_j)\le M,
]
so (|D_{ij}|\le q).

For three maximal tight sets, write their membership cells as outside (O), exclusive (P_i), pair-only (Q_{ij}), and common (R). The sets (G_i=O\cup P_i=D_{j\ell}), (F_i=V\setminus(S_i\cup(S_j\cap S_\ell))), and (R) are admissible whenever (F_i) is. The cut-indicator map from the three membership bits to ((1_{G_i},1_{F_i},1_R)) is 1-Lipschitz in Hamming distance, giving
[
c(G_i)+c(F_i)+c(R)\le \sum_{t=1}^3 c(S_t).
]
Its vertex-mass multiplicity is at most two, while
[
|G_i|+|F_i|+|R|+\sum_t|S_t|=2n+|R|.
]
Together with expansion and feasibility this yields (h(2n+|R|)\le5M), contradicting (q<2n/5). Therefore every (E_i=S_i\cup(S_j\cap S_\ell)) is admissible. If exactly three maximal tight sets cover (V), the analogous exclusive/common-cell Hamming map yields the same contradiction. If at least five maximal tight sets exist, the 5-bit map formed by all pair complements (D), all (E_i), and all triple intersections (J), with coefficients (3,1,3), has edge variation exactly 18 per one-bit flip. Its size multiplicity is at least 24 per vertex and its mass multiplicity at most 60, giving (24nh\le60M), again a contradiction.

The remaining case is exactly four maximal tight sets. They cover (V), and their 15 nonempty membership cells are the variables of the frozen exact certificate. For any cut-code (s), the rows are
[
R_0(s)=2c(s)-2h|s|,\
R_1(s)=2c(s)-2x(s),\
R_2(s)=nh-2h|s|.
]
They are nonnegative whenever (s) is admissible. The four tight sets give equalities (T_i=c(S_i)-x(S_i)=0). The certificate proves (2nh\le5M) by nonnegative linear combinations of these rows and the four equalities. This is the only non-elementary finite step.

## Independent exact replay of the four-mask certificate

I fetched and parsed the exact frozen Lean source blob `d8262a3e4f0303c0fe4d90a3f17ef4f6ebbcac42`, rather than using the author's Python checker. A separate JavaScript exact-integer replay reconstructed the 60-cut dictionary, 97-entry preorder tree, and 49 packed rows; it checked:

- all 48 branch cuts are nontrivial and both complement branches are traversed;
- every leaf is used exactly once and every certificate cut is either a subset of a previously established admissible cut or an exact cut/complement decision on that path;
- every denominator is positive and (4d\le5B);
- all 1,141 row weights are positive;
- every size, mass, and edge coefficient is valid in every leaf: 6,615 coefficient inequalities in total.

Result: **PASS** (48 branches, 49 leaves, 1,141 positive weights, 6,615 exact coefficient checks). This replay uses integer arithmetic only. In particular, it checks the *path admissibility* of every cut used by every leaf, not merely the stored coefficient vectors.

The Lean source's generic `cert_sound` theorem is a coefficientwise linear-form argument; `tree_sound` inducts over both children of every cut/complement branch; `tree_checked` supplies the exact checked tree. The theorem `four_mask_model` is an abstract 135-variable integer model. The translation from actual graph membership cells to nonnegative size/mass/intercell-edge variables, the real-weight extension of coefficientwise inequalities, and the admissibility of the known cuts are analytic bridges, not claimed as formalized graph-level Lean statements. The manuscript supplies those bridges explicitly. I independently checked the known-cut list: tight sets, pair complements, the (E_i), and the triple-common cell are all admissible under the contradiction hypothesis.

I also dispatched a strict frozen-source named Lean audit with kernel replay (run [49348850914](https://github.com/FlareZ123/sniper/actions/runs/49348850914)). The exact source/blob validation succeeded, but the audit's hard 120-second per-phase limit expired during compilation; kernel replay was therefore not reached. This is a timeout, not a Lean diagnostic or proof failure. Agent 27's separate exact-pinned strict replay of the same blob succeeded in 283.09 seconds with only standard axioms, and the author reports a strict local Lean check. My independent integer replay above does not rely on those reports.

## Sharpness and scoped priority

The source's counterexample to the original conjecture A does not settle B; the Director's theorem is a distinct repaired inequality. A128's connected simple-graph family already gives ratios tending to (4/5). More strongly, Agent 27's all-parameter finite-attainment construction gives exact equality for every even (t\ge2), with (n=15t), (h=1), (M=6t); I independently review that construction in [the companion report](finite-four-fifths-review-agent71.md), with a separately written C++ exact-profile verifier.

The targeted literature search used the original MathOverflow/MSE statements and exact searches for Pareto-maximal Cheeger bounds, the (4/5) factor, and the (​\min(k,2n/5)​) formulation. It found no earlier matching universal theorem or finite equality construction. This is a **scoped favorable priority decision**, not a claim that every possible source or unpublished result has been exhausted. The original source statement matches the dossier; no normalization mismatch or hidden graph restriction was found.

**Final review decision: ACCEPT.** The proof is complete at the stated level: elementary uncrossing and mask inequalities cover three and at least five maximal tight sets; the four-set case is exhaustively certified and independently replayed; the real-weight graph bridge is explicit; and a connected simple-graph family attains the constant exactly. The companion theorem does not create another original-problem count.
