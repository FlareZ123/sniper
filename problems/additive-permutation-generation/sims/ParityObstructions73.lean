import Lean

namespace ParityObstructions73

-- Odd t: delete small even labels, or all multiples of 4.
def retainSmallEven (t x : Int) : Prop := x % 2 = 1 ∨ x <= -t-1 ∨ t+1 <= x

def retainNonFour (x : Int) : Prop := x % 4 ≠ 0

def parityValue (x : Int) : Int := if x % 2 = 0 then -2 else 1

theorem no_small_even_triple (t a b c : Int)
    (ht : 1 <= t)
    (ha : -2*t-1 <= a ∧ a <= 2*t+1)
    (hb : -2*t-1 <= b ∧ b <= 2*t+1)
    (hc : -2*t-1 <= c ∧ c <= 2*t+1)
    (hra : retainSmallEven t a) (hrb : retainSmallEven t b)
    (hrc : retainSmallEven t c) (hs : a+b+c = 0) :
    ¬ (a%2=0 ∧ b%2=0 ∧ c%2=0) := by
  unfold retainSmallEven at *
  omega

theorem no_nonfour_even_triple (a b c : Int)
    (ha : retainNonFour a) (hb : retainNonFour b)
    (hc : retainNonFour c) (hs : a+b+c=0) :
    ¬ (a%2=0 ∧ b%2=0 ∧ c%2=0) := by
  unfold retainNonFour at *
  omega

theorem parity_equation (a b c : Int) (hs : a+b+c=0)
    (hn : ¬ (a%2=0 ∧ b%2=0 ∧ c%2=0)) :
    parityValue a + parityValue b + parityValue c = 0 := by
  unfold parityValue
  split <;> split <;> split <;> omega

theorem small_even_equation (t a b c : Int)
    (ht : 1 <= t)
    (ha : -2*t-1 <= a ∧ a <= 2*t+1)
    (hb : -2*t-1 <= b ∧ b <= 2*t+1)
    (hc : -2*t-1 <= c ∧ c <= 2*t+1)
    (hra : retainSmallEven t a) (hrb : retainSmallEven t b)
    (hrc : retainSmallEven t c) (hs : a+b+c = 0) :
    parityValue a + parityValue b + parityValue c = 0 :=
  parity_equation a b c hs (no_small_even_triple t a b c ht ha hb hc hra hrb hrc hs)

theorem nonfour_equation (a b c : Int)
    (ha : retainNonFour a) (hb : retainNonFour b)
    (hc : retainNonFour c) (hs : a+b+c=0) :
    parityValue a + parityValue b + parityValue c = 0 :=
  parity_equation a b c hs (no_nonfour_even_triple a b c ha hb hc hs)

theorem small_even_hole_indices (k x : Int) (hk : 0 <= k) :
    ¬ retainSmallEven (2*k+1) x ↔ ∃ j : Int, -k <= j ∧ j <= k ∧ x=2*j := by
  unfold retainSmallEven
  constructor
  · intro h
    exact ⟨x/2, by omega⟩
  · intro h
    obtain ⟨j,hj,hj',hx⟩ := h
    omega

theorem nonfour_hole_indices (k x : Int) (hk : 0 <= k)
    (hx : -4*k-3 <= x ∧ x <= 4*k+3) :
    ¬ retainNonFour x ↔ ∃ j : Int, -k <= j ∧ j <= k ∧ x=4*j := by
  unfold retainNonFour
  constructor
  · intro h
    exact ⟨x/4, by omega⟩
  · intro h
    obtain ⟨j,hj,hj',hx'⟩ := h
    omega

theorem parity_nonaffine (m alpha w : Int) (hm : m%2=0)
    (ha : parityValue (-1) = alpha-w)
    (hb : parityValue 1 = alpha+w)
    (hc : parityValue m = alpha+m*w) : False := by
  simp [parityValue] at ha hb
  have hw : w=0 := by omega
  simp [parityValue,hm,hw] at hc
  omega

theorem small_even_anchor_retained (t : Int) (ht : 1 <= t) (htodd : t%2=1) :
    retainSmallEven t (-1) ∧ retainSmallEven t 1 ∧ retainSmallEven t (t+1) ∧ (t+1)%2=0 := by
  unfold retainSmallEven
  omega

theorem nonfour_anchor_retained : retainNonFour (-1) ∧ retainNonFour 1 ∧ retainNonFour 2 := by unfold retainNonFour; decide

#print axioms no_small_even_triple
#print axioms no_nonfour_even_triple
#print axioms parity_equation
#print axioms small_even_equation
#print axioms nonfour_equation
#print axioms small_even_hole_indices
#print axioms nonfour_hole_indices
#print axioms parity_nonaffine
#print axioms small_even_anchor_retained
#print axioms nonfour_anchor_retained
end ParityObstructions73
