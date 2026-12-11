import Std

namespace MinimumDistancePlateau76

-- A pair of predicates is r-separated in the integer line.
def Separated (B C : Int → Prop) (r : Int) : Prop :=
  ∀ b c, B b → C c → b+r ≤ c ∨ c+r ≤ b

theorem blocked_terminal (B C A : Int → Prop) (r x x' : Int)
    (sep : Separated B C r)
    (splitA : ∀ z, A z ↔ B z ∨ C z)
    (next : B x') (h₁ : x < x') (h₂ : x' < x+2*r)
    (notB : ¬ B (x+r)) : ¬ A (x+r) := by
  intro h
  rcases (splitA _).mp h with hb | hc
  · exact notB hb
  · have := sep x' (x+r) next hc
    omega

theorem middle_shift_transfer (B C A : Int → Prop) (r t x : Int)
    (sep : Separated B C r)
    (splitA : ∀ z, A z ↔ B z ∨ C z)
    (ht : 0 < t ∧ t < r) (hx : B x)
    (cover : A (x+t) ∨ A (x+t-r)) : B (x+t) ∨ B (x+t-r) := by
  rcases cover with h | h
  · rcases (splitA _).mp h with hb | hc
    · exact Or.inl hb
    · have := sep x (x+t) hx hc
      omega
  · rcases (splitA _).mp h with hb | hc
    · exact Or.inr hb
    · have := sep x (x+t-r) hx hc
      omega

theorem first_hole_preimage (B C : Int → Prop) (r x : Int)
    (sep : Separated B C r) (hr : 2 ≤ r) (hx : B x) :
    ¬ C (x+1-r) := by
  intro hc
  have := sep x (x+1-r) hx hc
  omega

theorem cross_gap_preimage (B C : Int → Prop) (r b z : Int)
    (sep : Separated B C r) (hb : B b) (hz : b < z ∧ z < b+r) :
    ¬ C (z-r) := by
  intro hc
  have := sep b (z-r) hb hc
  omega

theorem cluster_saturation (m ell R E : Int)
    (h₁ : m+E ≤ R) (h₂ : ell-1 ≤ E) (h₃ : R ≤ m+ell-1) :
    R = m+ell-1 ∧ E = ell-1 := by omega

theorem gap_saturation (m r G d : Int)
    (h₁ : d ≤ r+G-(r-1)) (h₂ : G ≤ m-1) (h₃ : m ≤ d) :
    G = m-1 ∧ d = m := by omega

-- B∪(B+r) has H=r−1−sigma holes, where sigma=2m−2−L.
theorem internal_gap_budget (m L r b b' H : Int)
    (hL : L ≤ 2*m-2) (hH : H = L+r+1-2*m)
    (hgap : b+2*r ≤ b') (holes : b'-b-r-1 ≤ H) :
    L = 2*m-2 ∧ b' = b+2*r ∧ H = r-1 := by omega

-- Classical Freiman lower bound is supplied as its two-branch scalar consequence.
theorem one_side_saturation (m L r D n K I : Int)
    (hr : 2 ≤ r) (hL : 2*m-r-1 ≤ L)
    (freiman : (m+L ≤ D) ∨ (3*m-3 ≤ D))
    (expansion : n+L ≤ K) (overlap : I ≤ L-r+1)
    (plateau : D+K-I = 3*m+n-2) :
    D = 3*m-r-1 ∧ K = n+L ∧ I = L-r+1 := by omega

theorem one_side_no_holes (m L r D : Int)
    (hr : 3 ≤ r) (hL : 2*m-r-1 ≤ L)
    (freiman : (m+L ≤ D) ∨ (3*m-3 ≤ D))
    (eq : D = 3*m-r-1) : L = 2*m-r-1 := by omega

theorem both_sides_exception (m L r D l h : Int)
    (hr : 2 ≤ r) (hL : 2*m-r-1 ≤ L ∧ L ≤ 2*m-2)
    (freiman : (m+L ≤ D) ∨ (3*m-3 ≤ D))
    (edgeCount : l+h ≥ r+1+(2*m-2-L))
    (outsideBudget : D+l+h-2 ≤ 3*m-2) :
    r = 2 ∧ L = 2*m-2 ∧ D = 3*m-3 ∧ l+h = 3 := by omega

theorem internal_two_holes (m n r D S : Int)
    (hr : 2 ≤ r) (freiman : 3*m-3 ≤ D)
    (outsideAndHoles : D+(n-1)+(r-1)+2 ≤ S)
    (plateau : S = 3*m+n-2) : False := by omega

-- Two points in alternating full r-blocks cannot sum to the missing
-- residue 2r−1 modulo 2r.  This handles both the midpoint hole and
-- the one-sided upper overlap hole without a finite census.
theorem alternating_sum_hole (r k t u v : Int)
    (hr : 0 < r) (hu : 0 ≤ u ∧ u < r) (hv : 0 ≤ v ∧ v < r) :
    2*r*k+u+v ≠ 2*r*t-1 := by
  intro h
  by_cases hk : k < t
  · have le : k ≤ t-1 := by omega
    have H := Int.mul_le_mul_of_nonneg_left le (by omega : 0 ≤ 2*r)
    rw [Int.mul_sub, Int.mul_one] at H
    omega
  · have H := Int.mul_le_mul_of_nonneg_left (by omega : t ≤ k) (by omega : 0 ≤ 2*r)
    omega

theorem top_sum_requires_prev (B : Int → Prop) (L : Int)
    (bound : ∀ x, B x → x ≤ L)
    (hit : ∃ x y, B x ∧ B y ∧ x+y=2*L-1) : B (L-1) := by
  rcases hit with ⟨x,y,hx,hy,hs⟩
  have bx := bound x hx
  have by' := bound y hy
  have h : x=L-1 ∨ y=L-1 := by omega
  rcases h with h | h
  · exact h ▸ hx
  · exact h ▸ hy

theorem mod_four_missing_one (x y : Int)
    (hx : x%4=0 ∨ x%4=3) (hy : y%4=0 ∨ y%4=3) :
    (x+y)%4 ≠ 1 := by omega

theorem left_tail_obstruction (c : Int) (hc : c ≤ -2) :
    c+3=1 ∨ c+4=1 ∨ (c < c+3 ∧ c+3 < 0) := by omega

-- In the four-point unit-contact exception the expanded A-set has
-- precisely two possible starts along the shift by five.
theorem two_start_residues (V : Nat → Prop)
    (step : ∀ n, V n → n=0 ∨ n=1 ∨ (5≤n ∧ V (n-5))) :
    ∀ n, V n → n%5=0 ∨ n%5=1 := by
  intro n
  induction n using Nat.strongRecOn with
  | ind n ih =>
    intro hn
    rcases step n hn with h | h | h
    · omega
    · omega
    · have hp := ih (n-5) (by omega) h.2
      omega

theorem no_three_consecutive (n : Nat)
    (h₀ : n%5=0 ∨ n%5=1)
    (h₁ : (n+1)%5=0 ∨ (n+1)%5=1)
    (h₂ : (n+2)%5=0 ∨ (n+2)%5=1) : False := by omega

-- A full alternating r-cover forces full r-blocks; the same lemma
-- applies after shifting the origin past the unique internal defect.
theorem alternating_blocks (f : Nat → Bool) (r L : Nat)
    (low : ∀ j, j < r → f j = true)
    (step : ∀ x, r ≤ x → x ≤ L → f x = !(f (x-r))) :
    ∀ k j, j < r → k*r+j ≤ L → f (k*r+j) = (k%2 == 0) := by
  intro k
  induction k with
  | zero =>
    intro j hj hL
    simpa using low j hj
  | succ k ih =>
    intro j hj hL
    have e : (k+1)*r+j = k*r+j+r := by simp [Nat.add_mul]; omega
    have le : k*r+j ≤ L := by omega
    have sub : (k+1)*r+j-r = k*r+j := by omega
    have H := step ((k+1)*r+j) (by omega) hL
    rw [sub, ih j hj le] at H
    by_cases h : k%2=0
    · have h' : (k+1)%2=1 := by omega
      simp [h, h'] at H ⊢
      exact H
    · have h0 : k%2=1 := by omega
      have h' : (k+1)%2=0 := by omega
      simp [h0, h'] at H ⊢
      exact H

#print axioms blocked_terminal
#print axioms middle_shift_transfer
#print axioms first_hole_preimage
#print axioms cross_gap_preimage
#print axioms cluster_saturation
#print axioms gap_saturation
#print axioms internal_gap_budget
#print axioms one_side_saturation
#print axioms one_side_no_holes
#print axioms both_sides_exception
#print axioms internal_two_holes
#print axioms alternating_sum_hole
#print axioms top_sum_requires_prev
#print axioms mod_four_missing_one
#print axioms left_tail_obstruction
#print axioms two_start_residues
#print axioms no_three_consecutive
#print axioms alternating_blocks

end MinimumDistancePlateau76
