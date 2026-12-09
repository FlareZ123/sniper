import Std

namespace FlagGapAgent17

/-- Smoothing a pair: exact product gain, not just strictness. -/
theorem pair_gain (a b : Nat) (hab : a+2 ≤ b) :
    a*b + (b-a-1) = (a+1)*(b-1) := by
  obtain ⟨d,hd⟩ := Nat.exists_eq_add_of_le hab
  rw [hd]
  have h₁ : a+2+d-a-1 = d+1 := by omega
  have h₂ : a+2+d-1 = a+1+d := by omega
  rw [h₁,h₂]
  simp only [Nat.mul_add, Nat.add_mul, Nat.mul_one, Nat.one_mul]
  omega

/-- Any two-factor smoothing improves the full product by at least the
product of all the factors not being changed. -/
theorem smoothing_gap (a b R : Nat) (h : a+2 ≤ b) :
    a*b*R + R ≤ (a+1)*(b-1)*R := by
  have he := pair_gain a b h
  have hg : 1 ≤ b-a-1 := by omega
  calc
    a*b*R + R = (a*b+1)*R := by simp [Nat.add_mul]
    _ ≤ (a*b+(b-a-1))*R := Nat.mul_le_mul_right R (by omega)
    _ = (a+1)*(b-1)*R := by rw [he]

/-- Monotone loss of one vertex from a maximum balanced factor. -/
theorem decrement_gap (a R : Nat) (ha : 1 ≤ a) :
    (a-1)*R + R = a*R := by
  calc
    (a-1)*R+R = ((a-1)+1)*R := by simp [Nat.add_mul]
    _ = a*R := by congr 1; omega

/-- For nonnegative factors, removing any selected pair gives at least the
product obtained by removing the two largest factors. The two pairs may
share one factor. These are precisely the two nontrivial exchange cases. -/
theorem shared_pair (a c R : Nat) (h : a ≤ c) : a*R ≤ c*R :=
  Nat.mul_le_mul_right R h

theorem disjoint_pair (a b c d R : Nat) (h₁ : a ≤ c) (h₂ : b ≤ d) :
    a*b*R ≤ c*d*R := Nat.mul_le_mul_right R (Nat.mul_le_mul h₁ h₂)

/-- Sum of terms each bounded by B. -/
theorem sum_bound (xs : List Nat) (B : Nat) (h : ∀ x ∈ xs, x ≤ B) :
    xs.sum ≤ xs.length*B := by
  induction xs with
  | nil => simp
  | cons x ys ih =>
    have hx := h x (by simp)
    have hy := ih (fun y hy => h y (by simp [hy]))
    simp only [List.sum_cons,List.length_cons,Nat.add_mul,Nat.one_mul]
    omega

/-- One deficient link suffices to improve the recurrence bound by D. -/
theorem one_deficient_link (xs : List Nat) (B D : Nat)
    (h : ∀ x ∈ xs, x ≤ B) (hd : ∃ x ∈ xs, x+D ≤ B) :
    xs.sum+D ≤ xs.length*B := by
  induction xs with
  | nil => simp at hd
  | cons a ys ih =>
    have ha := h a (by simp)
    have ht : ∀ x ∈ ys, x ≤ B := fun x hx => h x (by simp [hx])
    obtain ⟨x,hx,hxD⟩ := hd
    simp only [List.mem_cons] at hx
    rcases hx with hx|hx
    · subst x
      have hy := sum_bound ys B ht
      simp only [List.sum_cons,List.length_cons,Nat.add_mul,Nat.one_mul]
      omega
    · have hy := ih ht ⟨x,hx,hxD⟩
      simp only [List.sum_cons,List.length_cons,Nat.add_mul,Nat.one_mul]
      omega

/-- An isolated first layer multiplies a deficit from a smaller instance. -/
theorem multiply_deficit (x B D a : Nat) (h : x+D ≤ B) :
    a*x+a*D ≤ a*B := by
  rw [← Nat.mul_add]
  exact Nat.mul_le_mul_left a h

/-- The arithmetic of the sharp construction: one cross-edge deletion
removes exactly the factor product R of all other groups. -/
theorem cross_edge_rank (a b R : Nat) (ha : 1 ≤ a) (hb : 1 ≤ b) :
    ((a-1)*b+(b-1))*R+R = a*b*R := by
  calc
    ((a-1)*b+(b-1))*R+R = ((a-1)*b+(b-1)+1)*R := by simp [Nat.add_mul]
    _ = a*b*R := by
      congr 1
      have h := decrement_gap a b ha
      omega

#print axioms pair_gain
#print axioms smoothing_gap
#print axioms decrement_gap
#print axioms shared_pair
#print axioms disjoint_pair
#print axioms sum_bound
#print axioms one_deficient_link
#print axioms multiply_deficit
#print axioms cross_edge_rank

end FlagGapAgent17
