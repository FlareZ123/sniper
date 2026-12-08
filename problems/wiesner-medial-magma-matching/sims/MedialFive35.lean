import Std
set_option linter.unusedVariables false

theorem five_unique_quarter
    (n a b c d e A B C D E : Int)
    (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c) (hd : 0 ≤ d) (he : 0 ≤ e)
    (hA : 0 ≤ A) (hB : 0 ≤ B) (hC : 0 ≤ C) (hD : 0 ≤ D) (hE : 0 ≤ E)
    (hp : a+b+c+d+e=n) (hq : A+B+C+D+E=n)
    (ha2 : 2*a≤n) (hA2 : 2*A≤n)
    (hb4 : 4*b≤n) (hc4 : 4*c≤n) (hd4 : 4*d≤n) (he4 : 4*e≤n)
    (hB4 : 4*B≤n) (hC4 : 4*C≤n) (hD4 : 4*D≤n) (hE4 : 4*E≤n) :
    n ≤ 2*(min a A+min b B+min c C+min d D+min e E) := by
  simp only [Int.min_def]
  split <;> split <;> split <;> split <;> split <;> omega

theorem five_majority (n a A : Int) (ha : n ≤ 2*a) (hA : n ≤ 2*A) :
    n ≤ 2*min a A := by
  simp only [Int.min_def]
  split <;> omega

theorem five_pair (n a b A B : Int)
    (ha : n ≤ 4*a) (hb : n ≤ 4*b) (hA : n ≤ 4*A) (hB : n ≤ 4*B) :
    n ≤ 2*(min a A+min b B) := by
  simp only [Int.min_def]
  split <;> split <;> omega

theorem rectangular_deficit (k x z : Nat) (hx : x ≤ k) (hz : x ≤ z) :
    k - min k z ≤ k - x := by omega

theorem nonheavy_17 : 4*(55:Nat)+45+5>242 := by decide
theorem nonheavy_18 : 5*(66:Nat)+6>264 := by decide

#print axioms five_unique_quarter
#print axioms five_majority
#print axioms five_pair
#print axioms rectangular_deficit
#print axioms nonheavy_17
#print axioms nonheavy_18
