import Std

namespace SquarefreeAxis100

-- Exact arithmetic following the quadratic row identity. The quotient b is
-- one or two by 0 < k-l < 3n; no graph assumptions are hidden here.
theorem row_b_two_impossible (t sigma l : Int)
    (hc : 2*t+sigma+sigma*l = 2*t)
    (hs : sigma ≠ 0) (hl : l ≠ -1) : False := by
  have hz : sigma*(l+1)=0 := by
    simp only [Int.mul_add, Int.mul_one]
    omega
  rcases Int.mul_eq_zero.mp hz with h | h
  · exact hs h
  · exact hl (by omega)

theorem row_b_one (h e t r n : Int)
    (hs : r=t-h) (hc : 2*t-h-h*e=t)
    (hn : n=2*t-h-e) : r=h*e ∧ n=2*h*e+h-e := by
  constructor
  · omega
  · simp only [Int.mul_assoc]
    omega

theorem row_b_one_other (h e t r n : Int)
    (hs : r=t+e) (hc : 2*t+e-h*e=t)
    (hn : n=2*t+e+h) : r=h*e ∧ n=2*h*e+h-e := by
  constructor
  · omega
  · rw [Int.mul_assoc]
    omega

-- The divisibility reduction uses the exact n formula and never assumes that
-- the first-sheet Fourier coefficients inside S2 are rational integers.
theorem gap_small (h e D n : Int)
    (hd : D=h+e) (hn : n=(2*h-1)*e+h)
    (hdiv : D ∣ n*h*(h-1)) : D ∣ 2*h*h*(h-1)*(h-1) := by
  have hn' : n=(2*h-1)*D-2*h*(h-1) := by
    rw [hd,hn]
    simp only [Int.mul_add, Int.sub_mul, Int.mul_sub, Int.one_mul, Int.mul_one]
    omega
  have h1 : D ∣ ((2*h-1)*D)*h*(h-1) := by
    exact Int.dvd_mul_of_dvd_left (Int.dvd_mul_of_dvd_left (Int.dvd_mul_left (2*h-1) D))
  have hh : ((2*h-1)*D)*h*(h-1)-n*h*(h-1)=2*h*h*(h-1)*(h-1) := by
    rw [← Int.sub_mul, ← Int.sub_mul, hn']
    rw [Int.sub_sub_self]
    rw [Int.mul_assoc (2*h) (h-1) h, Int.mul_comm (h-1) h, ← Int.mul_assoc]
  rw [← hh]
  exact Int.dvd_sub h1 hdiv

-- Scaled reciprocal sieve; the analytic argument gives this integer
-- inequality with s an upper bound on the actual reciprocal sum times q.
theorem h_bound_of_scaled (h c q s : Nat) (hq : s<q)
    (hi : (h-1)*(q-s) ≤ (c-1)*q) :
    h ≤ 1 + ((c-1)*q)/(q-s) := by
  have hh : h-1 ≤ ((c-1)*q)/(q-s) :=
    (Nat.le_div_iff_mul_le (by omega : 0<q-s)).2 hi
  omega

def ps : List Nat := [3,5,7,11,13,17,19,23,29,31,37,41,43,47,53,59,61,67,71,73,79,83,89]
def scale : Nat := 1000000
def isPrimeSmall (p : Nat) : Bool := p>=2 && (List.range p).all (fun d => d<2 || p % d != 0)

def scaledS (w k : Nat) : Nat := ((ps.take w).drop k).foldl (fun s p => s+(scale+p-1)/p) 0
def choiceK (w : Nat) : Nat := if w<=12 then 1 else 2
def hBound (w : Nat) : Nat :=
  let k := choiceK w
  let s := scaledS w k
  let c := (w-k+1)*2^(k-1)
  min (2^(w-1)) (1+(c-1)*scale/(scale-s))
def minN (w : Nat) : Nat := (ps.take w).foldl (·*·) 1
def gapB (h : Nat) : Nat := 2*h*h*(h-1)*(h-1)
def numN (h D : Nat) : Nat := (2*h-1)*(D-h)+h
def upperN (w : Nat) : Nat := 4*(hBound w)^5

-- All numbers are computed by kernel reduction, not native_decide.
theorem first_odd_primes_exact :
    ((List.range 90).filter (fun p => p%2==1 && isPrimeSmall p)) = ps := by decide

theorem reciprocal_bound_all :
    (List.range 20).all (fun i => scaledS (i+3) (choiceK (i+3)) < scale) = true := by decide

theorem small_h_bounds : (List.range 4).map (fun i => hBound (i+3)) = [4,6,9,12] := by decide

theorem reciprocal_and_primorial_bound :
    (List.range 16).all (fun i =>
      let w := i+7
      scaledS w (choiceK w) < scale && upperN w < minN w) = true := by decide

theorem tail_primorial : minN 23 > 2^112 := by decide

-- Enumerate the complementary divisor b rather than D. If B=D*b and
-- minN<=n<2*h*D, then b<=2*h*B/minN. The bounds here are tiny.
theorem complementary_divisor_bound (h D B b P n : Nat)
    (hP : 0<P) (hB : B=D*b) (hn : P≤n) (hn' : n≤2*h*D) :
    b≤2*h*B/P := by
  apply (Nat.le_div_iff_mul_le hP).2
  rw [hB, ← Nat.mul_assoc]
  rw [Nat.mul_comm b P]
  exact Nat.mul_le_mul_right b (Nat.le_trans hn hn')

def candidates (w : Nat) : List (Nat × Nat × Nat) :=
  (List.range (hBound w+1)).flatMap fun h =>
    if h<2 then [] else
      let B := gapB h
      (List.range (2*h*B/minN w+1)).filterMap fun b =>
        if b==0 || B % b != 0 then none else
          let D := B/b
          let n := numN h D
          if D>h && D%2==1 && minN w≤n then some (h,D,n) else none

theorem exact_remaining_candidates :
    (List.range 4).map (fun i => candidates (i+3)) = [[],[(6,225,2415)],[],[]] := by decide

def specialS : Nat := ([5,7,23] : List Nat).foldl (fun s p => s+(scale+p-1)/p) 0

theorem special_elimination :
    3*5*7*23 = 2415 ∧ specialS < scale ∧ 1+3*scale/(scale-specialS)=5 := by decide

#print axioms row_b_two_impossible
#print axioms row_b_one
#print axioms row_b_one_other
#print axioms gap_small
#print axioms h_bound_of_scaled
#print axioms first_odd_primes_exact
#print axioms reciprocal_bound_all
#print axioms small_h_bounds
#print axioms reciprocal_and_primorial_bound
#print axioms tail_primorial
#print axioms complementary_divisor_bound
#print axioms exact_remaining_candidates
#print axioms special_elimination
end SquarefreeAxis100
