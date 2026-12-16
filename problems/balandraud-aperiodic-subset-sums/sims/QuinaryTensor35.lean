import Std

namespace QuinaryTensor35

-- The arithmetic consequences of the two rank arguments.
theorem flattening_bound (n ell l v : Nat)
    (hl : l ≤ 2*n) (hcover : l ≤ 2*ell)
    (hquot : ell + (2*n-l) ≤ v) : n ≤ v := by omega

theorem total_bound (n1 n0 w D k : Nat)
    (hiso : 2*w+2*n1 ≤ D) (hflat : n0 ≤ w)
    (hfour : D ≤ 4*k) : n1+n0 ≤ 2*k := by omega

theorem total_labels (activeBasis activeExtras k : Nat)
    (hb : activeBasis ≤ 2*k) (he : activeExtras ≤ 2*k) :
    activeBasis+activeExtras ≤ 4*k := by omega

-- An even binary function on F5, vanishing at zero.
def f (x y : Bool) (a : Nat) : Bool :=
  match a % 5 with
  | 0 => false
  | 1 | 4 => x
  | _ => y

-- Finite-difference expansion, expressed in the base field after inverse DFT.
theorem even_identity : ∀ (x y : Bool) (a : Fin 5),
    f x y (5-a.val) = f x y a.val := by decide

theorem square_identity : ∀ (x y : Bool) (a : Fin 5),
    Bool.xor (Bool.xor (f x y (2*a.val)) (f x y a.val)) (f x y a.val)
      = f x y (2*a.val) := by decide

theorem cube_identity : ∀ (x y : Bool) (a : Fin 5),
    Bool.xor (Bool.xor (f x y (3*a.val)) (f x y (2*a.val))) (f x y a.val)
      = f x y a.val := by decide

theorem mixed_cube_identity : ∀ (x y : Bool) (a : Fin 5),
    Bool.xor (Bool.xor (f x y a.val) (f x y (2*a.val))) (f x y (5-a.val))
      = f x y (2*a.val) := by decide

def F (m : Nat) : Nat := 1 + (m+1)^2/4

-- The first 14 inputs of the induction proving F(m)<5^(floor(m/14)+1).
theorem cutoff_base : ∀ i : Fin 14, F (56+i.val) < 3125 := by decide

-- Compare F(m+14) < 5 F(m) by integer quadratic inequalities.
theorem growth_square (m : Nat) (hm : 56 ≤ m) :
    (m+15)^2 + 4 < 5*(m+1)^2 := by
  have h : m+15 ≤ 2*(m+1) := by omega
  have hh : (m+15)^2 ≤ (2*(m+1))^2 := Nat.pow_le_pow_left h 2
  have h2 : 5 ≤ (m+1)^2 := by
    have h3 : 3 ≤ m+1 := by omega
    have h4 : 3^2 ≤ (m+1)^2 := Nat.pow_le_pow_left h3 2
    omega
  have hmul : (2*(m+1))^2 = 4*((m+1)^2) := by
    simp [Nat.mul_pow]
  rw [hmul] at hh
  omega

end QuinaryTensor35
