import Std.Tactic

/-- The two-stage choice made by the interior-orbit MDD construction. -/
def TwoStageMin {α : Type} (project code : α → Nat) (xs : List α) (y : α) : Prop :=
  y ∈ xs ∧ (∀ z ∈ xs, project y ≤ project z) ∧
  (∀ z ∈ xs, project z = project y → code y ≤ code z)

theorem twoStage_exists {α : Type} (project code : α → Nat)
    (xs : List α) (hne : xs ≠ []) : ∃ y, TwoStageMin project code xs y := by
  have hm : xs.map project ≠ [] := by simpa using hne
  let p := (xs.map project).min hm
  have hp : p ∈ xs.map project := List.min_mem hm
  obtain ⟨z,hz,hzp⟩ := List.mem_map.mp hp
  let fiber := xs.filter (fun x => project x == p)
  have hz' : z ∈ fiber := List.mem_filter.mpr ⟨hz,by simp [hzp]⟩
  have hf : fiber ≠ [] := by intro h; rw [h] at hz'; simp at hz'
  have hfm : fiber.map code ≠ [] := by simpa using hf
  let c := (fiber.map code).min hfm
  have hc : c ∈ fiber.map code := List.min_mem hfm
  obtain ⟨y,hy,hyc⟩ := List.mem_map.mp hc
  obtain ⟨hyxs,hyp⟩ := List.mem_filter.mp hy
  have hyp' : project y = p := by simpa using hyp
  refine ⟨y,hyxs,?_,?_⟩
  · intro w hw
    rw [hyp']
    exact List.min_le_of_mem (List.mem_map.mpr ⟨w,hw,rfl⟩)
  · intro w hw heq
    have hw' : w ∈ fiber := List.mem_filter.mpr ⟨hw,by simp [heq,hyp']⟩
    rw [hyc]
    exact List.min_le_of_mem (List.mem_map.mpr ⟨w,hw',rfl⟩)

theorem twoStage_unique {α : Type} (project code : α → Nat)
    (hinj : Function.Injective code) (xs : List α) {y z : α}
    (hy : TwoStageMin project code xs y) (hz : TwoStageMin project code xs z) : y = z := by
  have hp : project y = project z := Nat.le_antisymm (hy.2.1 z hz.1) (hz.2.1 y hy.1)
  exact hinj (Nat.le_antisymm (hy.2.2 z hz.1 hp.symm) (hz.2.2 y hy.1 hp))

/-- Normalize by the projected word first, then by the full word. This
    is invariant under any change of the enumerating orbit list. -/
theorem twoStage_orbit_invariant {α : Type} (project code : α → Nat)
    (hinj : Function.Injective code) (xs ys : List α)
    (hsame : ∀ a, a ∈ xs ↔ a ∈ ys) {u v : α}
    (hu : TwoStageMin project code xs u) (hv : TwoStageMin project code ys v) : u=v := by
  apply twoStage_unique project code hinj xs hu
  refine ⟨(hsame v).mpr hv.1,?_,?_⟩
  · intro z hz; exact hv.2.1 z ((hsame z).mp hz)
  · intro z hz he; exact hv.2.2 z ((hsame z).mp hz) he

/-- An orbit-equivalence relation and its finite enumeration reduce every
    invariant valid object to one normalized object in the same orbit. -/
theorem twoStage_cover {α : Type} (project code : α → Nat)
    (orb : α → List α) (R : α → α → Prop)
    (hrefl : ∀ x, R x x) (hmem : ∀ x y, y ∈ orb x ↔ R x y)
    (Valid : α → Prop) (htransport : ∀ x y, R x y → Valid x → Valid y)
    (x : α) (hx : Valid x) : ∃ y, R x y ∧ Valid y ∧ TwoStageMin project code (orb x) y := by
  have hself : x ∈ orb x := (hmem x x).mpr (hrefl x)
  have hne : orb x ≠ [] := by intro h; rw [h] at hself; simp at hself
  obtain ⟨y,hy⟩ := twoStage_exists project code (orb x) hne
  have hR : R x y := (hmem x y).mp hy.1
  exact ⟨y,hR,htransport x y hR hx,hy⟩

def code3 : List (Fin 3) → Nat
  | [] => 0
  | a::w => a.val + 3 * code3 w

theorem code3_bound (w : List (Fin 3)) : code3 w < 3^w.length := by
  induction w with
  | nil => decide
  | cons a w ih =>
    simp only [code3,List.length_cons,Nat.pow_succ]
    have ha := a.isLt
    omega

theorem code3_injective_fixed_length (u v : List (Fin 3))
    (hlen : u.length=v.length) (hcode : code3 u=code3 v) : u=v := by
  induction u generalizing v with
  | nil => cases v with
    | nil => rfl
    | cons b v => simp at hlen
  | cons a u ih =>
    cases v with
    | nil => simp at hlen
    | cons b v =>
      simp only [code3,List.length_cons] at hlen hcode
      have ha := a.isLt
      have hb := b.isLt
      have hab : a.val = b.val := by omega
      have hab' : a=b := Fin.ext hab
      have huv : code3 u=code3 v := by omega
      rw [hab', ih v (by omega) huv]

/-- Big-endian code used by the NumPy census. -/
def beCode3 (w : List (Fin 3)) : Nat := code3 w.reverse

theorem beCode3_injective_fixed_length (u v : List (Fin 3))
    (hlen : u.length=v.length) (hcode : beCode3 u=beCode3 v) : u=v := by
  have h : u.reverse=v.reverse := code3_injective_fixed_length _ _ (by simpa using hlen) hcode
  simpa using congrArg List.reverse h

theorem beCode3_uint64 (w : List (Fin 3)) (hlen : w.length ≤ 40) : beCode3 w < 2^64 := by
  have h := code3_bound w.reverse
  rw [List.length_reverse] at h
  have hp : 3^w.length ≤ 3^40 := Nat.pow_le_pow_right (by decide) hlen
  have hn : 3^40 < 2^64 := by decide
  exact Nat.lt_trans (Nat.lt_of_lt_of_le h hp) hn

#print axioms twoStage_exists
#print axioms twoStage_unique
#print axioms twoStage_orbit_invariant
#print axioms twoStage_cover
#print axioms code3_bound
#print axioms code3_injective_fixed_length
#print axioms beCode3_injective_fixed_length
#print axioms beCode3_uint64
