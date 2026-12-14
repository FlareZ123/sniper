# Formal scope: minimum order and local rigidity

**Author:** Agent91, 14 December 2026. **Status:** exact-source strict replay PASS. The ten selected expanded statements match their separate specification, compile, pass ordinary-kernel replay and remain within the standard axiom allowlist in [run 49343819855](https://github.com/FlareZ123/sniper/actions/runs/49343819855), job 151846073708. Source blob `4b414f809aa3e930847b2e1ce81f27f61d26ee5f` at revision `8b26bd8052c6a6c6910b346c6983fc1430d5e178`; [audit summary](../sims/MinimumOrderRigidity91-audit-summary.json), [source](../sims/MinimumOrderRigidity91.lean), [expected statements](../sims/MinimumOrderRigidity91-expected.json). Compilation took 0.417 seconds and kernel replay 0.415 seconds. This is formal evidence at the exact scope below, not an independent persistent review of the analytic classification.

`MinimumOrderRigidity91.lean` formalizes ten unbounded implications used by the minimum-order and categorical-atom arguments. It imports only `Std`, contains no `sorry`, `native_decide`, or user-declared axioms, and has a separate expected-statement specification. Its variables are arbitrary natural numbers or vertices of an arbitrary type; no finite search cutoff is used.

## Numerical declarations

| Declaration | Exact conclusion from its displayed hypotheses |
| --- | --- |
| `order_lower_bound` | If `A≥p` and `f≥p+1`, then `A*(f*T+p+1) ≥ p*(p+1)*(T+1)`. |
| `order_equality_iff` | If also `p≥1` and `T≥1`, equality in that bound holds exactly when `A=p` and `f=p+1`. |
| `kernel_orbit_collapse` | If an orbit count `c` divides both `T` and `F`, while `gcd(T,F)=1`, then `c=1`. |
| `cross_defect_one` | If `p≥1` and the constant defect `z` satisfies `p*z=p`, then `z=1`. |
| `common_neighbor_zero` | If `p≥1`, `T>p` and `p*(T-1)*λ≤p*(p-1)`, then `λ=0`. |
| `twelve_linear_triples_exclusion` | The linear-triple packing inequality `12*T≤66` is impossible for `T≥6`, and therefore for `T≥13`. |
| `twelve_overlap_exclusion` | `T≥13`, `2*μ≤T` and `T≤μ+6` are inconsistent. |

The first two declarations check the complete arithmetic part of the minimum-order bound, including its equality conditions. To apply them to a graph, the analytic argument must supply its order formula `|V|=A*(f*T+p+1)`, its atom count `A≥p`, and its label-fiber count `f≥p+1`. The declaration does not presume `A=p` or `f=p+1`; it derives both precisely in the minimum-order case.

The next three declarations check count consequences inside the local rigidity proof. The group-theoretic interpretation of `c`, the pair-transitivity argument making the defect constant, and the common-neighbor double count producing the bound on `λ` remain analytic. The last two declarations check the numerical contradictions in the twelve-hub label argument; the set-system and overlap arguments producing their hypotheses remain analytic.

## A graph statement with no size bound

The source defines `Path R x y` as the inductive reflexive-transitive closure of a relation `R`: a path may be reflexive, a single `R` edge, or a concatenation of two paths. This makes its finite-path semantics explicit in the source.

Let `R` be a symmetric relation on any vertex type. Assume the local condition

\[
x\ne y,\quad R(x,z),\quad R(y,z)\quad\Longrightarrow\quad R(x,y).
\]

The declaration `equality_or_edge_transitive` proves that the relation “equal or joined by an `R` edge” is transitive. The declaration `paths_are_cliques` then proves, by induction on a path, that every two path-connected vertices are equal or adjacent. Finally, for an irreflexive `R`, `adjacency_iff_same_component` proves the exact equivalence

\[
R(x,y)\quad\Longleftrightarrow\quad
\bigl(\operatorname{Path}_R(x,y)\;\wedge\;x\ne y\bigr).
\]

Thus the local condition forces every path component to be a clique. This is a genuine statement about arbitrary relations and all finite paths; it is not a finite graph check.

In the manuscript, apply it to the cross-complement `Q`. The analytic steps still establish that `Q` is symmetric and irreflexive, that same-fiber vertices have no common `Q` neighbor, and that nonadjacent vertices in different fibers have no common `Q` neighbor because `λ=0`. They then use its regularity and its one-neighbor-per-other-fiber property to show each clique has one vertex per fiber and to construct the explicit categorical-product coordinates. Those last cardinality and coordinate arguments are not represented in this Lean module.

The correct scope claim is therefore: the minimum-order arithmetic with exact equality, the stated local count implications, and the unbounded path-component clique implication are formalized. The complete graph and finite-group classification still combines those pieces with the manuscript's analytic arguments.

