import Lean
open Lean.Grind Std
namespace Chowla85

-- The real-part argument underlying the unbounded-length isolation in A36.
-- It is stronger than degree-bounded counting: every target fiber is a singleton.
def mass (l : List Rat) : Rat := l.sum

theorem mass_nonneg (l : List Rat) (h : ∀ x ∈ l, 0 ≤ x) : 0 ≤ mass l := by
  induction l with
  | nil => simp [mass]
  | cons a t ih =>
    have ha := h a List.mem_cons_self
    have ht := ih (fun x hx => h x (List.mem_cons_of_mem _ hx))
    simp [mass] at ht ⊢
    grind

theorem positive_mass (l : List Rat) (hp : ∀ x ∈ l, 0 < x)
    (hn : l ≠ []) : 0 < mass l := by
  cases l with
  | nil => contradiction
  | cons a t =>
    have ha := hp a List.mem_cons_self
    have ht := mass_nonneg t (fun x hx => Rat.le_of_lt (hp x (List.mem_cons_of_mem _ hx)))
    simp [mass] at ht ⊢
    grind

theorem zero_mass_empty (l : List Rat) (hp : ∀ x ∈ l, 0 < x)
    (h : mass l = 0) : l = [] := by
  by_cases hn : l = []
  · exact hn
  · have := positive_mass l hp hn
    grind

theorem minimum_mass_singleton (l : List Rat) (a : Rat) (ha : 0 < a)
    (hmin : ∀ x ∈ l, a ≤ x) (h : mass l = a) : l = [a] := by
  cases l with
  | nil => simp [mass] at h; grind
  | cons b t =>
    have hb := hmin b List.mem_cons_self
    have ht : ∀ x ∈ t, 0 < x := by
      intro x hx
      have := hmin x (List.mem_cons_of_mem _ hx)
      grind
    have hn := mass_nonneg t (fun x hx => Rat.le_of_lt (ht x hx))
    have hm : b + mass t = a := by simpa [mass] using h
    have hz : mass t = 0 := by grind
    have he : b = a := by grind
    rw [zero_mass_empty t ht hz, he]

-- Exact fiber isolation, with no bound on the number of summands.
def fiber {A : Type u} {B : Type v} [BEq B] (label : A → B) (b : B) (l : List A) : List A :=
  l.filter (fun x => label x == b)

theorem positive_fiber_empty {A : Type u} {B : Type v} [BEq B] [LawfulBEq B]
    (label : A → B) (weight : A → Rat) (b : B) (l : List A)
    (hp : ∀ x ∈ l, 0 < weight x) (hz : mass ((fiber label b l).map weight) = 0) :
    fiber label b l = [] := by
  have hf : ∀ x ∈ (fiber label b l).map weight, 0 < x := by
    intro x hx
    obtain ⟨y,hy,rfl⟩ := List.mem_map.mp hx
    exact hp y (List.mem_filter.mp hy).1
  have he := zero_mass_empty _ hf hz
  simpa using he

theorem minimum_fiber_singleton {A : Type u} {B : Type v} [BEq B] [LawfulBEq B]
    (label : A → B) (weight : A → Rat) (b : B) (l : List A) (a : Rat)
    (ha : 0 < a) (hm : ∀ x ∈ l, label x = b → a ≤ weight x)
    (hz : mass ((fiber label b l).map weight) = a) :
    ∃ x, fiber label b l = [x] ∧ weight x = a := by
  have hf : ∀ x ∈ (fiber label b l).map weight, a ≤ x := by
    intro x hx
    obtain ⟨y,hy,rfl⟩ := List.mem_map.mp hx
    have h := List.mem_filter.mp hy
    exact hm y h.1 (by simpa using h.2)
  have he := minimum_mass_singleton _ a ha hf hz
  cases h : fiber label b l with
  | nil => simp [h] at he
  | cons x xs =>
    simp [h] at he
    exact ⟨x, by simp [he.2], he.1⟩

-- Distinct index powers for weighted jets (independent proof in Nat).
theorem jet_exponent (d s t k l : Nat) (hd : 0 < d) (hk : k < d) (hl : l < d)
    (h : d*s+k = d*t+l) : s=t ∧ k=l := by
  have hk' : (d*s+k)%d=k := by simp [Nat.add_mod, Nat.mul_mod_right, Nat.mod_eq_of_lt hk]
  have hl' : (d*t+l)%d=l := by simp [Nat.add_mod, Nat.mul_mod_right, Nat.mod_eq_of_lt hl]
  have hkl : k=l := by rw [← hk', h, hl']
  subst l
  have hs : d*s=d*t := by omega
  exact ⟨Nat.eq_of_mul_eq_mul_left hd hs, rfl⟩

#print axioms mass_nonneg
#print axioms positive_mass
#print axioms zero_mass_empty
#print axioms minimum_mass_singleton
#print axioms positive_fiber_empty
#print axioms minimum_fiber_singleton
#print axioms jet_exponent
end Chowla85
