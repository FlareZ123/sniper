import Std

def cut (x y : Bool) : Nat := if x = y then 0 else 1

theorem alternating_faces_three (a b : Bool) (h : a ≠ b) :
    cut a b + cut b a + cut a b = 3 := by
  cases a <;> cases b <;> simp_all [cut]

theorem restored_edge_bound (a b exterior : Bool) :
    cut a b ≤ cut a exterior + cut b exterior := by
  cases a <;> cases b <;> cases exterior <;> decide

theorem opposite_vertex_three (v c : Bool) (h : v ≠ c) :
    cut v c + cut v c + cut v c = 3 := by
  cases v <;> cases c <;> simp_all [cut]

theorem cubic_slot_count (N m : Nat) (h : 2*m=3*N) : 4*m=6*N := by omega
theorem tail_exponent (N : Nat) (h : 2 ≤ N) :
    8*(8*(6*N)+6*N+6*N) + 8 ≤ 600*N+1 := by omega
theorem rail_parity (N : Nat) : (2*N+1)%2=1 := by omega

theorem face_cap_parities (c d x y : Bool) (h : (x = y) ↔ (!c = d)) :
    ∃ flip : Bool, (xor x flip = !c) ∧ (xor (!x) flip = c) ∧
      (xor y flip = d) ∧ (xor (!y) flip = !d) := by
  cases c <;> cases d <;> cases x <;> cases y <;> simp_all <;> decide

#print axioms alternating_faces_three
#print axioms restored_edge_bound
#print axioms opposite_vertex_three
#print axioms cubic_slot_count
#print axioms tail_exponent
#print axioms rail_parity
#print axioms face_cap_parities
