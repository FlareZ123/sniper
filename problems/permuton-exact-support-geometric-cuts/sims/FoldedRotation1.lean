import Std

namespace FoldedRotation1

-- Exact continuant determinant step.
theorem det_step (a p u q v : Int) :
    (a*p+u)*q-p*(a*q+v) = -(p*v-u*q) := by
  simp only [Int.add_mul, Int.mul_add]
  have h : (a*p)*q = p*(a*q) := by ac_rfl
  omega

structure CFState where
  p : Int
  u : Int
  q : Int
  v : Int

def det (c : CFState) : Int := c.p*c.v-c.u*c.q

def step (c : CFState) (a : Int) : CFState :=
  ⟨a*c.p+c.u, c.p, a*c.q+c.v, c.q⟩

theorem det_neg (c : CFState) (a : Int) : det (step c a) = -det c := by
  exact det_step a c.p c.u c.q c.v

theorem det_unit (l : List Int) (c : CFState) (h : det c = 1 ∨ det c = -1) :
    det (l.foldl step c) = 1 ∨ det (l.foldl step c) = -1 := by
  induction l generalizing c with
  | nil => exact h
  | cons a l ih =>
    apply ih (step c a)
    rw [det_neg]
    rcases h with h | h <;> simp [h]

-- Append the normalized folded tail z=(b*q-v)/q.
theorem fold_den (b q v : Int) : (b*q-v)*q+q*v = b*q*q := by
  simp only [Int.sub_mul]
  have h : v*q = q*v := Int.mul_comm _ _
  omega

theorem fold_num (b p u q v : Int) :
    (b*q-v)*p+q*u = b*p*q+(q*u-p*v) := by
  simp only [Int.sub_mul]
  have h1 : (b*q)*p = b*p*q := by ac_rfl
  have h2 : v*p = p*v := Int.mul_comm _ _
  omega

-- Normalization of the signed reverse tail: first replace a by a-1,
-- prepend 1, then prepend b-1.
theorem normalized_tail (a b v w : Int) :
    (b-1)*(v+((a-1)*v+w))+((a-1)*v+w) = b*(a*v+w)-v := by
  simp only [Int.sub_mul, Int.mul_add, Int.mul_sub, Int.one_mul]
  have h1 : b*(a*v) = (b*a)*v := by ac_rfl
  omega

#print axioms det_step
#print axioms det_unit
#print axioms fold_den
#print axioms fold_num
#print axioms normalized_tail

end FoldedRotation1
