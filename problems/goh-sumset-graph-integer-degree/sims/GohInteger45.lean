import Std

namespace GohInteger45

def unique : List Int → List Int
  | [] => []
  | x :: xs => let ys := unique xs; if x ∈ ys then ys else x :: ys

theorem mem_unique (x : Int) (xs : List Int) : x ∈ unique xs ↔ x ∈ xs := by
  induction xs with
  | nil => simp [unique]
  | cons y ys ih =>
    simp only [unique]
    split
    · rename_i h
      constructor
      · intro hx; exact List.mem_cons_of_mem _ (ih.mp hx)
      · intro hx
        rcases List.mem_cons.mp hx with heq | hm
        · subst x; exact h
        · exact ih.mpr hm
    · simp [List.mem_cons, ih]

theorem unique_nodup (xs : List Int) : (unique xs).Nodup := by
  induction xs with
  | nil => simp [unique]
  | cons x xs ih =>
    simp only [unique]
    split <;> simp_all

def sumset (B C : List Int) : List Int :=
  unique ((B ++ C).flatMap (fun a => B.map (fun b => a + b)))

def neighbors (B C : List Int) (x : Int) : List Int :=
  C.filter (fun y => y != x && !(sumset B C).contains (x+y))

def conjecture : Prop :=
  ∀ B C : List Int, B.Nodup → C.Nodup → B ≠ [] → C ≠ [] →
    (∀ b ∈ B, b ∉ C) →
      ∃ x ∈ C, B.length * (neighbors B C x).length ≤ (sumset B C).length

theorem sumset_spec (B C : List Int) (z : Int) :
    z ∈ sumset B C ↔ ∃ a ∈ B ++ C, ∃ b ∈ B, z = a+b := by
  simp only [sumset, mem_unique, List.mem_flatMap, List.mem_map]
  constructor
  · rintro ⟨a, ha, b, hb, hab⟩
    exact ⟨a, ha, b, hb, hab.symm⟩
  · rintro ⟨a, ha, b, hb, hab⟩
    exact ⟨a, ha, b, hb, hab.symm⟩

theorem neighbors_spec (B C : List Int) (x y : Int) :
    y ∈ neighbors B C x ↔ y ∈ C ∧ y ≠ x ∧ y+x ∉ sumset B C := by
  simp [neighbors, Int.add_comm]

theorem sumset_nodup (B C : List Int) : (sumset B C).Nodup := by
  exact unique_nodup _

theorem neighbors_nodup (B C : List Int) (x : Int) (h : C.Nodup) :
    (neighbors B C x).Nodup := by
  exact h.filter _

def B0 : List Int := [0,1,2,3]
def C0 : List Int := [10,11,12,13,14]

theorem concrete_sumset : (sumset B0 C0).length = 15 := by decide

theorem concrete_degrees : ∀ x ∈ C0, (neighbors B0 C0 x).length = 4 := by
  intro x hx
  simp [C0] at hx
  rcases hx with rfl | rfl | rfl | rfl | rfl <;> decide

theorem concrete_disjoint : ∀ b ∈ B0, b ∉ C0 := by
  intro b hb
  simp [B0] at hb
  rcases hb with rfl | rfl | rfl | rfl <;> decide

theorem integer_conjecture_false : ¬ conjecture := by
  intro h
  obtain ⟨x,hx,hle⟩ := h B0 C0 (by decide) (by decide) (by decide) (by decide) concrete_disjoint
  rw [concrete_degrees x hx, concrete_sumset] at hle
  change 16 ≤ 15 at hle
  omega

#print axioms mem_unique
#print axioms unique_nodup
#print axioms sumset_spec
#print axioms neighbors_spec
#print axioms sumset_nodup
#print axioms neighbors_nodup
#print axioms concrete_sumset
#print axioms concrete_degrees
#print axioms concrete_disjoint
#print axioms integer_conjecture_false

end GohInteger45
