import Std

namespace ThirdBandThree131

abbrev Pt := Nat × Nat

def els (d e : Nat) : List Pt := (List.range d).flatMap fun x => (List.range e).map fun y => (x,y)

def same (d e i j : Nat) (w b t : Pt) : Bool :=
  ((i*w.1+j*b.1)%d == t.1) && ((i*w.2+j*b.2)%e == t.2)

def raw (d e p k a : Nat) (w b t : Pt) : Nat :=
  ((List.range k).filterMap fun u =>
    let i := u+1
    if i%p == a then some (((List.range (k-i+1)).filter fun j => same d e i j w b t).length)
    else none).sum

def tri (p k a : Nat) : Nat :=
  ((List.range k).filterMap fun u => if (u+1)%p == a then some (k-u) else none).sum

def corr (_d e r a : Nat) (w b t : Pt) : Int :=
  let q := if e == 1 then 3 else 9
  let E := (List.range (r+1-a)).filter fun j => same 3 (if e == 1 then 1 else 3) a j w b (t.1%3,t.2%3)
  (q*E.length : Nat) - ((r+1-a : Nat) : Int)

def Mnum (p k a : Nat) : Int :=
  9 * (tri p (k-p) a : Int) - 36 * (tri p (k-2*p) a : Int) + 84 * (tri p (k-3*p) a : Int)

def mismatch (d e p k a : Nat) (w b t : Pt) : Bool :=
  (9 * (raw d e p k a w b t : Int)) != Mnum p k a + 3*corr d e (k-3*p) a w b t

def witness (d e p k : Nat) (b t : Pt) : Bool :=
  (List.range (p-1)).any fun u => (els d e).any fun w =>
    w != (0,0) && w != b && mismatch d e p k (u+1) w b t

def finite (d e p k : Nat) (b : Pt) : Bool := (els d e).all fun t => witness d e p k b t

def checkPrime (p : Nat) : Bool :=
  [4*p-1,4*p].all fun k => finite 9 1 p k (1,0) && finite 9 1 p k (3,0) && finite 3 3 p k (1,0)

set_option maxRecDepth 20000 in
set_option maxHeartbeats 0 in
theorem finite5 : checkPrime 5 = true := by decide
set_option maxRecDepth 20000 in
set_option maxHeartbeats 0 in
theorem finite7 : checkPrime 7 = true := by decide
set_option maxRecDepth 20000 in
set_option maxHeartbeats 0 in
theorem finite11 : checkPrime 11 = true := by decide

-- The scaled bound at m=15 and b0=p-1, compared with 10p/3+4.
theorem m15_margin (p : Int) (hp : 5 ≤ p) : 6*(15*p-19) > 20*p+24 := by omega

-- Monotonicity factor in the difference between m and 15.
-- This is exactly (p-1)(m+6)-3p = (p-1)(m+3)-3.
theorem monotone_factor (p m : Int) (hp : 5 ≤ p) (hm : 15 ≤ m) :
    0 ≤ (p-1)*(m+6)-3*p := by
  have h2 : 0 ≤ (p-1)*(m+6) - (p-1)*21 := by
    rw [← Int.mul_sub]
    exact Int.mul_nonneg (by omega) (by omega)
  omega

-- If m=9 and q=9, at most one j qualifies for b0≤2.
-- Bound by 7/3 (scaled by 3) for r=p; p>=13.
theorem m9_last (p : Int) (hp : 13 ≤ p) : -3*p+26+7 < 0 := by omega
-- r=p-1: the correction is <=8/3, giving a scaled bound -3p+13+8.
theorem m9_penultimate (p : Int) (hp : 13 ≤ p) : -3*p+13+8 < 0 := by omega

#print axioms finite5
#print axioms finite7
#print axioms finite11
#print axioms m15_margin
#print axioms monotone_factor
#print axioms m9_last
#print axioms m9_penultimate
end ThirdBandThree131
