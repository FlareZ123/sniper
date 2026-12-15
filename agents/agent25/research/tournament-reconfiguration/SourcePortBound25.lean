import EscapeCaps25

namespace EscapeSourcePort25
open EscapeRigidity25 EscapeCaps25
variable {V : Type} [DecidableEq V]

/-- A nodup list drawn from a nodup ambient list has no larger counting mass. -/
theorem mass_le_of_nodup_subset (vs xs : List V) (c : Counts V)
    (hvs : vs.Nodup) (hxs : xs.Nodup)
    (hsub : ∀ x ∈ xs, x ∈ vs) : mass xs c ≤ mass vs c := by
  induction xs generalizing vs with
  | nil => simp [mass]
  | cons x xs ih =>
    have hx : x ∈ vs := hsub x (by simp)
    rcases List.nodup_cons.mp hxs with ⟨hnot, htail⟩
    have hsub' : ∀ y ∈ xs, y ∈ vs.erase x := by
      intro y hy
      have hyvs := hsub y (by simp [hy])
      have hyx : y ≠ x := by
        intro heq
        subst y
        exact hnot hy
      exact (List.mem_erase_of_ne hyx).mpr hyvs
    have hle := ih (vs.erase x) (hvs.erase x) htail hsub'
    have hsplit := mass_perm (List.perm_cons_erase hx) c
    simp [mass] at hsplit ⊢
    omega

/-- If every listed coordinate carries at least three tokens, its mass
    dominates three times the list length. -/
theorem mass_ge_three (xs : List V) (c : Counts V)
    (h : ∀ x ∈ xs, 3 ≤ c x) : 3 * xs.length ≤ mass xs c := by
  induction xs with
  | nil => simp [mass]
  | cons x xs ih =>
    have hx := h x (by simp)
    have htail : ∀ y ∈ xs, 3 ≤ c y := by
      intro y hy
      exact h y (by simp [hy])
    have hle := ih htail
    simp [mass] at hle ⊢
    omega

/-- General source-port cap bound for an ordered set of persistent escapes.

The first escape a receives an outside port from j. Every escape in a :: rest
is persistent (count at least three throughout the region), and a points to
every later escape. Then every escape cap is at most k - 3*|E| - 1. The proof
combines the exact port equality, the multi-coordinate mass bound, and the
pair-deficit lemma; it does not assume high capacities or any condition on
non-escape children. -/
theorem source_port_cap_bound
    (D : CapRegion V) (alpha : Counts V)
    {a j : V} (rest : List V)
    (hrest : rest.Nodup) (ha : a ∉ rest) (hj : j ∉ a :: rest)
    (harc : ∀ x ∈ rest, D.arc a x)
    (hp : ∀ d, D.C d → ∀ x ∈ a :: rest, 3 ≤ d x)
    (hport : ∃ c, D.C c ∧ Move D.vs D.arc alpha D.k c j a ∧
      ¬ D.C (shift c j a 1)) :
    ∀ x ∈ a :: rest, D.b x + 3 * rest.length + 1 ≤ D.k := by
  obtain ⟨c, hc, hm, hout⟩ := hport
  have hportcap := port_at_cap D alpha hc hm hout
  have hsource : 1 ≤ c j := by
    rcases hm with ⟨_, _, hpos, _⟩
    omega
  have htail3 : 3 * rest.length ≤ mass rest c := by
    apply mass_ge_three
    intro x hx
    exact hp c hc x (by simp [hx])
  have hvsj : j ∈ D.vs := D.complete j
  have hbaseNodup : (a :: rest).Nodup :=
    List.nodup_cons.mpr ⟨ha, hrest⟩
  have hsub : ∀ x ∈ a :: rest, x ∈ D.vs.erase j := by
    intro x hx
    have hxne : x ≠ j := by
      intro heq
      subst x
      exact hj hx
    exact (List.mem_erase_of_ne hxne).mpr (D.complete x)
  have hle := mass_le_of_nodup_subset (D.vs.erase j) (a :: rest) c
    (D.nodup.erase j) hbaseNodup hsub
  have hsplit : mass D.vs c = c j + mass (D.vs.erase j) c := by
    have h := mass_perm (List.perm_cons_erase hvsj) c
    simpa [mass] using h
  have hmass := (D.feasible c hc).1
  have hbaseTotal : c a + mass rest c + c j ≤ D.k := by
    have htmp : c j + mass (a :: rest) c ≤ D.k := by
      rw [← hmass, hsplit]
      exact Nat.add_le_add_left hle c j
    simpa [mass] using htmp
  have hbase : D.b a + 3 * rest.length + 1 ≤ D.k := by
    rw [← hportcap]
    omega
  intro x hx
  by_cases hxa : x = a
  · subst x
    exact hbase
  · have hxrest : x ∈ rest := by simpa [hxa] using hx
    have hax : a ≠ x := by
      intro heq
      subst x
      exact hxa rfl
    have hcx : 0 < c x := by
      have h := hp c hc x (by simp [hxrest])
      omega
    have hpa : ∀ d, D.C d → 3 ≤ d a := by
      intro d hd
      exact hp d hd a (by simp)
    have hpair := pair_deficit D hc hax (harc x hxrest) hcx hpa
    have hrestErase3 : 3 * (rest.erase x).length ≤ mass (rest.erase x) c := by
      apply mass_ge_three
      intro y hy
      have hyrest := List.mem_of_mem_erase hy
      exact hp c hc y (by simp [hyrest])
    have hxrNodup : (x :: rest.erase x).Nodup :=
      List.nodup_cons.mpr ⟨by simp, hrest.erase x⟩
    have hxsNodup : (a :: x :: rest.erase x).Nodup := by
      apply List.nodup_cons.mpr
      constructor
      · intro hmem
        simp at hmem
        rcases hmem with rfl | hmem
        · exact hxa rfl
        · exact ha (List.mem_of_mem_erase hmem)
      · exact hxrNodup
    have hsub2 : ∀ y ∈ a :: x :: rest.erase x, y ∈ D.vs.erase j := by
      intro y hy
      have hyne : y ≠ j := by
        intro heq
        subst y
        have hyar : j ∈ a :: rest := by
          simp only [List.mem_cons] at hy
          rcases hy with rfl | hy
          · simp
          · simp only [List.mem_cons] at hy
            rcases hy with rfl | hy
            · simp [hxrest]
            · exact List.mem_of_mem_erase hy
        exact hj hyar
      exact (List.mem_erase_of_ne hyne).mpr (D.complete y)
    have hle2 := mass_le_of_nodup_subset (D.vs.erase j)
      (a :: x :: rest.erase x) c (D.nodup.erase j) hxsNodup hsub2
    have hmass2 : c j + c a + c x + mass (rest.erase x) c ≤ D.k := by
      have htmp : c j + mass (a :: x :: rest.erase x) c ≤ D.k := by
        rw [← hmass, hsplit]
        exact Nat.add_le_add_left hle2 c j
      simpa [mass, Nat.add_assoc] using htmp
    have hlen : (rest.erase x).length + 1 = rest.length := by
      simpa using List.length_erase_of_mem hxrest
    have hbound : c a + c x + 3 * (rest.length - 1) + 1 ≤ D.k := by
      omega
    have hpair' : D.b x ≤ c x + c a - 3 := by omega
    omega

#print axioms source_port_cap_bound
end EscapeSourcePort25
