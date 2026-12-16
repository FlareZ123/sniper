import Std
theorem residue9 : (282615945622679183328 : Nat) % 5 = 3 ∧ (282615945864178034736 : Nat) % 5 = 1 := by decide
theorem residue16 : (3583803183435831096706239984 : Nat) % 5 = 4 ∧ (3583803183435830250725500848 : Nat) % 5 = 3 := by decide
theorem residue18 : (86218614364511717999415125344 : Nat) % 5 = 4 ∧ (86218614364520410147084672960 : Nat) % 5 = 0 := by decide
theorem residue25 : (500957846486523528027213346863856 : Nat) % 3 = 1 ∧ (500957846486523528027339319431696 : Nat) % 3 = 0 := by decide
theorem residue27 : (3682701236135237756690217739546584 : Nat) % 5 = 4 ∧ (3682701236135239903753287207451848 : Nat) % 5 = 3 ∧ (3682701236135246344942495616644536 : Nat) % 5 = 1 := by decide
theorem residue32a : (289646098939413889953036243249728688 : Nat) % 3 = 0 ∧ (289646098939413889951855948032765296 : Nat) % 3 = 2 := by decide
theorem residue32b : (289646098942938219925320344798569584 : Nat) % 5 = 4 ∧ (289646098942938219922959755570384880 : Nat) % 5 = 0 := by decide
theorem fibre_gap (p a b : Nat) (hp : 2 ≤ p) (ha : a=0 ∨ a=p) (hb : b=0 ∨ b=p) (hab : a ≠ b) : 2 ≤ a-b + (b-a) := by omega
theorem two_even_crossings (a b : Nat) (h : 2*a + 2*b ≤ 2) : a = 0 ∨ b = 0 := by omega
theorem order_bound (p : Nat) (hp : p=3 ∨ p=5) : 16*p ≤ 80 := by omega
#print axioms residue9
#print axioms residue16
#print axioms residue18
#print axioms residue25
#print axioms residue27
#print axioms residue32a
#print axioms residue32b
#print axioms fibre_gap
#print axioms two_even_crossings
#print axioms order_bound
