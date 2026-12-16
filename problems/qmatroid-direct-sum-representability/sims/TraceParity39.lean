import Std

namespace TraceParity39

-- All sums are in F2, encoded by Bool.xor.
def bsum (f : α → Bool) : List α → Bool
  | [] => false
  | x :: xs => Bool.xor (f x) (bsum f xs)

theorem bsum_congr (xs : List α) (f g : α → Bool)
    (h : ∀ a, f a = g a) : bsum f xs = bsum g xs := by
  induction xs with
  | nil => rfl
  | cons a xs ih => simp only [bsum, h a, ih]

theorem bsum_xor (xs : List α) (f g : α → Bool) :
    bsum (fun a => Bool.xor (f a) (g a)) xs = Bool.xor (bsum f xs) (bsum g xs) := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    simp only [bsum, ih]
    cases f a <;> cases g a <;> cases bsum f xs <;> cases bsum g xs <;> decide

theorem bsum_and (xs : List α) (f : α → Bool) (b : Bool) :
    bsum (fun a => f a && b) xs = (bsum f xs && b) := by
  induction xs with
  | nil => cases b <;> rfl
  | cons a xs ih =>
    simp only [bsum, ih]
    cases f a <;> cases bsum f xs <;> cases b <;> decide

theorem bsum_zero (xs : List α) : bsum (fun _ => false) xs = false := by
  induction xs with
  | nil => rfl
  | cons a xs ih => simp only [bsum, ih]; rfl

theorem bsum_swap (xs : List α) (ys : List β) (f : α → β → Bool) :
    bsum (fun x => bsum (f x) ys) xs = bsum (fun y => bsum (fun x => f x y) xs) ys := by
  induction xs with
  | nil => exact (bsum_zero ys).symm
  | cons a xs ih =>
    simp only [bsum, ih]
    exact (bsum_xor ys (f a) (fun y => bsum (fun x => f x y) xs)).symm

-- 15 homogeneous degree-two monomials, including the five squares.
def mons : List (Nat × Nat) := [(0,0),(0,1),(0,2),(0,3),(0,4),(1,1),(1,2),(1,3),(1,4),(2,2),(2,3),(2,4),(3,3),(3,4),(4,4)]
def mon (i : Fin 15) (x : Fin 32) : Bool :=
  let p := mons[i.val]!
  x.val.testBit p.1 && x.val.testBit p.2

def assn : List (Fin 32) := List.ofFn id

def quad (is : List (Fin 15)) (x : Fin 32) : Bool := bsum (fun i => mon i x) is

-- Every individual monomial or product of two monomials has even truth-table weight.
theorem mono_parity : ∀ i : Fin 15, bsum (mon i) assn = false := by decide

theorem pair_parity : ∀ i j : Fin 15, bsum (fun x => mon i x && mon j x) assn = false := by decide

theorem quad_zero (is : List (Fin 15)) : quad is 0 = false := by
  unfold quad
  apply Eq.trans (bsum_congr is (fun i => mon i 0) (fun _ => false) (by decide))
  exact bsum_zero is

theorem quad_parity (is : List (Fin 15)) : bsum (quad is) assn = false := by
  unfold quad
  rw [← bsum_swap is assn mon]
  exact (bsum_congr is (fun i => bsum (mon i) assn) (fun _ => false) mono_parity).trans (bsum_zero is)

theorem quad_mul_parity (is js : List (Fin 15)) :
    bsum (fun x => quad is x && quad js x) assn = false := by
  have h₁ : ∀ i : Fin 15, bsum (fun x => mon i x && quad js x) assn = false := by
    intro i
    have hh : ∀ x : Fin 32, (mon i x && quad js x) = bsum (fun j => mon i x && mon j x) js := by
      intro x
      unfold quad
      rw [Bool.and_comm (mon i x), ← bsum_and js (fun j => mon j x) (mon i x)]
      apply bsum_congr
      intro j
      exact Bool.and_comm _ _
    rw [bsum_congr assn _ _ hh, bsum_swap assn js]
    exact (bsum_congr js _ (fun _ => false) (pair_parity i)).trans (bsum_zero js)
  have hh : ∀ x : Fin 32, (quad is x && quad js x) = bsum (fun i => mon i x && quad js x) is := by
    intro x
    exact (bsum_and is (fun i => mon i x) (quad js x)).symm
  rw [bsum_congr assn _ _ hh, bsum_swap assn is]
  exact (bsum_congr is _ (fun _ => false) h₁).trans (bsum_zero is)

-- The indicator of two simultaneous zeros has even weight, uniformly in
-- both coefficient lists (including repetitions, hence arbitrary F2 quadratics).
theorem common_zero_parity (is js : List (Fin 15)) :
    bsum (fun x => !quad is x && !quad js x) assn = false := by
  have h : ∀ x : Fin 32, (!quad is x && !quad js x) =
      Bool.xor true (Bool.xor (quad is x) (Bool.xor (quad js x) (quad is x && quad js x))) := by
    intro x
    cases quad is x <;> cases quad js x <;> decide
  rw [bsum_congr assn _ _ h, bsum_xor, bsum_xor, bsum_xor, quad_parity, quad_parity, quad_mul_parity]
  decide

theorem binary_two_quadratics_common_zero (is js : List (Fin 15)) :
    ∃ x : Fin 32, x ≠ 0 ∧ quad is x = false ∧ quad js x = false := by
  apply Classical.byContradiction
  intro hn
  have h : ∀ x : Fin 32, (!quad is x && !quad js x) = (x == 0) := by
    intro x
    by_cases hz : x = 0
    · subst x
      simp [quad_zero]
    · have hnot : ¬ (quad is x = false ∧ quad js x = false) := by
        intro hh
        exact hn ⟨x,hz,hh⟩
      have hb : (x == 0) = false := by simp [hz]
      rw [hb]
      cases hi : quad is x <;> cases hj : quad js x <;> simp_all
  have p := common_zero_parity is js
  rw [bsum_congr assn _ _ h] at p
  have q : bsum (fun x : Fin 32 => x == 0) assn = true := by decide
  rw [q] at p
  contradiction

#print axioms mono_parity
#print axioms pair_parity
#print axioms binary_two_quadratics_common_zero
end TraceParity39
