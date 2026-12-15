import CDHSlope69

/-! Rational endpoint derivative certificate for the second-order coefficient
of the first positive time zero of E_(a,2)(-t^a). The analytic derivative
identity and special-function enclosures are supplied in the manuscript. -/
namespace CDH69
set_option autoImplicit false
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def harmonic2 : Nat → Rat
  | 0 => 0
  | n+1 => harmonic2 n + 1/((n+1 : Nat)^2)

def tpVal (t : Rat) (z : Nat) : Rat := t^2/6 - harmonic2 (z-1)
def tpBox (t : Box) (z : Nat) : Box :=
  minus (mul (powB t 2) (point (1/6))) (point (harmonic2 (z-1)))

theorem tp_sound {t : Box} {v : Rat} (h0 : 0 ≤ t.lo) (h : Holds t v) (z : Nat) :
    Holds (tpBox t z) (tpVal v z) := by
  have hh := minus_sound (mul_sound (pow_sound h0 h 2) (point_sound (1/6))) (point_sound (harmonic2 (z-1)))
  unfold tpBox tpVal
  simpa [Rat.div_def] using hh

def hVal (l p : Rat) (k : Nat) : Rat := (k : Rat)*(l-psiVal p (2*k+2))
def hBox (l p : Box) (k : Nat) : Box := mul (point (k : Rat)) (minus l (psiBox p (2*k+2)))
theorem h_sound {l p : Box} {lv pv : Rat} (hl : Holds l lv) (hp : Holds p pv) (k : Nat) :
    Holds (hBox l p k) (hVal lv pv k) :=
  mul_sound (point_sound _) (minus_sound hl (psi_sound hp _))

-- Use independent rational t, log(t), psi(2); trigamma at integer z is
-- pi^2/6-H_(z-1)^(2), and here t=pi. Every box computation is outward.
def yTerm (t l p : Rat) (k : Nat) : Rat :=
  let v := (t^(2*k+1) * (1/(fact (2*k+1) : Nat))) * hVal l p k
  if k%2=0 then v else -v

def yTermB (t l p : Box) (k : Nat) : Box :=
  let v := mul (mul (powB t (2*k+1)) (point (1/(fact (2*k+1) : Nat)))) (hBox l p k)
  if k%2=0 then v else neg v

def aaTerm (t l p : Rat) (k : Nat) : Rat :=
  let h := hVal l p k
  let v := (t^(2*k+1) * (1/(fact (2*k+1) : Nat))) * (h*h - ((k : Rat)*(k : Rat))*tpVal t (2*k+2))
  if k%2=0 then v else -v

def aaTermB (t l p : Box) (k : Nat) : Box :=
  let h := hBox l p k
  let v := mul (mul (powB t (2*k+1)) (point (1/(fact (2*k+1) : Nat))))
    (minus (mul h h) (mul (point ((k : Rat)*(k : Rat))) (tpBox t (2*k+2))))
  if k%2=0 then v else neg v

def atTerm (t l p : Rat) (k : Nat) : Rat :=
  let v := (t^(2*k) * (1/(fact (2*k+1) : Nat))) * (((2*k+1 : Nat) : Rat)*hVal l p k + (k : Rat))
  if k%2=0 then v else -v

def atTermB (t l p : Box) (k : Nat) : Box :=
  let v := mul (mul (powB t (2*k)) (point (1/(fact (2*k+1) : Nat))))
    (plus (mul (point ((2*k+1 : Nat) : Rat)) (hBox l p k)) (point (k : Rat)))
  if k%2=0 then v else neg v

theorem yterm_sound {t l p : Box} {tv lv pv : Rat} (h0 : 0 ≤ t.lo) (ht : Holds t tv)
    (hl : Holds l lv) (hp : Holds p pv) (k : Nat) : Holds (yTermB t l p k) (yTerm tv lv pv k) := by
  unfold yTermB yTerm
  have h := mul_sound (mul_sound (pow_sound h0 ht (2*k+1)) (point_sound (1/(fact (2*k+1) : Nat)))) (h_sound hl hp k)
  split
  · exact h
  · exact neg_sound h

theorem aaterm_sound {t l p : Box} {tv lv pv : Rat} (h0 : 0 ≤ t.lo) (ht : Holds t tv)
    (hl : Holds l lv) (hp : Holds p pv) (k : Nat) : Holds (aaTermB t l p k) (aaTerm tv lv pv k) := by
  unfold aaTermB aaTerm
  have h := h_sound hl hp k
  have b := minus_sound (mul_sound h h) (mul_sound (point_sound ((k : Rat)*(k : Rat))) (tp_sound h0 ht (2*k+2)))
  have v := mul_sound (mul_sound (pow_sound h0 ht (2*k+1)) (point_sound (1/(fact (2*k+1) : Nat)))) b
  split
  · exact v
  · exact neg_sound v

theorem atterm_sound {t l p : Box} {tv lv pv : Rat} (h0 : 0 ≤ t.lo) (ht : Holds t tv)
    (hl : Holds l lv) (hp : Holds p pv) (k : Nat) : Holds (atTermB t l p k) (atTerm tv lv pv k) := by
  unfold atTermB atTerm
  have b := plus_sound (mul_sound (point_sound ((2*k+1 : Nat) : Rat)) (h_sound hl hp k)) (point_sound (k : Rat))
  have v := mul_sound (mul_sound (pow_sound h0 ht (2*k)) (point_sound (1/(fact (2*k+1) : Nat)))) b
  split
  · exact v
  · exact neg_sound v

def sumR (f : Nat → Rat) : Nat → Rat
  | 0 => 0
  | n+1 => sumR f n + f n

def sumBox (f : Nat → Box) : Nat → Box
  | 0 => point 0
  | n+1 => plus (sumBox f n) (f n)

theorem sumBox_sound (f : Nat → Box) (g : Nat → Rat) (h : ∀ k, Holds (f k) (g k)) (n : Nat) :
    Holds (sumBox f n) (sumR g n) := by
  induction n with
  | zero => exact point_sound 0
  | succ n ih => exact plus_sound ih (h n)

-- Bound the common absolute derivative tail from degree K=20 onward.
-- The analytic ratio argument uses k>=20, t=pi<22/7 and |H|<=5k^2,
-- giving the majorant 26*k^4 times the scaled Mittag-Leffler term.
theorem quad_ratio : (21/20 : Rat)^4*(22/7)^2/(42*43) < 1/2 := by decide +kernel
theorem quad_tail : (52*20^4 : Rat)*(22/7)^41/(fact 41 : Nat) < 1/10^20 := by decide +kernel

def cyBox : Box := neg (plus (sumBox (yTermB T2 L2 P2) 20) rem)
def aaBox : Box := plus (sumBox (aaTermB T2 L2 P2) 20) rem
def atBox : Box := plus (sumBox (atTermB T2 L2 P2) 20) rem
-- sigma=-1 at pi; d=Y_aa/2-c*Y_at.
def quadraticBox : Box := minus (mul (point (1/2)) aaBox) (mul cyBox atBox)

theorem quadratic_lo : 2291122102369329/10^15 < quadraticBox.lo := by decide +kernel
theorem quadratic_hi : quadraticBox.hi < 2291122102369330/10^15 := by decide +kernel

theorem quadratic_enclosure (t l p r1 r2 r3 : Rat)
    (ht : Holds T2 t) (hl : Holds L2 l) (hp : Holds P2 p)
    (hr1 : Holds rem r1) (hr2 : Holds rem r2) (hr3 : Holds rem r3) :
    let c := -(sumR (yTerm t l p) 20+r1)
    let d := (1/2 : Rat)*(sumR (aaTerm t l p) 20+r2) - c*(sumR (atTerm t l p) 20+r3)
    2291122102369329/10^15 < d ∧ d < 2291122102369330/10^15 := by
  dsimp
  have h0 : 0 ≤ T2.lo := by decide +kernel
  have hc : Holds cyBox (-(sumR (yTerm t l p) 20+r1)) :=
    neg_sound (plus_sound (sumBox_sound _ _ (yterm_sound h0 ht hl hp) 20) hr1)
  have ha : Holds aaBox (sumR (aaTerm t l p) 20+r2) :=
    plus_sound (sumBox_sound _ _ (aaterm_sound h0 ht hl hp) 20) hr2
  have hb : Holds atBox (sumR (atTerm t l p) 20+r3) :=
    plus_sound (sumBox_sound _ _ (atterm_sound h0 ht hl hp) 20) hr3
  have hd := minus_sound (mul_sound (point_sound (1/2)) ha) (mul_sound hc hb)
  exact ⟨lt_le quadratic_lo hd.1, le_lt hd.2 quadratic_hi⟩

#print axioms quad_ratio
#print axioms quad_tail
#print axioms quadratic_enclosure
end CDH69
