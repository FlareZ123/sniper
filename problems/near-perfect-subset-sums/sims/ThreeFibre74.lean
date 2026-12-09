import Std

namespace ThreeFibre74

-- Algebra behind the second centred factorial moment.
theorem variance_numerator (c : Int) :
    c*(c-1)*(c-3)+2*c*(c-2)-c*c*(c-2) = -c := by grind

-- The only possible mixed resonance after the first two moments.
def resonance (c h d : Int) := c*h*h-(c-2)*d*d

theorem resonance_pos (c h d : Int) (hc : 3 <= c) (hd : 0 < d)
    (hh : d < h) : 0 < resonance c h d := by
  have h1 : 0 < c*(h-d)*(h+d) :=
    Int.mul_pos (Int.mul_pos (by omega) (by omega)) (by omega)
  have h2 : 0 <= 2*d*d :=
    Int.mul_nonneg (Int.mul_nonneg (by decide) (by omega)) (by omega)
  have he : resonance c h d = c*(h-d)*(h+d)+2*d*d := by
    unfold resonance
    grind
  omega

theorem resonance_upper (c h d : Int) (hc : 3 <= c) (hd : 0 < d) :
    resonance c h d < c*h*h := by
  have H : 0 < (c-2)*d*d := Int.mul_pos (Int.mul_pos (by omega) hd) hd
  unfold resonance
  omega

-- Numerical rational comparisons in the large-size argument.
theorem prime_count_constant : (10 : Nat)*157*2*18 < 9*125*3*17 := by decide

theorem sqrt_constant : (3 : Nat)*3^2 > 5^2 := by decide

theorem base_ratio : (128 : Nat)*5 > 6*14*7 := by decide

-- A second, kernel-computable small finite screen. The full complement up
-- to 2^14 is checked by the separate integer Python program.
def primeb (n : Nat) : Bool :=
  decide (2 <= n) && (List.range' 2 (n-2)).all (fun d => n % d != 0)

def divs (t : Nat) : List Nat :=
  (List.range' 2 (t-1)).filter (fun h => t % h == 0)

def goodp (m d : Nat) (hs : List Nat) (p : Nat) : Bool :=
  primeb p && hs.all (fun h =>
    let c := m/h
    (c*h*h-(c-2)*d*d) % p != 0)

def checkGap (m : Nat) (hs : List Nat) (d : Nat) : Bool :=
  let lower := max (max ((m+d)/2) ((m+3)/2)) 6
  ((List.range' (lower+1) (m-lower-1)).reverse).any (goodp m d hs)

def checkM (m : Nat) : Bool :=
  let hs := divs (m/3)
  let q := hs.headD 1
  (List.range q).all (fun d => d%2==0 || checkGap m hs d)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem finite_small : (List.range 42).all (fun k => checkM (9+6*k)) = true := by decide

#print axioms variance_numerator
#print axioms resonance_pos
#print axioms resonance_upper
#print axioms prime_count_constant
#print axioms sqrt_constant
#print axioms base_ratio
#print axioms finite_small
end ThreeFibre74
