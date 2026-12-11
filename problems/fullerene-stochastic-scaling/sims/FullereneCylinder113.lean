import Std

set_option warningAsError true
set_option maxHeartbeats 0

namespace FullereneCylinder113

abbrev Point := Int × Int
abbrev Site := Bool × Point

def add (u v : Point) : Point := (u.1 + v.1, u.2 + v.2)
def smul (k : Int) (b : Point) : Point := (k * b.1, k * b.2)
def PeriodRel (b : Point) (u v : Point) : Prop := ∃ k : Int, v = add u (smul k b)

theorem period_refl (b u : Point) : PeriodRel b u u := by
  refine ⟨0, ?_⟩
  simp [add, smul]

theorem period_symm {b u v : Point} (h : PeriodRel b u v) : PeriodRel b v u := by
  obtain ⟨k, rfl⟩ := h
  refine ⟨-k, ?_⟩
  apply Prod.ext <;> simp [add, smul, Int.neg_mul] <;> omega

theorem period_trans {b u v w : Point} (h₁ : PeriodRel b u v)
    (h₂ : PeriodRel b v w) : PeriodRel b u w := by
  obtain ⟨k, rfl⟩ := h₁
  obtain ⟨l, rfl⟩ := h₂
  refine ⟨k + l, ?_⟩
  simp [add, smul, Int.add_mul, Int.add_assoc]

theorem period_add {b u v : Point} (h : PeriodRel b u v) (d : Point) :
    PeriodRel b (add u d) (add v d) := by
  obtain ⟨k, rfl⟩ := h
  refine ⟨k, ?_⟩
  simp [add, smul, Int.add_assoc, Int.add_comm, Int.add_left_comm]

theorem multiplier_unique {b : Point} (hb : b ≠ (0,0)) {u : Point} {k l : Int}
    (h : add u (smul k b) = add u (smul l b)) : k = l := by
  have h₁ : k * b.1 = l * b.1 := by
    have hh := congrArg Prod.fst h
    simp [add, smul] at hh
    exact hh
  have h₂ : k * b.2 = l * b.2 := by
    have hh := congrArg Prod.snd h
    simp [add, smul] at hh
    exact hh
  by_cases hb₁ : b.1 = 0
  · have hb₂ : b.2 ≠ 0 := by
      intro hzero
      apply hb
      exact Prod.ext hb₁ hzero
    exact Int.eq_of_mul_eq_mul_right hb₂ h₂
  · exact Int.eq_of_mul_eq_mul_right hb₁ h₁

def siteSetoid (b : Point) : Setoid Site where
  r u v := u.1 = v.1 ∧ PeriodRel b u.2 v.2
  iseqv := ⟨fun u => ⟨rfl, period_refl b u.2⟩,
    fun h => ⟨h.1.symm, period_symm h.2⟩,
    fun h₁ h₂ => ⟨h₁.1.trans h₂.1, period_trans h₁.2 h₂.2⟩⟩

abbrev Cylinder (b : Point) := Quotient (siteSetoid b)
def project (b : Point) (u : Site) : Cylinder b := Quotient.mk _ u

-- Use one lattice origin for each of the two triangular face orientations.
-- An up-to-down step has one of three offsets; the reverse step negates it.
def offset (i : Fin 3) : Point := if i.val = 0 then (0,0) else if i.val = 1 then (1,0) else (0,1)
def step (u : Site) (i : Fin 3) : Site :=
  (!u.1, add u.2 (if u.1 then smul (-1) (offset i) else offset i))

theorem step_respects (b : Point) (i : Fin 3) {u v : Site}
    (h : (siteSetoid b).r u v) : (siteSetoid b).r (step u i) (step v i) := by
  change u.1 = v.1 ∧ PeriodRel b u.2 v.2 at h
  change (!u.1) = (!v.1) ∧ PeriodRel b (step u i).2 (step v i).2
  constructor
  · rw [h.1]
  · simp only [step, h.1]
    exact period_add h.2 _

def cylStep (b : Point) (u : Cylinder b) (i : Fin 3) : Cylinder b :=
  Quotient.lift (fun v => project b (step v i))
    (fun _ _ h => Quotient.sound (step_respects b i h)) u

def walk : Site → List (Fin 3) → Site
  | u, [] => u
  | u, i::is => walk (step u i) is

def cylWalk (b : Point) : Cylinder b → List (Fin 3) → Cylinder b
  | u, [] => u
  | u, i::is => cylWalk b (cylStep b u i) is

theorem walk_projection (b : Point) (u : Site) (is : List (Fin 3)) :
    cylWalk b (project b u) is = project b (walk u is) := by
  induction is generalizing u with
  | nil => rfl
  | cons i is ih => exact ih (step u i)

theorem color_parity (u : Site) (is : List (Fin 3)) :
    (walk u is).1 = (if is.length % 2 = 0 then u.1 else !u.1) := by
  induction is generalizing u with
  | nil => simp [walk]
  | cons i is ih =>
    rw [walk, ih]
    simp only [step, List.length_cons]
    have hp : (is.length + 1) % 2 = 0 ↔ is.length % 2 ≠ 0 := by omega
    by_cases h : is.length % 2 = 0
    · simp [h, hp]
    · simp [h, hp]

theorem quotient_return_iff (b : Point) (u : Site) (is : List (Fin 3)) :
    cylWalk b (project b u) is = project b u ↔
      is.length % 2 = 0 ∧ PeriodRel b u.2 (walk u is).2 := by
  rw [walk_projection]
  constructor
  · intro h
    have hr := Quotient.exact h
    change (walk u is).1 = u.1 ∧ PeriodRel b (walk u is).2 u.2 at hr
    refine ⟨?_, period_symm hr.2⟩
    rw [color_parity] at hr
    by_cases h₀ : is.length % 2 = 0
    · exact h₀
    · cases hcol : u.1 <;> simp [h₀, hcol] at hr
  · rintro ⟨h₀, hp⟩
    apply Quotient.sound
    change (walk u is).1 = u.1 ∧ PeriodRel b (walk u is).2 u.2
    exact ⟨by simp [color_parity, h₀], period_symm hp⟩

theorem odd_no_return (b : Point) (u : Site) (is : List (Fin 3))
    (h : is.length % 2 = 1) : cylWalk b (project b u) is ≠ project b u := by
  intro hr
  have := (quotient_return_iff b u is).mp hr
  omega

theorem even_return_unique_lift {b : Point} (hb : b ≠ (0,0)) (u : Site)
    (is : List (Fin 3)) (h : cylWalk b (project b u) is = project b u) :
    ∃ k : Int, (walk u is).2 = add u.2 (smul k b) ∧
      ∀ l : Int, (walk u is).2 = add u.2 (smul l b) → l = k := by
  obtain ⟨_, k, hk⟩ := (quotient_return_iff b u is).mp h
  refine ⟨k, hk, ?_⟩
  intro l hl
  exact multiplier_unique hb (hl.symm.trans hk)

#print axioms period_refl
#print axioms period_symm
#print axioms period_trans
#print axioms period_add
#print axioms multiplier_unique
#print axioms step_respects
#print axioms walk_projection
#print axioms color_parity
#print axioms quotient_return_iff
#print axioms odd_no_return
#print axioms even_return_unique_lift
end FullereneCylinder113
