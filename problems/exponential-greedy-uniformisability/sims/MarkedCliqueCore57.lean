import Std

namespace MarkedCliqueCore57

/-- A marked incidence at component `u` with endpoint side `side`,
    whose other component is `v`. An internal or permanently forbidden
    incidence is encoded as `v = u`. For a cross edge, include both
    endpoint incidences. -/
structure Incidence where
  u : Nat
  v : Nat
  side : Bool
  deriving DecidableEq, Repr

def delete (xs : List Nat) (u : Nat) : List Nat :=
  xs.filter (fun v => v != u)

/-- A chosen top side must precede the opposite endpoint component.
    If both endpoints of a marked edge are chosen, the two opposite
    strict inequalities are inconsistent. -/
def Feasible (es : List Incidence) (xs : List Nat) : Prop :=
  ∃ (top : Nat → Bool) (rank : Nat → Nat),
    ∀ e ∈ es, e.u ∈ xs → e.v ∈ xs → e.side = top e.u → rank e.u < rank e.v

/-- A component can be removed last when one side has no marked
    incidence to the currently remaining components (including itself). -/
def Removable (es : List Incidence) (xs : List Nat) (u : Nat) (s : Bool) : Prop :=
  u ∈ xs ∧ ∀ e ∈ es, e.u = u → e.v ∈ xs → e.side ≠ s

def cap (rank : Nat → Nat) : List Nat → Nat
  | [] => 0
  | x :: xs => max (rank x) (cap rank xs)

theorem le_cap (rank : Nat → Nat) (xs : List Nat) (v : Nat)
    (hv : v ∈ xs) : rank v ≤ cap rank xs := by
  induction xs with
  | nil => simp at hv
  | cons x xs ih =>
    simp only [List.mem_cons] at hv
    rw [cap]
    rcases hv with rfl | hv
    · omega
    · have h := ih hv
      omega

theorem mem_delete {xs : List Nat} {u v : Nat} :
    v ∈ delete xs u ↔ v ∈ xs ∧ v ≠ u := by
  simp [delete]

theorem exists_max_rank (rank : Nat → Nat) (xs : List Nat) (hne : xs ≠ []) :
    ∃ u ∈ xs, ∀ v ∈ xs, rank v ≤ rank u := by
  induction xs with
  | nil => contradiction
  | cons x xs ih =>
    by_cases h : xs = []
    · subst xs
      exact ⟨x, by simp, by simp⟩
    · obtain ⟨u, hu, hmax⟩ := ih h
      by_cases hxu : rank x ≤ rank u
      · refine ⟨u, by simp [hu], ?_⟩
        intro v hv
        simp only [List.mem_cons] at hv
        rcases hv with rfl | hv
        · exact hxu
        · exact hmax v hv
      · refine ⟨x, by simp, ?_⟩
        intro v hv
        simp only [List.mem_cons] at hv
        rcases hv with rfl | hv
        · omega
        · have hh := hmax v hv
          omega

theorem feasible_has_removable (es : List Incidence) (xs : List Nat)
    (hne : xs ≠ []) (hf : Feasible es xs) :
    ∃ u s, Removable es xs u s := by
  obtain ⟨top, rank, hrank⟩ := hf
  obtain ⟨u, hu, hmax⟩ := exists_max_rank rank xs hne
  refine ⟨u, top u, hu, ?_⟩
  intro e he hsource htarget hside
  have h := hrank e he (hsource ▸ hu) htarget (by simpa [hsource] using hside)
  have hm := hmax e.v htarget
  rw [hsource] at h
  omega

theorem feasible_restrict (es : List Incidence) (xs ys : List Nat)
    (hsub : ∀ v ∈ ys, v ∈ xs) (hf : Feasible es xs) : Feasible es ys := by
  obtain ⟨top, rank, hrank⟩ := hf
  exact ⟨top, rank, fun e he hu hv hs => hrank e he (hsub _ hu) (hsub _ hv) hs⟩

theorem removable_iff_delete (es : List Incidence) (xs : List Nat) (u : Nat) (s : Bool)
    (hr : Removable es xs u s) : Feasible es xs ↔ Feasible es (delete xs u) := by
  constructor
  · intro hf
    apply feasible_restrict es xs (delete xs u) _ hf
    intro v hv
    exact (mem_delete.mp hv).1
  · intro hf
    obtain ⟨top, rank, hrank⟩ := hf
    let top' : Nat → Bool := fun v => if v = u then s else top v
    let rank' : Nat → Nat := fun v => if v = u then cap rank xs + 1 else rank v
    refine ⟨top', rank', ?_⟩
    intro e he hu hv hs
    by_cases hsource : e.u = u
    · have hs' : e.side = s := by simpa [top', hsource] using hs
      exact False.elim (hr.2 e he hsource hv hs')
    · by_cases htarget : e.v = u
      · have hb := le_cap rank xs e.u hu
        simp [rank', hsource, htarget]
        omega
      · have hu' : e.u ∈ delete xs u := mem_delete.mpr ⟨hu, hsource⟩
        have hv' : e.v ∈ delete xs u := mem_delete.mpr ⟨hv, htarget⟩
        have hs' : e.side = top e.u := by simpa [top', hsource] using hs
        simpa [rank', hsource, htarget] using hrank e he hu' hv' hs'

theorem delete_length_lt {xs : List Nat} {u : Nat} (hu : u ∈ xs) :
    (delete xs u).length < xs.length := by
  induction xs with
  | nil => simp at hu
  | cons x xs ih =>
    simp only [List.mem_cons] at hu
    by_cases hx : x = u
    · subst x
      have h := List.length_filter_le (p := fun v : Nat => v != u) (l := xs)
      simp [delete]
      omega
    · have hux : u ∈ xs := by
        rcases hu with h | h
        · exact False.elim (hx h.symm)
        · exact h
      have h := ih hux
      simp [delete, hx] at *
      omega

inductive Peelable (es : List Incidence) : List Nat → Prop where
  | nil : Peelable es []
  | step {xs : List Nat} {u : Nat} {s : Bool} :
      Removable es xs u s → Peelable es (delete xs u) → Peelable es xs

theorem peelable_feasible {es : List Incidence} {xs : List Nat} (hp : Peelable es xs) :
    Feasible es xs := by
  induction hp with
  | nil => exact ⟨fun _ => false, fun _ => 0, by simp⟩
  | step hr hp ih => exact (removable_iff_delete _ _ _ _ hr).mpr ih

theorem feasible_peelable (es : List Incidence) (xs : List Nat) (hf : Feasible es xs) :
    Peelable es xs := by
  by_cases hn : xs = []
  · subst xs
    exact .nil
  · obtain ⟨u, s, hr⟩ := feasible_has_removable es xs hn hf
    have hf' := (removable_iff_delete es xs u s hr).mp hf
    have hlt := delete_length_lt hr.1
    exact .step hr (feasible_peelable es (delete xs u) hf')
termination_by xs.length

theorem peelable_iff_feasible (es : List Incidence) (xs : List Nat) :
    Peelable es xs ↔ Feasible es xs :=
  ⟨peelable_feasible, feasible_peelable es xs⟩

/-- Any periodic strict rank descent is impossible. -/
theorem no_rank_cycle {k : Nat} (hk : k > 0) (r : Nat → Nat)
    (hper : r k = r 0) (hstep : ∀ i < k, r i < r (i+1)) : False := by
  have h : ∀ i, 0 < i → i ≤ k → r 0 < r i := by
    intro i
    induction i with
    | zero => omega
    | succ i ih =>
      intro hi hik
      have hs := hstep i (by omega)
      by_cases hi0 : i = 0
      · subst i
        exact hs
      · have hp := ih (by omega) (by omega)
        omega
  have hh := h k hk (by omega)
  omega

/-- Positive row mass divided by its denominator gives the requested
    edge mass whenever the neighbor weight is the requested fraction. -/
theorem row_mass (a q c : Rat) (ha : a ≠ 0) (hc : c ≠ 0) :
    a * (q / c) / (a / c) = q := by
  rw [Rat.div_def a c, Rat.div_def (a * (q / c)) (a * c⁻¹), Rat.inv_mul_rev, Rat.inv_inv, Rat.div_def q c]
  rw [Rat.mul_assoc a, Rat.mul_assoc q, ← Rat.mul_assoc (c⁻¹) c, Rat.inv_mul_cancel _ hc, Rat.one_mul]
  rw [← Rat.mul_assoc a, Rat.mul_comm a q, Rat.mul_assoc q, Rat.mul_inv_cancel _ ha, Rat.mul_one]

#print axioms feasible_has_removable
#print axioms removable_iff_delete
#print axioms feasible_peelable
#print axioms peelable_iff_feasible
#print axioms no_rank_cycle
#print axioms row_mass

end MarkedCliqueCore57
