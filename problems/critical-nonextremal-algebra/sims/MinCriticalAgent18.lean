import Std

namespace MinCritical

-- Deficits from the maximum p-1 exponent.  If their total is less
-- than p, coalescing any two cannot increase the dimension bound.
theorem mergeDeficits (p a b : Nat) (h : a+b <= p) :
    p * (p - (a+b)) <= (p-a)*(p-b) := by
  have he : p = (p-(a+b))+a+b := by omega
  let c := p-(a+b)
  have hp : p = c+a+b := he
  have hpa : p-a = c+b := by omega
  have hpb : p-b = c+a := by omega
  rw [hpa,hpb]
  change p*c <= (c+b)*(c+a)
  rw [hp]
  simp only [Nat.add_mul, Nat.mul_add]
  rw [Nat.mul_comm c a]
  omega

-- P*(P - sum deficits) <= P*product (P - deficit), in the
-- multiplicative scaling relevant to an arbitrary number of variables.
def volume (p : Nat) (ds : List Nat) : Nat :=
  (ds.map (fun d => p-d)).prod

theorem boxBound (p : Nat) (ds : List Nat) (h : ds.sum <= p) :
    p ^ ds.length * (p-ds.sum) <= p * volume p ds := by
  induction ds with
  | nil => simp [volume]
  | cons a ds ih =>
    simp only [List.sum_cons, List.length_cons] at h ⊢
    have hs : ds.sum <= p := by omega
    have ih := ih hs
    have hm := mergeDeficits p a ds.sum h
    simp only [volume, List.map_cons, List.prod_cons] at ih ⊢
    calc
      p ^ (ds.length+1) * (p-(a+ds.sum))
        = p ^ ds.length * (p*(p-(a+ds.sum))) := by
            rw [Nat.pow_succ, Nat.mul_assoc]
      _ <= p ^ ds.length * ((p-a)*(p-ds.sum)) := Nat.mul_le_mul_left _ hm
      _ = (p-a) * (p ^ ds.length*(p-ds.sum)) := by ac_rfl
      _ <= (p-a) * (p * (ds.map (fun d => p-d)).prod) := Nat.mul_le_mul_left _ ih
      _ = p * ((p-a)*(ds.map (fun d => p-d)).prod) := by ac_rfl

theorem boxBoundNonempty (p a : Nat) (ds : List Nat) (hp : 0 < p)
    (h : a + ds.sum <= p) :
    p ^ ds.length * (p-(a+ds.sum)) <= volume p (a::ds) := by
  have hm := boxBound p (a::ds) (by simpa using h)
  simp only [List.length_cons, List.sum_cons, Nat.pow_succ] at hm
  have hh : p*(p^ds.length*(p-(a+ds.sum))) <= p*volume p (a::ds) := by
    simpa only [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using hm
  exact Nat.le_of_mul_le_mul_left hh hp

#print axioms mergeDeficits
#print axioms boxBound
#print axioms boxBoundNonempty
end MinCritical

namespace MinCritical

-- The arithmetic obstruction in the criticality proof.  The input list
-- contains one exponent for each generator; no exponent reaches p.
theorem exponentCapacity (p : Nat) (es : List Nat)
    (h : ∀ e ∈ es, e < p) : es.sum <= es.length * (p-1) := by
  induction es with
  | nil => simp
  | cons e es ih =>
    have he := h e (by simp)
    have ht := ih (fun x hx => h x (by simp [hx]))
    simp only [List.sum_cons, List.length_cons, Nat.add_mul]
    omega

theorem fewerGeneratorsImpossible (p r s : Nat) (es : List Nat)
    (h : ∀ e ∈ es, e < p) (hr : es.length < r)
    (hs : (r-1)*(p-1) < s) : es.sum < s := by
  have h1 := exponentCapacity p es h
  have h2 : es.length <= r-1 := by omega
  have h3 := Nat.mul_le_mul_right (p-1) h2
  omega

-- A nonzero surviving top monomial of degree s, and a relation term
-- of degree m, can be paired with the complement of that term.
-- This is the exponent bookkeeping for the leading-term independence
-- argument; all higher total degrees vanish by nilpotency.
theorem shiftedDegree (s m d : Nat) (hm : m <= s) (hd : m < d) :
    s < d + (s-m) := by omega

-- At the first unequal coordinate, nonnegative translation preserves
-- the strict comparison.  This is the lexicographic elimination step
-- when every coordinate of e is bounded by the chosen top exponent.
theorem shiftedLex (b e d : Nat) (he : e <= b) (hd : e < d) :
    b < d+(b-e) := by omega

theorem shiftedEq (b e d : Nat) (he : e <= b) (hd : e = d) :
    b = d+(b-e) := by omega

-- Exact arithmetic of the minimum box and the two literal witnesses.
-- No claim of an algebra model is made by these three declarations.
theorem witnessDims : (4+1)*(1+1)-1 = 9 ∧ (3+1)*(2+1)-1 = 11 := by decide
theorem witnessDegrees : 4+1 = 5 ∧ 3+2 = 5 ∧ 5 > (2-1)*(5-1) := by decide

#print axioms exponentCapacity
#print axioms fewerGeneratorsImpossible
#print axioms shiftedDegree
#print axioms shiftedLex
#print axioms shiftedEq
#print axioms witnessDims
#print axioms witnessDegrees
end MinCritical
