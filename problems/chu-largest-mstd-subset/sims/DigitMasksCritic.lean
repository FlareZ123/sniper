import Lean

/-! Scalar digit-carry checks for the four-mask fringe construction.
The analytic proof handles the all-cutoff and finite-span embedding. -/
namespace DigitMasksCritic

def step (b raw carry digit next : Nat) : Prop :=
  raw + carry = digit + b * next

theorem noCarry (b raw d next : Nat) (hb : 2 <= b)
    (hr : raw < b) (hd : d < b) (hn : next <= 1)
    (he : step b raw 0 d next) : next = 0 := by
  unfold step at he
  have hn' : next = 0 ∨ next = 1 := by omega
  rcases hn' with h | h <;> simp [h] at * <;> omega

theorem propagateZero (b raw carry d : Nat) (hr : raw < b)
    (hc : carry <= 1) (he : step b raw carry d 1) : d = 0 := by
  unfold step at he
  simp at he
  omega

theorem rawZero (b carry d next : Nat) (hb : 2 <= b)
    (hc : carry <= 1) (hd : d < b) (hn : next <= 1)
    (he : step b 0 carry d next) : d = carry ∧ next = 0 := by
  unfold step at he
  have hn' : next = 0 ∨ next = 1 := by omega
  rcases hn' with h | h <;> simp [h] at * <;> omega

-- Shared coordinate 0, missing coordinate 2. Carry into digit 2 forces digit 1 = 0.
theorem gap02 (b s1 d1 d2 c1 c2 c3 : Nat) (hb : 2 <= b)
    (hs : s1 < b) (hd2 : d2 < b)
    (hc1 : c1 <= 1) (hc2 : c2 <= 1) (hc3 : c3 <= 1)
    (h1 : step b s1 c1 d1 c2) (h2 : step b 0 c2 d2 c3) :
    d1 = 0 ∨ d2 = 0 := by
  have hh := rawZero b c2 d2 c3 hb hc2 hd2 hc3 h2
  by_cases h : c2 = 0
  · right; omega
  · have hc : c2 = 1 := by omega
    left
    exact propagateZero b s1 c1 d1 hs hc1 (hc ▸ h1)

-- Shared coordinate 1, missing coordinate 3: identical local check on digits 2 and 3.
theorem gap13 (b s2 d2 d3 c2 c3 c4 : Nat) (hb : 2 <= b)
    (hs : s2 < b) (hd3 : d3 < b)
    (hc2 : c2 <= 1) (hc3 : c3 <= 1) (hc4 : c4 <= 1)
    (h2 : step b s2 c2 d2 c3) (h3 : step b 0 c3 d3 c4) :
    d2 = 0 ∨ d3 = 0 :=
  gap02 b s2 d2 d3 c2 c3 c4 hb hs hd3 hc2 hc3 hc4 h2 h3

-- Shared coordinate 2, missing coordinate 0: no incoming carry.
theorem gap20 (b d0 c1 : Nat) (hb : 2 <= b)
    (hd0 : d0 < b) (hc1 : c1 <= 1)
    (h0 : step b 0 0 d0 c1) : d0 = 0 :=
  (rawZero b 0 d0 c1 hb (by omega) hd0 hc1 h0).1

-- Shared coordinate 3, missing coordinate 1: the earlier unshared digit cannot carry.
theorem gap31 (b s0 d0 d1 c1 c2 : Nat) (hb : 2 <= b)
    (hs0 : s0 < b) (hd0 : d0 < b) (hd1 : d1 < b)
    (hc1 : c1 <= 1) (hc2 : c2 <= 1)
    (h0 : step b s0 0 d0 c1) (h1 : step b 0 c1 d1 c2) : d1 = 0 := by
  have hc := noCarry b s0 d0 c1 hb hs0 hd0 hc1 h0
  have hh := rawZero b c1 d1 c2 hb hc1 hd1 hc2 h1
  omega

-- If the interval embedding has n >= 4h and m < h, padding 2m is strictly
-- below the two-h fringe separation, and m+m is an unchanged self representation.
theorem padBounds (m h n : Nat) (hm : 0 < m) (hh : m < h)
    (hn : 4*h <= n) : m < 2*m ∧ 2*m < 2*h ∧ 2*m < n-m := by omega

#print axioms noCarry
#print axioms propagateZero
#print axioms rawZero
#print axioms gap02
#print axioms gap13
#print axioms gap20
#print axioms gap31
#print axioms padBounds
end DigitMasksCritic
