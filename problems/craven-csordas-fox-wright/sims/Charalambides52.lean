import Std

/-! Floor interlacing certificate for the Charalambides subfamilies.
All divisions below are natural-number Euclidean divisions; the rational
argument t is p/q, q>0. The analytic passage from these inequalities to
real-zero entire functions is in the accompanying manuscript, not here. -/
namespace Charalambides52

theorem carry (x y q : Nat) (hq : 0 < q) :
    x / q + y / q ≤ (x+y)/q ∧
    (x+y)/q ≤ x/q+y/q+1 := by
  rw [Nat.add_div hq]
  split <;> omega

theorem consecutiveCarry (x y q : Nat) (hq : 0 < q) :
    x/q+(x+y)/q+(y+y)/q ≤ ((x+y)+(x+y))/q+y/q ∧
    ((x+y)+(x+y))/q+y/q ≤ x/q+(x+y)/q+(y+y)/q+1 := by
  have hx := Nat.mod_lt x hq
  have hy := Nat.mod_lt y hq
  have hxy := Nat.add_div (a:=x) (b:=y) hq
  have hxx := Nat.add_div (a:=x+y) (b:=x+y) hq
  have hyy := Nat.add_div (a:=y) (b:=y) hq
  have hm := Nat.add_mod x y q
  by_cases hc : q ≤ x % q + y % q
  · have hm' : (x+y)%q = x%q+y%q-q := by
      rw [hm, Nat.mod_eq_sub_mod hc, Nat.mod_eq_of_lt (by omega)]
    rw [ite_eq_left hc] at hxy
    rw [hm'] at hxx
    split at hxx <;> split at hyy <;> omega
  · have hm' : (x+y)%q = x%q+y%q := by
      rw [hm, Nat.mod_eq_of_lt (by omega)]
    rw [ite_eq_right hc] at hxy
    rw [hm'] at hxx
    split at hxx <;> split at hyy <;> omega

def below (m n p q : Nat) : Nat := m*p/q+n*p/q+2*p/q
def above (m n p q : Nat) : Nat := (m+n+1)*p/q+p/q

theorem oneFamily (n p q : Nat) (hq : 0 < q) :
    below 1 n p q ≤ above 1 n p q ∧
    above 1 n p q ≤ below 1 n p q + 1 := by
  have h := carry (n*p) (2*p) q hq
  unfold below above
  have e : (1+n+1)*p = n*p+2*p := by
    simp only [Nat.add_mul, Nat.one_mul]
    omega
  rw [e]
  simp only [Nat.one_mul]
  omega

theorem consecutiveFamily (m p q : Nat) (hq : 0 < q) :
    below m (m+1) p q ≤ above m (m+1) p q ∧
    above m (m+1) p q ≤ below m (m+1) p q + 1 := by
  have h := consecutiveCarry (m*p) p q hq
  unfold below above
  have e1 : (m+1)*p = m*p+p := by simp [Nat.add_mul]
  have e2 : (m+(m+1)+1)*p = (m*p+p)+(m*p+p) := by
    simp only [Nat.add_mul, Nat.one_mul]
    omega
  rw [e1,e2]
  have e3 : 2*p = p+p := by omega
  rw [e3]
  exact h

-- Every rational t in [0,1) lies in a single cell of an L-grid, where
-- L is a common multiple of the slope integers. Grid endpoints suffice.
theorem grid (a L p q : Nat) (ha : 0 < a) (hL : 0 < L) (hd : a ∣ L) :
    a*(L*p/q)/L = a*p/q := by
  obtain ⟨d, rfl⟩ := hd
  have hdpos : 0 < d := by
    cases d with
    | zero => simp at hL
    | succ d => omega
  rw [Nat.mul_div_mul_left _ _ ha, Nat.div_div_eq_div_mul]
  have he : a*d*p = (a*p)*d := by simp [Nat.mul_comm, Nat.mul_left_comm]
  rw [he, Nat.mul_div_mul_right _ _ hdpos]

def goodCell (m n L j : Nat) : Bool :=
    decide (below m n j L ≤ above m n j L ∧ above m n j L ≤ below m n j L+1)

theorem liftGrid (m n L p q : Nat) (hm : 0 < m) (hn : 0 < n)
    (hL : 0 < L) (hq : 0 < q) (hp : p < q)
    (hmd : m ∣ L) (hnd : n ∣ L) (h2d : 2 ∣ L) (hcd : (m+n+1) ∣ L)
    (hall : ∀ j : Fin L, goodCell m n L j = true) :
    below m n p q ≤ above m n p q ∧ above m n p q ≤ below m n p q+1 := by
  let j := L*p/q
  have hj : j < L := by
    unfold j
    apply (Nat.div_lt_iff_lt_mul hq).2
    exact Nat.mul_lt_mul_of_pos_left hp hL
  have h := hall ⟨j,hj⟩
  simp only [goodCell, decide_eq_true_eq] at h
  unfold below above at h ⊢
  unfold j at h
  rw [grid m L p q hm hL hmd, grid n L p q hn hL hnd,
      grid 2 L p q (by decide) hL h2d,
      grid (m+n+1) L p q (by omega) hL hcd] at h
  have h1 := grid 1 L p q (by decide) hL (Nat.one_dvd L)
  simp only [Nat.one_mul] at h1
  rw [h1] at h
  exact h

theorem sporadic35 (p q : Nat) (hq : 0 < q) (hp : p < q) :
    below 3 5 p q ≤ above 3 5 p q ∧ above 3 5 p q ≤ below 3 5 p q+1 := by
  apply liftGrid 3 5 90 p q (by decide) (by decide) (by decide) hq hp <;> decide

theorem sporadic38 (p q : Nat) (hq : 0 < q) (hp : p < q) :
    below 3 8 p q ≤ above 3 8 p q ∧ above 3 8 p q ≤ below 3 8 p q+1 := by
  apply liftGrid 3 8 24 p q (by decide) (by decide) (by decide) hq hp <;> decide

theorem sporadic59 (p q : Nat) (hq : 0 < q) (hp : p < q) :
    below 5 9 p q ≤ above 5 9 p q ∧ above 5 9 p q ≤ below 5 9 p q+1 := by
  apply liftGrid 5 9 90 p q (by decide) (by decide) (by decide) hq hp <;> decide

-- The CBF floor condition is not universal; two exact failures.
theorem equalTwoObstruction : above 2 2 11 20 < below 2 2 11 20 := by decide

theorem equalTwoDoubleExcess : below 2 2 2 5 + 1 < above 2 2 2 5 := by decide

#print axioms carry
#print axioms consecutiveCarry
#print axioms oneFamily
#print axioms consecutiveFamily
#print axioms grid
#print axioms liftGrid
#print axioms sporadic35
#print axioms sporadic38
#print axioms sporadic59
#print axioms equalTwoObstruction
#print axioms equalTwoDoubleExcess
end Charalambides52
