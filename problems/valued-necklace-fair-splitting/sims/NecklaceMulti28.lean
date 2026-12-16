import Std

namespace NecklaceMulti28

set_option exponentiation.threshold 3000

-- All numerical comparisons in the probabilistic construction are exact.
-- The proof uses no floating-point estimate or external numerical oracle.
theorem hitProbability10 :
    (619 : Nat) * 175^4 < 10000 * 96 * 35 * 12^3 * (12-2) := by decide

theorem hitProbability6 :
    (2786 : Nat) * 328^4 < 100000 * 32 * 70 * 20^3 * (20-2) := by decide

theorem recordInitial10 : (14 : Nat) <= 103^7 := by decide

theorem recordInitial6 : (16 : Nat) <= 168^8 := by decide

-- Exact clearing of all positive denominators in the union-bound factor.
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem unionBound10 :
    (103 : Nat)^7 * 104^350 * 10610^1225 * 11^5 * 10381^887 <
      102^350 * 10609^1225 * 11000^887 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem unionBound6 :
    (168 : Nat)^8 * 169^656 * 28225^2624 * 12^6 * 584677^2467 <
      167^656 * 28224^2624 * 600000^2467 := by decide

-- For seven phases with spacing 25h, a phase has at least 12h
-- representatives of either initial sign. The analogous count is 20h
-- for eight phases with spacing 41h. Absolute differences are encoded
-- by the two additive inequalities to avoid truncated subtraction.
theorem phaseCount (a h x y : Nat) (hh : 1 <= h)
    (hs : (2*a+1)*h - 1 <= x+y)
    (hd1 : x <= y+h) (hd2 : y <= x+h) : a*h <= x ∧ a*h <= y := by
  have he : (2*a+1)*h = 2*(a*h)+h := by
    rw [Nat.add_mul, Nat.mul_assoc, Nat.one_mul]
  omega

-- One deletion charge per original dirty region and per interior cut row.
-- The count of destroyed ordered hits is bounded by the maximum number
-- of hits containing a deleted region. For m=7, C(7,4)=35, C(6,3)=20;
-- for m=8, C(8,4)=70, C(7,3)=35.
theorem hitLoss10 (h d : Nat) (hd : d <= 7*h) :
    4*35*(12*h)^3*((12-2)*h) + d*(2*20*(12*h)^3) <=
      4*35*(12*h)^4 := by
  have H := Nat.mul_le_mul_right (2*20*(12*h)^3) hd
  have E : 4*35*(12*h)^3*((12-2)*h) + 7*h*(2*20*(12*h)^3) =
      4*35*(12*h)^4 := by
    calc
      _ = 140*10*(h*(12*h)^3) + 7*40*(h*(12*h)^3) := by
        change 140*(12*h)^3*(10*h) + 7*h*(40*(12*h)^3) = _
        congr 1 <;> ac_rfl
      _ = (140*10+7*40)*(h*(12*h)^3) := by rw [Nat.add_mul]
      _ = 140*(12*h)^4 := by
        rw [Nat.pow_succ]
        change 1680*(h*(12*h)^3) = 140*((12*h)^3*(12*h))
        have e : (1680 : Nat) = 140*12 := rfl
        rw [e]
        ac_rfl
  omega

theorem hitLoss6 (h d : Nat) (hd : d <= 8*h) :
    8*70*(20*h)^3*((20-2)*h) + d*(4*35*(20*h)^3) <=
      8*70*(20*h)^4 := by
  have H := Nat.mul_le_mul_right (4*35*(20*h)^3) hd
  have E : 8*70*(20*h)^3*((20-2)*h) + 8*h*(4*35*(20*h)^3) =
      8*70*(20*h)^4 := by
    calc
      _ = 560*18*(h*(20*h)^3) + 8*140*(h*(20*h)^3) := by
        change 560*(20*h)^3*(18*h) + 8*h*(140*(20*h)^3) = _
        congr 1 <;> ac_rfl
      _ = (560*18+8*140)*(h*(20*h)^3) := by rw [Nat.add_mul]
      _ = 560*(20*h)^4 := by
        rw [Nat.pow_succ]
        change 11200*(h*(20*h)^3) = 560*((20*h)^3*(20*h))
        have e : (11200 : Nat) = 560*20 := rfl
        rw [e]
        ac_rfl
  omega

theorem colorCount10 (h : Nat) : 887*h+44*h+(175*h-1) = 1106*h-1 := by omega

theorem colorCount6 (h : Nat) : 2*2467*h+164*h+(328*h-1) = 5426*h-1 := by omega

#print axioms hitProbability10
#print axioms hitProbability6
#print axioms recordInitial10
#print axioms recordInitial6
#print axioms unionBound10
#print axioms unionBound6
#print axioms phaseCount
#print axioms hitLoss10
#print axioms hitLoss6
#print axioms colorCount10
#print axioms colorCount6
end NecklaceMulti28
