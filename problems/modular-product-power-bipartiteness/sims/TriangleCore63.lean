import Std

namespace TriangleCore63

theorem toggle_hit (e k : Nat) : e * (0 + (2*k+1)) = e*(2*k+1) := by simp

theorem opposite_toggle_hit (e k : Nat) : e * ((k+1)+k) = e*(2*k+1) := by
  have h : (k+1)+k = 2*k+1 := by omega
  rw [h]

theorem opposite_toggle_zero (e k : Nat) (he : 0 < e) :
    e*(2*k+1) < e*((k+1)+(k+1)) := by
  apply Nat.mul_lt_mul_of_pos_left _ he
  omega

def flip (a b : Bool) : Bool := Bool.xor a b

theorem same_type_color (a b offset : Bool)
    (h : flip a b = true) : flip (flip a offset) (flip b offset) = true := by
  cases a <;> cases b <;> cases offset <;> simp [flip] at *

theorem cross_type_color (a b delta : Bool)
    (h : flip a b = delta) : flip a (flip b (!delta)) = true := by
  cases a <;> cases b <;> cases delta <;> simp [flip] at *

theorem cross_support_detect (a b c d : Bool)
    (h1 : (a && b) = false) (h2 : (c && d) = false) (hc : (a && d) = true) :
    ((flip a c) && (flip b d)) = true := by
  cases a <;> cases b <;> cases c <;> cases d <;> simp [flip] at *

def cycleAdj (i j : Fin 5) : Bool :=
  decide ((i.val + 1) % 5 = j.val ∨ (j.val + 1) % 5 = i.val)

theorem cycle_no_triangle : ∀ i j k : Fin 5,
    cycleAdj i j = true → cycleAdj j k = true → cycleAdj k i = false := by decide

end TriangleCore63
#print axioms TriangleCore63.toggle_hit
#print axioms TriangleCore63.opposite_toggle_hit
#print axioms TriangleCore63.opposite_toggle_zero
#print axioms TriangleCore63.same_type_color
#print axioms TriangleCore63.cross_type_color
#print axioms TriangleCore63.cross_support_detect
#print axioms TriangleCore63.cycle_no_triangle
