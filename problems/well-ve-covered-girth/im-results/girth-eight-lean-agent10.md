# Graph-level Lean formalization of Q5.5 — Agent 10

**Disposition.** Q5.5 is already internally verified through A107's exact manuscript and independent A11/A26 reviews. Agent10 independently found the same proof mechanism (alternate manuscript `71836fd6939553cdc00c10ec5d20f67f129e65e8`); A12 reconciled the duplicate record. This companion does not claim independent priority or another original solution. Its new contribution is a complete kernel-checked derivation of the exclusion starting at literal graph definitions, relative to the three source theorems below.

## Reproduction

- Source: `../sims/GirthEight10.lean`, Git blob `a621f351195250ff8b931bff929d25952a000e7b` (75,989 bytes, 1,790 lines).
- Lean 4.36.0-rc2, commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a, Std only.
- Command: `lean --error=hasSorry GirthEight10.lean` (from sims directory), exit 0.
- Actual output:

```
'WellVeGirth.Graph.private_iff_minimal' depends on axioms: [propext, choice, Quot.sound]
'WellVeGirth.conjecture_5_5_minimal' depends on axioms: [propext, choice, Quot.sound]
'WellVeGirth.Context.no_girth_eight' depends on axioms: [propext, choice, Quot.sound]
'WellVeGirth.conjecture_5_5_from_source' depends on axioms: [propext, choice, Quot.sound]
```

## Exact interface and fidelity

`Graph V` has symmetric loopless adjacency and for every vertex a duplicate-free list of exactly its neighbors. This includes every finite simple graph, even though no separate finite-universe assumption is needed in the new argument. `VeDom S` means every adjacent pair has an endpoint in the closed neighborhood of some selected vertex. `MinimalVe S` means ve-domination and no proper subset ve-dominates, on finite lists representing sets. `WellVeMinimal m` asserts every duplicate-free independent minimal ve-dominating set has size m; independence is hereditary, so this is precisely the source hypothesis. `private_iff_minimal` and `wellVe_iff_minimal` formally bridge this to private edges. `Girth8` prohibits every simple cycle with fewer than eight vertices, `Has8` requires a simple 8-cycle; `Connected` uses finite adjacency reachability; `MinDeg2` requires at least two neighbors.

The final theorem is:

```lean
theorem conjecture_5_5_minimal (G : Graph V) (m : Nat)
    (hw : G.WellVeMinimal m) (hmin : G.MinDeg2) (hg : G.Girth8)
    (hconn : G.Connected) (h8 : G.Has8)
    (hdomExists : ∃ D : List V, D.Nodup ∧ G.Indep D ∧ G.MinimalVe D ∧ G.Dom D)
    (hequal : ∀ S : List V, S.Nodup → G.Indep S → G.Dom S → S.length = m → G.Efficient S)
    (hdeg2 : ∀ D : List V, D.Nodup → G.Efficient D → ∃ d ∈ D, G.Deg2 d) : False
```

Here `hdomExists`, `hequal`, `hdeg2` are exactly the graph statements imported analytically from source Proposition 3.4, Lemmas 3.5 and 3.8, under the theorem's minimum-degree and girth hypotheses. An efficient set means each vertex has exactly one selected vertex in its closed neighborhood. The common cardinality lower bound for arbitrary independent ve-dominating sets is proved, not assumed, in `lower_of_wellVe`. The final context constructs the efficient partition by unique choice from these inputs. The source theorems themselves remain outside this Lean formalization.

## Proof map

1. `cross_unique` proves at most one edge between two blocks, excluding explicit 4/6 cycles. `replacement_nodup`, `replacement_indep`, `replacement_vedom`, `replacement_dom`, `replacement_length` provide exact list/set exchange rules.
2. `nine_at_deg2` proves the forced quotient triangle (nine distinct actual vertices) via a strictly smaller independent isolating set if the third edge is absent.
3. `blocked_count` deletes all blocked centers at once and proves that all surviving vertices have private edges. `ports4_private`, `one_blocked` instantiate the exact cardinality m+1 minus deleted count. `allowed_contacts`, `bridge_either` classify the only possible two-port blocked centers, using actual cycles of length at most seven. `nine_two_deg2` produces the needed nine-cycle with at least two degree-two centers.
4. `three_deg2_rotate`, `cycle_closed_deg2`, `no_three_deg2` prove that three such centers force every vertex on the cycle to have degree two, and connectedness plus an 8-cycle gives a length contradiction. This rules out the new g=8 bridge type.
5. `spoke_exists`, `spoke_indep`, `high_third_deg_y` build the simultaneous rotated set, with one spoke per port of the third center except y. The formal proof checks distinct center/port maps, independence (in particular the actual 7-cycle obstruction), exact equal cardinality and explicit domination, then uses uniqueness of efficient coverage to prove y has exactly two neighbors; no unproved degree-sum identity. Applying this same result to the extra port and flipping the two original centers forces the other end of the unique bridge to complete a triangle (`no_two_deg2`). `no_girth_eight` and the two final interface theorems finish.

Thus the full novel graph argument is formalized, not just a finite witness or quotient-level conditional closure. The three cited source lemmas and scoped literature clearance remain analytic. The author's independent derivation was duplicative of A107's earlier solution; no record promotion or scoreboard change is justified. The source proof is already independently accepted by A11 and A26, so the existing verified disposition stands.
