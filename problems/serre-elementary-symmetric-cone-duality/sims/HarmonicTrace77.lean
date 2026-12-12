import Std

namespace HarmonicTrace77

-- The diagonal of a rank-m orthogonal projection R orthogonal to sqrt(p)
-- satisfies p_i>=0, q_i=R_ii>=0, p_i+q_i<=1, sum p_i=1, sum q_i=m.
-- This denominator-free inequality controls its compressed trace.

theorem square_nonnegative (x : Rat) : 0 ≤ x*x := by
  by_cases hx : 0 ≤ x
  · exact Rat.mul_nonneg hx hx
  · have hnx : 0 ≤ -x := by grind
    have h := Rat.mul_nonneg hnx hnx
    grind

theorem capped_pair (m p q : Rat) (hp : 0 ≤ p) (hq : 0 ≤ q)
    (hc : p+q ≤ 1) : (m+1)*(m+1)*p*q ≤ m*m*p+q := by
  have hsq := square_nonnegative (m*p-q)
  have hn := Rat.add_nonneg (Rat.mul_nonneg (square_nonnegative m) hp) hq
  have h := Rat.mul_le_mul_of_nonneg_left hc hn
  grind

def first (xs : List (Rat × Rat)) : Rat := (xs.map Prod.fst).sum
def second (xs : List (Rat × Rat)) : Rat := (xs.map Prod.snd).sum
def pairSum (xs : List (Rat × Rat)) : Rat := (xs.map fun (p,q) => p*q).sum

theorem sum_capped (m : Rat) (xs : List (Rat × Rat))
    (hc : ∀ z ∈ xs, 0 ≤ z.1 ∧ 0 ≤ z.2 ∧ z.1+z.2 ≤ 1) :
    (m+1)*(m+1)*pairSum xs ≤ m*m*first xs+second xs := by
  induction xs with
  | nil => simp [pairSum,first,second]; grind
  | cons z zs ih =>
    have hz := hc z (by simp)
    have ht := ih (fun w hw => hc w (by simp [hw]))
    have hhead := capped_pair m z.1 z.2 hz.1 hz.2.1 hz.2.2
    change (m+1)*(m+1)*(z.1*z.2+pairSum zs) ≤ m*m*(z.1+first zs)+(z.2+second zs)
    grind

theorem projection_trace (m : Rat) (hm : 0 ≤ m) (xs : List (Rat × Rat))
    (hc : ∀ z ∈ xs, 0 ≤ z.1 ∧ 0 ≤ z.2 ∧ z.1+z.2 ≤ 1)
    (hp : first xs = 1) (hq : second xs = m) :
    (m+1)*pairSum xs ≤ m := by
  have h := sum_capped m xs hc
  rw [hp,hq] at h
  apply Classical.byContradiction
  intro hn
  have hstrict : m < (m+1)*pairSum xs := by grind
  have hpos : 0 < m+1 := by grind
  have h' := Rat.mul_lt_mul_of_pos_left hstrict hpos
  grind

theorem secular_tilt (r t : Rat) (xs : List Rat)
    (h : ∀ p ∈ xs, t ≠ p) :
    (xs.map (fun p => p*(1+r*p)/(t-p))).sum =
      (1+r*t)*(xs.map (fun p => p/(t-p))).sum-r*xs.sum := by
  induction xs with
  | nil => simp; grind
  | cons p ps ih =>
    have hp := h p (by simp)
    have ht := ih (fun w hw => h w (by simp [hw]))
    simp only [List.map_cons, List.sum_cons, ht]
    have hn : t-p ≠ 0 := by grind
    grind

#print axioms square_nonnegative
#print axioms capped_pair
#print axioms sum_capped
#print axioms projection_trace
#print axioms secular_tilt

end HarmonicTrace77
