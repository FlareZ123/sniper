import Std

set_option maxHeartbeats 10000000
set_option maxRecDepth 10000
namespace SevaFinite10

def cells : List Int := [0,17,18,19,20,21,22,23,24,25,26,27,28,29,30]

def countDiff (d : Int) : Int :=
  ((cells.flatMap fun i => cells.filter fun j => i-j == d).length : Int)

def ds : List Int := (List.range 61).map (fun i : Nat => Int.ofNat i-30)
def diffTable : List Int := [1,1,1,1,1,1,1,1,1,1,1,1,1,1,0,0,0,1,2,3,4,5,6,7,8,9,10,11,12,13,15,13,12,11,10,9,8,7,6,5,4,3,2,1,0,0,0,1,1,1,1,1,1,1,1,1,1,1,1,1,1]

theorem diff_table_correct : ds.map countDiff = diffTable := by decide

-- Index as Int-to-Nat of the shifted index, to avoid sign errors.
def diffAt (d : Int) : Int := if d < -30 || d > 30 then 0 else diffTable[(d+30).toNat]!

def countBalance (c : Int) : Int := (ds.map fun d => diffAt d * diffAt (c+2*d)).sum

def c0 : List Int := [-2,-1,0,1,2]
def c1 : List Int := [45,46,47,48,49,50,51]
def d0 : List Int := [1190,1190,1207,1190,1190]
def d1 : List Int := [118,120,113,114,107,107,101]

theorem balances_zero : c0.map countBalance = d0 := by decide
theorem balances_wrap : c1.map countBalance = d1 := by decide

def coefficients : List (Int × Int) := [(0,1),(1,-2),(2,-1),(3,4),(4,-1),(5,-2),(6,1)]
def weight (j a : Int) (cs vals : List Int) : Int :=
  ((cs.zip vals).map fun (c,v) => v * ((coefficients.filter fun t => a == 48*j-c+3-t.1).map Prod.snd).sum).sum

theorem weights_zero : ([0,1,2,3,4,5].map fun a => weight 0 a c0 d0) = [-2312,1173,2346,-2363,-1190,1190] := by decide
theorem weights_wrap : ([0,1,2,3,4,5,6].map fun a => weight 1 a c1 d1) = [1,-125,128,240,-245,-116,118] := by decide

/-- Numerator 24 times the unrestricted coefficient at index t-3. -/
def qOdd (t : Int) := t^3-t
def qEven (t : Int) := t^3-4*t

/-- The unrestricted nonnegative solution count for weights 1,1,2,2 is
sumQ h (n+1), h=floor(n/2). Each j contributes (j+1)(n-2j+1). -/
def sumQ : Nat → Int → Int
  | 0, k => k
  | h+1, k => sumQ h k + (Int.ofNat h+2)*(k-2*(Int.ofNat h+1))

theorem sumQ_closed (h : Nat) (k : Int) :
  6 * sumQ h k = (Int.ofNat h+1)*(Int.ofNat h+2)*(3*k-4*Int.ofNat h) := by
  induction h with
  | zero => simp [sumQ]
            omega
  | succ h ih =>
    rw [sumQ]
    change 6 * (sumQ h k + (Int.ofNat h+2)*(k-2*(Int.ofNat h+1))) = (Int.ofNat h+2)*(Int.ofNat h+3)*(3*k-4*(Int.ofNat h+1))
    grind

theorem unrestricted_even (h : Nat) :
  24*sumQ h (2*Int.ofNat h+1) = qOdd (2*Int.ofNat h+3) := by
  have hh := sumQ_closed h (2*Int.ofNat h+1)
  unfold qOdd
  grind

theorem unrestricted_odd (h : Nat) :
  24*sumQ h (2*Int.ofNat h+2) = qEven (2*Int.ofNat h+4) := by
  have hh := sumQ_closed h (2*Int.ofNat h+2)
  unfold qEven
  grind

def q (t : Int) : Int := if t ≤ 0 then 0 else if t % 2 = 0 then qEven t else qOdd t

theorem q_small : q 0 = 0 ∧ q 1 = 0 ∧ q 2 = 0 := by decide

theorem q_of_even (t : Int) (hp : 0 < t) (he : t % 2 = 0) : q t = qEven t := by
  have hn : ¬ t ≤ 0 := by omega
  simp [q, hn, he]
theorem q_of_odd (t : Int) (hp : 0 < t) (ho : t % 2 = 1) : q t = qOdd t := by
  have hn : ¬ t ≤ 0 := by omega
  simp [q, hn, ho]

/-- Integer representatives in the construction have size less than 31m.
Their linear form has absolute value less than twice the modulus. -/
theorem winding_range (m r x1 x2 x3 x4 : Int)
  (hm : 0 < m) (hr : 0 ≤ r)
  (hx1 : 0 ≤ x1 ∧ x1 < 31*m) (hx2 : 0 ≤ x2 ∧ x2 < 31*m)
  (hx3 : 0 ≤ x3 ∧ x3 < 31*m) (hx4 : 0 ≤ x4 ∧ x4 < 31*m) :
  -(2*(48*m+r)) < x1-x2-2*x3+2*x4 ∧ x1-x2-2*x3+2*x4 < 2*(48*m+r) := by omega

theorem density_strict (m r : Int) (hm : 0 < m) (hr : 0 ≤ r) : 3*(15*m) < 48*m+r := by omega

def formulaEven (m r : Int) : Int :=
  1173*qEven m + 2346*qEven (2*m) - 2363*qEven (3*m) - 1190*qEven (4*m) + 1190*qEven (5*m) +
  2*(qOdd r -125*qOdd (m+r)+128*qOdd (2*m+r)+240*qOdd (3*m+r)-245*qOdd (4*m+r)-116*qOdd (5*m+r)+118*qOdd (6*m+r))

def formulaOdd (m r : Int) : Int :=
  1173*qOdd m + 2346*qEven (2*m) - 2363*qOdd (3*m) -1190*qEven (4*m)+1190*qOdd (5*m) +
  2*(qOdd r-125*qEven (m+r)+128*qOdd (2*m+r)+240*qEven (3*m+r)-245*qOdd (4*m+r)-116*qEven (5*m+r)+118*qOdd (6*m+r))

theorem expanded_even (m r : Int) : formulaEven m r = 2*(17052*m^3-75*m^2*r-3*m*r^2+r^3+69*m-r) := by
  unfold formulaEven qOdd qEven
  grind

theorem expanded_odd (m r : Int) : formulaOdd m r = 2*(17052*m^3-75*m^2*r-3*m*r^2+r^3+75*m+2*r) := by
  unfold formulaOdd qOdd qEven
  grind

-- Explicit positive gap, with the finite-field/combinatorial correspondence proved on paper.
theorem gap_even (m r : Int) (hm : 0 ≤ m) (hr : 0 ≤ r) (h : r ≤ m) :
  99*m^3 ≤ (17052*m^3-75*m^2*r-3*m*r^2+r^3+69*m-r)-5*(15*m)^3 := by
  have h1 : 0 ≤ m*m*(m-r) := Int.mul_nonneg (Int.mul_nonneg hm hm) (by omega)
  have h2 : 0 ≤ m*(m-r)*(m+r) := Int.mul_nonneg (Int.mul_nonneg hm (by omega)) (by omega)
  have h3 : 0 ≤ r*r*r := Int.mul_nonneg (Int.mul_nonneg hr hr) hr
  grind

theorem gap_odd (m r : Int) (hm : 0 ≤ m) (hr : 0 ≤ r) (h : r ≤ m) :
  99*m^3 ≤ (17052*m^3-75*m^2*r-3*m*r^2+r^3+75*m+2*r)-5*(15*m)^3 := by
  have h1 : 0 ≤ m*m*(m-r) := Int.mul_nonneg (Int.mul_nonneg hm hm) (by omega)
  have h2 : 0 ≤ m*(m-r)*(m+r) := Int.mul_nonneg (Int.mul_nonneg hm (by omega)) (by omega)
  have h3 : 0 ≤ r*r*r := Int.mul_nonneg (Int.mul_nonneg hr hr) hr
  grind

#print axioms diff_table_correct
#print axioms balances_zero
#print axioms balances_wrap
#print axioms weights_zero
#print axioms weights_wrap
#print axioms sumQ_closed
#print axioms unrestricted_even
#print axioms unrestricted_odd
#print axioms q_small
#print axioms q_of_even
#print axioms q_of_odd
#print axioms winding_range
#print axioms density_strict
#print axioms expanded_even
#print axioms expanded_odd
#print axioms gap_even
#print axioms gap_odd
end SevaFinite10
