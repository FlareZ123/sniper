import Std

/-! Arithmetic certificate for the exact order floor of the A=N-2 join
three-coefficient valley. The graph-to-scalar reduction, including
Heilmann--Lieb and Newton's inequalities, is proved analytically in the
companion manuscript. All integer operations below are exact. -/
namespace JoinValleyDirector

set_option maxRecDepth 100000
set_option maxHeartbeats 0
set_option warningAsError true

def pTwo (e q : Int) : Int := e*(e-1)/2-q
def sTwo (e q : Int) : Int := e+2*q
def varianceNumerator (e q : Int) : Int := 70*sTwo e q-e*e
def pThreeUpper (e q : Int) : Int := 12*pTwo e q+24*(9870-e)-1

-- A computable upper-square-root candidate. Its required inequality is
-- independently checked by finite_certificate; no opaque Nat.sqrt or
-- native_decide is used.
def bisect (n lo hi : Nat) : Nat → Nat
  | 0 => hi
  | k+1 =>
    let mid := (lo+hi)/2
    if mid*mid < n then bisect n mid hi k else bisect n lo mid k

def rootBound (e q : Int) : Nat :=
  bisect (70*varianceNumerator e q).toNat 0 4096 12

def rootUpper (e q : Int) : Int :=
  let t := varianceNumerator e q
  (e^3+3*e*t+t*(rootBound e q : Int))/4900

def excess (e q : Int) : Int := q-2*e+141

def graphUpper (e q : Int) : Int :=
  e+6*q+3*(e+13*excess e q)

def sThreeUpper (e q : Int) : Int :=
  let a := rootUpper e q
  let b := if excess e q <= 6 then min a (graphUpper e q) else a
  min b (3*pThreeUpper e q-e*pTwo e q+e*sTwo e q)

def admissible (e q : Int) : Bool :=
  decide (2*e-141 <= q ∧ 4140*e < 67*pTwo e q ∧
          2720*pTwo e q < 67*pThreeUpper e q ∧ 0 <= varianceNumerator e q)

def remainder (e q : Int) : Int :=
  let u := sThreeUpper e q
  let s := sTwo e q
  s*((e-120)*pThreeUpper e q-s*pTwo e q+e*u)-u*u

def excluded (e q : Int) : Bool :=
  !admissible e q || decide (70*varianceNumerator e q <= (rootBound e q : Int)^2 ∧
    (sThreeUpper e q < 0 ∨
    (2*sThreeUpper e q <= e*sTwo e q ∧ remainder e q <= 0)))

-- This enumerates every possible e=126..132 and q=0..489,
-- not merely a sample or a graph search.
theorem finite_certificate : ∀ i : Fin 7, ∀ j : Fin 490,
    excluded (126+i.val) j.val = true := by decide

-- The non-finite Newton bound uses only linear integer arithmetic.
theorem edge_range (e p2 p3 : Int)
    (h1 : 8400 < 67*e) (h2 : 4140*e < 67*p2)
    (h3 : 2720*p2 < 67*p3) (h4 : p3 < 12*p2+24*(9870-e)) :
    126 <= e ∧ e <= 132 := by omega

-- q is bounded by the maximum possible value of C(e,2)-p2
-- under the Newton inequality, checked for all seven edge counts.
theorem q_range_finite : ∀ i : Fin 7,
    (let e : Int := 126+i.val
     e*(e-1)/2-(4140*e/67+1) <= 489) := by decide

-- Monotonicity of the quadratic used to dominate the unknown S3.
theorem quadratic_mono (e s u z : Int)
    (hz : z <= u) (hu : 2*u <= e*s) :
    e*s*z-z*z <= e*s*u-u*u := by
  have hp : 0 <= (u-z)*(e*s-u-z) := Int.mul_nonneg (by omega) (by omega)
  grind

-- Complete scalar contradiction once the analytically justified root and
-- graph upper bounds are supplied. No graph realizability enumeration.
theorem scalar_no_valley (e q p3 z s4 : Int)
    (he : 126 <= e ∧ e <= 132) (hq : 0 <= q ∧ q <= 489)
    (ha : admissible e q = true)
    (hp3 : p3 <= pThreeUpper e q)
    (hz : 0 <= z) (hu : z <= sThreeUpper e q)
    (hcauchy : z*z <= sTwo e q*s4) (hs : 0 < sTwo e q)
    (hvalley : 0 < (e-120)*p3-sTwo e q*pTwo e q+e*z-s4) : False := by
  let i : Fin 7 := ⟨(e-126).toNat, by omega⟩
  let j : Fin 490 := ⟨q.toNat, by omega⟩
  have hei : (126 : Int)+i.val=e := by simp [i]; omega
  have hqj : (j.val : Int)=q := by simp [j]; omega
  have hc := finite_certificate i j
  rw [hei,hqj] at hc
  simp [excluded,ha] at hc
  rcases hc.2 with hneg | ⟨hmono,hrem⟩
  · omega
  have hm := quadratic_mono e (sTwo e q) (sThreeUpper e q) z hu hmono
  have hdiff : 0 <= (sTwo e q)*(e-120)*(pThreeUpper e q-p3) :=
    Int.mul_nonneg (Int.mul_nonneg (by omega) (by omega)) (by omega)
  have hpositive := Int.mul_pos hs hvalley
  unfold remainder at hrem
  grind

-- Terminal coefficient cannot rise for N >= 6: C=choose(N,2),
-- d=choose(N-2,2), t=missing edges, and p2 counts 2-matchings.
theorem terminal_nonincrease (c d t p2 : Int)
    (hp : 0 <= p2) (hd : 4 <= d)
    (h : d*(c-2*t) <= 2*p2) : 2*(c-t) <= p2+2*t := by
  by_cases hn : c-2*t <= 0
  · omega
  have hm := Int.mul_nonneg (show 0 <= d-4 by omega)
    (show 0 <= c-2*t by omega)
  grind

-- A strict descent propagates across a positive log-concave tail.
theorem descent_propagates (a b c : Int)
    (hab : b < a) (hb : 0 < b) (hlog : a*c <= b*b) : c < b := by
  by_cases hc : c < b
  · exact hc
  have hp := Int.mul_pos (show 0 < a-b by omega) hb
  have hq := Int.mul_nonneg (show 0 <= a by omega) (show 0 <= c-b by omega)
  grind

-- Exact arithmetic of the attained 282-vertex witness.
theorem order282_valley :
    (10009125 : Nat) > 30*333375 ∧
    333375 < 12*8128+24*9882 := by decide

#print axioms finite_certificate
#print axioms edge_range
#print axioms q_range_finite
#print axioms quadratic_mono
#print axioms scalar_no_valley
#print axioms terminal_nonincrease
#print axioms descent_propagates
#print axioms order282_valley
end JoinValleyDirector
