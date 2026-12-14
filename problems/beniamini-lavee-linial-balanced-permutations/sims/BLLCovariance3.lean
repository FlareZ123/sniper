import Std

namespace BLLCovariance3

def fall (x : Int) : Nat → Int
  | 0 => 1
  | t+1 => fall x t * (x - (t : Int))

def same (m a b : Int) : Prop := m ∣ (a - b)

theorem same_mul {m a b c d : Int} (h : same m a b) (h' : same m c d) :
    same m (a*c) (b*d) := by
  obtain ⟨u,hu⟩ := h
  obtain ⟨v,hv⟩ := h'
  unfold same
  refine ⟨u*c+b*v, ?_⟩
  grind

theorem same_add {m a b c d : Int} (h : same m a b) (h' : same m c d) :
    same m (a+c) (b+d) := by
  obtain ⟨u,hu⟩ := h
  obtain ⟨v,hv⟩ := h'
  unfold same
  exact ⟨u+v, by grind⟩

theorem same_sub {m a b c d : Int} (h : same m a b) (h' : same m c d) :
    same m (a-c) (b-d) := by
  obtain ⟨u,hu⟩ := h
  obtain ⟨v,hv⟩ := h'
  unfold same
  exact ⟨u-v, by grind⟩

theorem same_refl (m a : Int) : same m a a := by
  unfold same
  exact ⟨0, by simp⟩

theorem same_var (x y : Int) : same (x-y) x y := by
  unfold same
  exact ⟨1, by simp⟩

theorem fall_congr (x y : Int) (t : Nat) : same (x-y) (fall x t) (fall y t) := by
  induction t with
  | zero => exact same_refl _ _
  | succ t ih =>
    simp only [fall]
    exact same_mul ih (same_sub (same_var x y) (same_refl _ _))

-- Clearing the fixed denominators 2*(t!)^2*(t+1)^2 gives this polynomial.
def H (n : Int) (t : Nat) (a b : Int) : Int :=
  (n-t)*(n-t-1)*fall n t*((t+1 : Int)^2*a+2*(n-t)*b)

theorem H_congr (n : Int) (t : Nat) (a b : Int) :
    same (n-((t : Int)+2)) (H n t a b) (H ((t : Int)+2) t a b) := by
  let k : Int := (t : Int)+2
  have hn := same_var n k
  have hn' := same_sub hn (same_refl (n-k) (t : Int))
  unfold H
  exact same_mul (same_mul (same_mul hn' (same_sub hn' (same_refl (n-k) 1)))
    (fall_congr n k t)) (same_add (same_refl _ _) (same_mul (same_mul (same_refl _ _) hn') (same_refl _ _)))

theorem specialize_H (n : Int) (t : Nat) (a b : Int)
    (h : (n-((t : Int)+2)) ∣ H n t a b) :
    (n-((t : Int)+2)) ∣ 2*fall ((t : Int)+2) t*((t+1 : Int)^2*a+4*b) := by
  have hh : (n-((t : Int)+2)) ∣ H n t a b - H ((t : Int)+2) t a b := H_congr n t a b
  have he := Int.dvd_sub h hh
  have hs : H n t a b - (H n t a b - H ((t : Int)+2) t a b) = H ((t : Int)+2) t a b := by omega
  rw [hs] at he
  have ht : H ((t : Int)+2) t a b = 2*fall ((t : Int)+2) t*((t+1 : Int)^2*a+4*b) := by
    unfold H
    grind
  rwa [ht] at he

theorem two_overlap_factors (n t : Int) :
    (n-t)-2 = n-(t+2) ∧
    (n-t)*(n-t-1)-2 = (n-(t+2))*(n-t+1) := by grind

-- Abstract integer aggregate of the overlap expansion, with zero sum at n=k.
theorem overlap_sum_factor (n t g0 g1 g2 : Int) (h : g0+g1+g2=0) :
    2*g0+(n-t)*g1+(n-t)*(n-t-1)*g2 =
      (n-(t+2))*(g1+(n-t+1)*g2) := by grind

-- The exact formal scalar implication behind the coverage congruence.
-- c is the fixed integer multiplier remaining after clearing denominators.
theorem coverage_congruence (n : Int) (t : Nat) (a b c g0 g1 g2 : Int)
    (h : g0+g1+g2=0)
    (he : H n t a b = c*(2*g0+(n-t)*g1+(n-t)*(n-t-1)*g2)) :
    (n-((t : Int)+2)) ∣ 2*fall ((t : Int)+2) t*((t+1 : Int)^2*a+4*b) := by
  apply specialize_H
  rw [he, overlap_sum_factor n (t : Int) g0 g1 g2 h]
  exact ⟨c*(g1+(n-t+1)*g2), by grind⟩

-- The rank-based covariance score is strictly monotone under removing an adjacent inversion.
theorem adjacent_improves (t a b : Int) (ht : t >= 2) (hab : a > b) :
    (t+1)^2 + 4*(a-b) > 0 := by
  have hsq : 0 ≤ (t+1)^2 := by
    rw [Int.pow_succ, Int.pow_one]
    exact Int.mul_nonneg (by omega) (by omega)
  omega

theorem adjacent_dot (i a b : Int) :
    (i*b+(i+1)*a)-(i*a+(i+1)*b)=a-b := by grind

-- The endpoint score range (times 6) is the stated polynomial.
theorem range_identity (t : Int) :
    3*(t+1)^2*t*(t-1)+4*t*(t+1)*(t-1) = t*(t-1)*(t+1)*(3*t+7) := by grind

def insertEverywhere (x : Nat) : List Nat → List (List Nat)
  | [] => [[x]]
  | a::as => (x::a::as) :: (insertEverywhere x as).map (fun b => a::b)

def perms : Nat → List (List Nat)
  | 0 => [[]]
  | n+1 => (perms n).flatMap (insertEverywhere (n+1))

def increasingPairs : List Nat → Nat
  | [] => 0
  | a::as => (as.filter (fun b => a < b)).length + increasingPairs as

def dot : Nat → List Nat → Nat
  | _, [] => 0
  | i, a::as => i*a + dot (i+1) as

def score (t : Nat) (p : List Nat) : Nat := (t+1)^2 * increasingPairs p + 4*dot 1 p

def tallyOne (a : Nat) : List (Nat × Nat) → List (Nat × Nat)
  | [] => [(a,1)]
  | (b,n)::bs => if a==b then (b,n+1)::bs else (b,n)::tallyOne a bs

def maxLevel (t : Nat) : Nat :=
  let counts := ((perms t).map (score t)).foldl (fun acc a => tallyOne a acc) []
  counts.foldl (fun m p => max m p.2) 0

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem level2 : maxLevel 2 = 1 := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem level3 : maxLevel 3 = 2 := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem level4 : maxLevel 4 = 4 := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem level5 : maxLevel 5 = 10 := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem level6 : maxLevel 6 = 32 := by decide

end BLLCovariance3

#print axioms BLLCovariance3.fall_congr
#print axioms BLLCovariance3.H_congr
#print axioms BLLCovariance3.specialize_H
#print axioms BLLCovariance3.two_overlap_factors
#print axioms BLLCovariance3.adjacent_improves
#print axioms BLLCovariance3.adjacent_dot
#print axioms BLLCovariance3.range_identity
#print axioms BLLCovariance3.level2
#print axioms BLLCovariance3.level3
#print axioms BLLCovariance3.level4
#print axioms BLLCovariance3.level5
#print axioms BLLCovariance3.level6

#print axioms BLLCovariance3.overlap_sum_factor
#print axioms BLLCovariance3.coverage_congruence
