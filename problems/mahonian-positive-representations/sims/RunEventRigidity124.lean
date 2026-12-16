import Std

namespace RunEventRigidity124

def qi (q : Nat) : Nat → Nat
  | 0 => 0
  | h+1 => 1 + q * qi q h

theorem qi_succ (q h : Nat) : qi q (h+1) = 1 + q * qi q h := rfl

theorem qi_add_pow (q h : Nat) : qi q (h+1) = qi q h + q^h := by
  induction h with
  | zero => simp [qi]
  | succ h ih =>
    rw [qi_succ q (h+1), ih, Nat.mul_add, Nat.pow_succ, Nat.mul_comm (q^h) q]
    have he := qi_succ q h
    omega

/-- The bottom-closure prefix identity E=q^(s-1) z B(z/q),
clearing the one changed power in each coefficient. -/
theorem bottom_prefix_start (q h b : Nat) :
    (q * (qi q (h+1) * b), qi q (h+2) * b) =
      (qi q (h+1) * (q*b), qi q (h+2) * b) := by
  simp [Nat.mul_left_comm]

theorem bottom_prefix_append (q h b : Nat) :
    (q * (qi q h * b), qi q (h+1) * b) =
      (qi q h * (q*b), qi q (h+1) * b) := by
  simp [Nat.mul_left_comm]

/-- R1's accumulated marked source plus the shifted start transfer,
coefficientwise with the common q power removed. -/
theorem shifted_start (q h b : Nat) :
    q * (qi q (h+1) * b) + b = qi q (h+2) * b := by
  rw [qi_succ q (h+1), Nat.add_mul, Nat.one_mul, Nat.mul_assoc]
  omega

theorem shifted_append (q h b : Nat) :
    q * (qi q h * b) + b = qi q (h+1) * b := by
  rw [qi_succ, Nat.add_mul, Nat.one_mul, Nat.mul_assoc]
  omega

/-- L1 exchanges the two middle terms in the four possible top-start
contributions (open/closed times singleton/nonsingleton). -/
theorem marked_swap (q h b : Nat) :
    q^h*b + q^(h+1)*b = q^(h+1)*b + q^h*b := Nat.add_comm ..

/-- Classifying the two remaining integral coordinates. -/
theorem three_laws (x y : Int) (hx : x*x=x) (hy : y*y = -y)
    (hxy : x*y=0) : (x=0 ∧ y=0) ∨ (x=1 ∧ y=0) ∨ (x=0 ∧ y= -1) := by
  have p : x*(x-1)=0 := by rw [Int.mul_sub, Int.mul_one, hx]; omega
  have t : y*(y+1)=0 := by rw [Int.mul_add, Int.mul_one, hy]; omega
  rcases Int.mul_eq_zero.mp p with h|h <;> rcases Int.mul_eq_zero.mp t with h'|h'
  · exact Or.inl ⟨h,h'⟩
  · exact Or.inr (Or.inr ⟨h,by omega⟩)
  · exact Or.inr (Or.inl ⟨by omega,h'⟩)
  · have a : x=1 := by omega
    have b : y= -1 := by omega
    rw [a,b] at hxy
    omega

/-- At each value cut, the four binary adjacent-triple counts are determined
by length, number of increasing runs, number of singleton runs, and the two
endpoint-singleton indicators. This is their arithmetic sum check. -/
theorem grouped_triples (n r s a d : Int) :
    (n-2*r+s)+(r-1-s+d)+(r-1-s+a)+(s-a-d)=n-2 := by omega

/-- Algebra for a lower/upper digit interval reflected in its base interval. -/
theorem reflected_width (l u a b : Int) (hl : l ≤ a) (hu : b ≤ u) (_hab : a ≤ b) :
    (l+u-a)-(l+u-b) = b-a ∧ l ≤ l+u-b ∧ l+u-a ≤ u := by omega

theorem reflected_translation (l u a b k : Int) (h1 : a ≤ k) (h2 : k ≤ b) :
    l+u-b ≤ k+(l+u-a-b) ∧ k+(l+u-a-b) ≤ l+u-a := by omega

#print axioms qi_add_pow
#print axioms bottom_prefix_start
#print axioms bottom_prefix_append
#print axioms shifted_start
#print axioms shifted_append
#print axioms marked_swap
#print axioms three_laws
#print axioms grouped_triples
#print axioms reflected_width
#print axioms reflected_translation

end RunEventRigidity124
