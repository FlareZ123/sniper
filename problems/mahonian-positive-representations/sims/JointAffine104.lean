import Std

namespace JointAffine104

theorem slope_bounds (c s : Int)
    (h : ∀ n : Int, 0 ≤ n → 0 ≤ c + s*n ∧ c+s*n ≤ 2*n+3) :
    0 ≤ c ∧ c ≤ 3 ∧ 0 ≤ s ∧ s ≤ 2 := by
  have hc := h 0 (by omega)
  simp at hc
  have hn : 0 ≤ c+4 := by omega
  have hb := h (c+4) hn
  refine ⟨hc.1, hc.2, ?_, ?_⟩
  · by_cases h0 : 0 ≤ s
    · exact h0
    have hs : s ≤ -1 := by omega
    have hm := Int.mul_le_mul_of_nonneg_right hs hn
    simp at hm
    omega
  · by_cases h0 : s ≤ 2
    · exact h0
    have hs : 3 ≤ s := by omega
    have hm := Int.mul_le_mul_of_nonneg_right hs hn
    omega

theorem rectangle_integer (f : Fin 3 → Fin 3 → Int)
    (h : ∀ i j, f i j + f 0 0 = f i 0 + f 0 j) :
    ∃ r c : Fin 3 → Int, ∀ i j, f i j = r i+c j := by
  refine ⟨fun i => f i 0, fun j => f 0 j-f 0 0, ?_⟩
  intro i j
  have hij := h i j
  change f i j = f i 0 + (f 0 j-f 0 0)
  omega

theorem rectangle_nonnegative (f : Fin 3 → Fin 3 → Int)
    (h : ∀ i j, f i j + f 0 0 = f i 0 + f 0 j)
    (hn : ∀ i j, 0 ≤ f i j)
    (p : Fin 3) (hp : ∀ i, f p 0 ≤ f i 0) :
    ∃ r c : Fin 3 → Int, (∀ i, 0 ≤ r i) ∧ (∀ j, 0 ≤ c j) ∧
        ∀ i j, f i j = r i+c j := by
  refine ⟨fun i => f i 0-f p 0, fun j => f p j, ?_, ?_, ?_⟩
  · intro i; change 0 ≤ f i 0-f p 0; have := hp i; omega
  · intro j; exact hn p j
  · intro i j; change f i j = f i 0-f p 0+f p j; have hi := h i j; have hj := h p j; omega

theorem lower_endpoint (a b g u : Int) (hg : 0 ≤ g) (hu : 0 ≤ u) (hu' : u ≤ g)
    (h : a = b+1 ∨ b = a+1) :
    min a b*g ≤ a*u+b*(g-u) ∧ a*u+b*(g-u) ≤ min a b*g+g := by
  rcases h with hab | hba
  · have hm : min a b = b := Int.min_eq_right (by omega)
    rw [hm, hab]
    rw [Int.add_mul, Int.mul_sub]
    simp
    omega
  · have hm : min a b = a := Int.min_eq_left (by omega)
    rw [hm, hba]
    rw [Int.add_mul, Int.mul_sub, Int.mul_sub]
    simp
    omega

def cubeDiff (f : Bool → Bool → Bool → Int) : Int :=
  f true true true - f false true true - f true false true - f true true false +
  f false false true + f false true false + f true false false - f false false false

theorem cube_ignore_first (f : Bool → Bool → Int) : cubeDiff (fun _ y z => f y z) = 0 := by
  simp [cubeDiff]; omega

theorem cube_ignore_second (f : Bool → Bool → Int) : cubeDiff (fun x _ z => f x z) = 0 := by
  simp [cubeDiff]; omega

theorem cube_ignore_third (f : Bool → Bool → Int) : cubeDiff (fun x y _ => f x y) = 0 := by
  simp [cubeDiff]; omega

theorem cube_add (f g : Bool → Bool → Bool → Int) :
    cubeDiff (fun x y z => f x y z + g x y z) = cubeDiff f + cubeDiff g := by
  simp [cubeDiff]; omega

#print axioms slope_bounds
#print axioms rectangle_integer
#print axioms rectangle_nonnegative
#print axioms lower_endpoint
#print axioms cube_ignore_first
#print axioms cube_ignore_second
#print axioms cube_ignore_third
#print axioms cube_add
end JointAffine104
