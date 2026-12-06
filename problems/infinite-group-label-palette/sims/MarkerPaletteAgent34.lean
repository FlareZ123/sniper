import Std
namespace MarkerPaletteAgent34
theorem exchange_count (d D t : Nat) (hd : 2 ≤ d) (hD : D ≤ 2*(d-1)) :
    ¬ ((d-1)*(1+2*t) ≤ D*t) := by
  have hp : 1 ≤ d-1 := by omega
  have h := Nat.mul_le_mul_right t hD
  simp [Nat.add_mul, Nat.mul_add, Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] at *
  omega
theorem hall_credit (j edges cap : Nat) (h1 : 2*j ≤ edges) (h2 : edges ≤ 2*cap) : j ≤ cap := by omega
theorem low_capacity (h : Nat) (hh : h ≤ 3) : h ≤ 2 * min 2 h := by omega
theorem path_block_sizes (n : Nat) (hn : 2 ≤ n) :
    ∃ a b : Nat, a ≤ 2 ∧ n = 2*a + 3*b := by
  by_cases h : n%3=0
  · exact ⟨0,n/3,by omega,by omega⟩
  by_cases h' : n%3=1
  · exact ⟨2,(n-4)/3,by omega,by omega⟩
  · exact ⟨1,(n-2)/3,by omega,by omega⟩
theorem long_split (n : Nat) (h : n≥26) (hm : n%3=2) :
    n-13≥13 ∧ (n-13)%3=1 ∧ (n-13)/3≥4 := by omega
theorem cycle_partner_count (n : Nat) (h : n≥14) (hm : n%3=2) :
    (n+1)/3≥5 := by omega
def k5Color (u v : Fin 5) : Nat :=
  if (u.val=1 ∧ v.val=4) ∨ (u.val=4 ∧ v.val=1) then 2
  else if (u.val=2 ∧ v.val=4) ∨ (u.val=4 ∧ v.val=2) then 3
  else if (u.val=3 ∧ v.val=4) ∨ (u.val=4 ∧ v.val=3) then 4
  else 1
def count (u : Fin 5) (c : Nat) : Nat :=
  (List.finRange 5).countP (fun v => v != u && k5Color u v == c)
def diff (a b : Nat) : Nat := a-b + (b-a)
def primitive (u v : Fin 5) : Prop :=
  Nat.gcd (diff (count u 1) (count v 1))
    (Nat.gcd (diff (count u 2) (count v 2))
      (Nat.gcd (diff (count u 3) (count v 3)) (diff (count u 4) (count v 4))))=1
instance (u v : Fin 5) : Decidable (primitive u v) := by unfold primitive; infer_instance
theorem k5_robust : ∀ u v : Fin 5, u≠v → primitive u v := by decide
def near (n u v : Nat) : Bool := ((u+1)%n==v || (v+1)%n==u || (u+4)%n==v || (v+4)%n==u)
def pathGood (n : Nat) (p : Nat × Nat × Nat) : Bool := near n p.1 p.2.1 && near n p.2.1 p.2.2
theorem small_eight_2 : ([(4,5,1),(6,7,3)] : List (Nat×Nat×Nat)).all (pathGood 8) = true := by decide
theorem small_eight_3 : ([(4,5,1),(7,6,2)] : List (Nat×Nat×Nat)).all (pathGood 8) = true := by decide
theorem small_eleven : ([(5,1,8),(4,3,7),(9,10,6)] : List (Nat×Nat×Nat)).all (pathGood 11) = true := by decide
#print axioms exchange_count
#print axioms hall_credit
#print axioms low_capacity
#print axioms path_block_sizes
#print axioms long_split
#print axioms cycle_partner_count
#print axioms k5_robust
#print axioms small_eight_2
#print axioms small_eight_3
#print axioms small_eleven
end MarkerPaletteAgent34
