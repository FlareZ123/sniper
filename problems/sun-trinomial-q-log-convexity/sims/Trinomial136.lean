import Std
set_option autoImplicit false
set_option maxHeartbeats 0
set_option linter.unusedSimpArgs false

def evalPoly (x : Int) : List Int → Int
  | [] => 0
  | a :: as => a + x * evalPoly x as

theorem polyNonneg (x : Int) (hx : 0 ≤ x) (cs : List Int)
    (hc : ∀ a ∈ cs, 0 ≤ a) : 0 ≤ evalPoly x cs := by
  induction cs with
  | nil => simp [evalPoly]
  | cons a as ih =>
    have ha : 0 ≤ a := hc a (by simp)
    have ht : ∀ b ∈ as, 0 ≤ b := by
      intro b hb
      exact hc b (by simp [hb])
    have hn := ih ht
    simpa [evalPoly] using Int.add_nonneg ha (Int.mul_nonneg hx hn)

theorem polyPositive (x a : Int) (hx : 0 ≤ x) (ha : 0 < a) (cs : List Int)
    (hc : ∀ b ∈ cs, 0 ≤ b) : 0 < evalPoly x (a :: cs) := by
  have hn := polyNonneg x hx cs hc
  have hm := Int.mul_nonneg hx hn
  simp only [evalPoly]
  omega

def num (j s : Int) : Int := 48*j^4-24*j^3+3*j^2+3*j+16*s
def den (j : Int) : Int := 16*j^4

theorem lower_numerator (a : Int) (ha : 0 ≤ a) :
    0 < (let j := a+11; num j (-1)) := by
  have h : (let j := a+11; num j (-1)) = evalPoly a [671204, 246909, 34059, 2088, 48] := by
    simp [num, den, evalPoly]
    grind
  rw [h]
  exact polyPositive a 671204 ha (by decide) [246909, 34059, 2088, 48] (by simp <;> omega)

theorem upper_numerator (a : Int) (ha : 0 ≤ a) :
    0 < (let j := a+11; num j 1) := by
  have h : (let j := a+11; num j 1) = evalPoly a [671236, 246909, 34059, 2088, 48] := by
    simp [num, den, evalPoly]
    grind
  rw [h]
  exact polyPositive a 671236 ha (by decide) [246909, 34059, 2088, 48] (by simp <;> omega)

theorem lower_step (a : Int) (ha : 0 ≤ a) :
    0 < (let j := a+11; ((2*j+1)*num j 1+3*j*den j)*den (j+1) - (j+1)*num j 1*num (j+1) (-1)) := by
  have h : (let j := a+11; ((2*j+1)*num j 1+3*j*den j)*den (j+1) - (j+1)*num j 1*num (j+1) (-1)) = evalPoly a [86387520, 40905328, 7699212, 720681, 33572, 623] := by
    simp [num, den, evalPoly]
    grind
  rw [h]
  exact polyPositive a 86387520 ha (by decide) [40905328, 7699212, 720681, 33572, 623] (by simp <;> omega)

theorem upper_step (a : Int) (ha : 0 ≤ a) :
    0 < (let j := a+11; (j+1)*num j (-1)*num (j+1) 1 - ((2*j+1)*num j (-1)+3*j*den j)*den (j+1)) := by
  have h : (let j := a+11; (j+1)*num j (-1)*num (j+1) 1 - ((2*j+1)*num j (-1)+3*j*den j)*den (j+1)) = evalPoly a [49087680, 24028304, 4650804, 445911, 21212, 401] := by
    simp [num, den, evalPoly]
    grind
  rw [h]
  exact polyPositive a 49087680 ha (by decide) [24028304, 4650804, 445911, 21212, 401] (by simp <;> omega)

theorem ratio_increase (a : Int) (ha : 0 ≤ a) :
    0 < (let j := a+11; num (j+1) (-1)*den j - num j 1*den (j+1)) := by
  have h : (let j := a+11; num (j+1) (-1)*den j - num j 1*den (j+1)) = evalPoly a [852379712, 449282224, 98534640, 11509984, 755296, 26400, 384] := by
    simp [num, den, evalPoly]
    grind
  rw [h]
  exact polyPositive a 852379712 ha (by decide) [449282224, 98534640, 11509984, 755296, 26400, 384] (by simp <;> omega)

theorem scaled_decrease (a : Int) (ha : 0 ≤ a) :
    0 < (let j := a+11; (j+1)^2*num j (-1)*den (j+1) - j^2*num (j+1) 1*den j) := by
  have h : (let j := a+11; (j+1)^2*num j (-1)*den (j+1) - j^2*num (j+1) 1*den j) = evalPoly a [5016526079936, 3962517005136, 1390734212400, 284657645264, 37446074160, 3283144176, 191855824, 7205568, 157824, 1536] := by
    simp [num, den, evalPoly]
    grind
  rw [h]
  exact polyPositive a 5016526079936 ha (by decide) [3962517005136, 1390734212400, 284657645264, 37446074160, 3283144176, 191855824, 7205568, 157824, 1536] (by simp <;> omega)

theorem ratio_below_three (a : Int) (ha : 0 ≤ a) :
    0 < (let j := a+11; 3*den j - num j 1) := by
  have h : (let j := a+11; 3*den j - num j 1) = evalPoly a [31532, 8643, 789, 24] := by
    simp [num, den, evalPoly]
    grind
  rw [h]
  exact polyPositive a 31532 ha (by decide) [8643, 789, 24] (by simp <;> omega)

#print axioms lower_numerator
#print axioms upper_numerator
#print axioms lower_step
#print axioms upper_step
#print axioms ratio_increase
#print axioms scaled_decrease
#print axioms ratio_below_three
