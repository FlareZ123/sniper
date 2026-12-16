import Lean

/-
Symbolic integer arithmetic lemmas for the interval-variation proof of
Hou--Ozbudak--Zhou Question 3.7.  Lean 4.36.0-rc2, core library only.
This verifies the arithmetic and endpoint-saturation inequalities, not the
finite-field coefficient argument or the entire original theorem.
-/
namespace TraceIntervalArithmetic
set_option linter.unusedVariables false
set_option maxHeartbeats 5000000

def rise (a b : Int) : Int := max (b - a) 0

def v4 (a b c d : Int) : Int := rise d a + rise a b + rise b c + rise c d

def v5 (a b c d e : Int) : Int := rise e a + rise a b + rise b c + rise c d + rise d e

def v6 (a b c d e f : Int) : Int := rise f a + rise a b + rise b c + rise c d + rise d e + rise e f

-- A digit and its carry for radix 2m+1 when the input is in [0,2(2m+1)).
def digit (m x : Int) : Int := if x < 2*m+1 then x else x-(2*m+1)
def carry (m x : Int) : Int := if x < 2*m+1 then 0 else 1

theorem digit_bounds (m x : Int) (hm : 1 ≤ m) (hx : 0 ≤ x) (hx' : x < 2*(2*m+1)) :
    0 ≤ digit m x ∧ digit m x < 2*m+1 := by
  unfold digit
  omega

theorem digit_division (m x : Int) (hm : 1 ≤ m) (hx : 0 ≤ x) (hx' : x < 2*(2*m+1)) :
    x = digit m x + (2*m+1)*carry m x := by
  unfold digit carry
  split <;> simp_all <;> omega

-- Deletion and endpoint cancellation (local facts used in cyclic variation).
theorem rise_triangle (a b c : Int) : rise a c ≤ rise a b + rise b c := by
  unfold rise
  omega

theorem rise_subadditive (a b c d : Int) : rise (a+c) (b+d) ≤ rise a b + rise c d := by
  unfold rise
  omega

theorem endpoint_bound (s e : Int) (hs : 0 ≤ s) (he : 0 ≤ e) :
    max (s-e) 0 ≤ s := by omega

theorem endpoint_saturation (s e : Int) (hs : 0 ≤ s) (he : 0 ≤ e)
    (h : max (s-e) 0 = s) : s = 0 ∨ e = 0 := by omega

def startTotal : List (Int × Int) → Int
  | [] => 0
  | (s,_)::xs => s + startTotal xs

def endpointVariation : List (Int × Int) → Int
  | [] => 0
  | (s,e)::xs => max (s-e) 0 + endpointVariation xs

theorem variation_le_startTotal (xs : List (Int × Int))
    (hn : ∀ se ∈ xs, 0 ≤ se.1 ∧ 0 ≤ se.2) : endpointVariation xs ≤ startTotal xs := by
  induction xs with
  | nil => simp [endpointVariation, startTotal]
  | cons se xs ih =>
    obtain ⟨s,e⟩ := se
    have hse := hn (s,e) (by simp)
    have htail : ∀ se ∈ xs, 0 ≤ se.1 ∧ 0 ≤ se.2 := by
      intro se hm
      exact hn se (by simp [hm])
    have hi := ih htail
    have hb := endpoint_bound s e hse.1 hse.2
    simp only [endpointVariation, startTotal]
    omega

theorem variation_saturated_no_cancel (xs : List (Int × Int))
    (hn : ∀ se ∈ xs, 0 ≤ se.1 ∧ 0 ≤ se.2)
    (heq : endpointVariation xs = startTotal xs) :
    ∀ se ∈ xs, se.1 = 0 ∨ se.2 = 0 := by
  induction xs with
  | nil => simp
  | cons se xs ih =>
    obtain ⟨s,e⟩ := se
    have hse := hn (s,e) (by simp)
    have htail : ∀ se ∈ xs, 0 ≤ se.1 ∧ 0 ≤ se.2 := by
      intro se hm
      exact hn se (by simp [hm])
    have hv := variation_le_startTotal xs htail
    have hb := endpoint_bound s e hse.1 hse.2
    simp only [endpointVariation, startTotal] at heq
    have hfirst : max (s-e) 0 = s := by omega
    have hrest : endpointVariation xs = startTotal xs := by omega
    intro v hv'
    simp only [List.mem_cons] at hv'
    rcases hv' with h | h
    · subst v
      exact endpoint_saturation s e hse.1 hse.2 hfirst
    · exact ih htail hrest v h

-- Overlap witness: all three compressed low-plane cases.
theorem overlap_small (m s k : Int) (hm : 1 ≤ m) (hs : 1 ≤ s) (hs' : s < m)
    (hk : k = m ∨ k = m+1) : v5 (k+s) (s-1) (m+s+1) s s > 2*m := by
  unfold v5 rise
  omega

theorem overlap_boundary (m : Int) (hm : 1 ≤ m) :
    v5 (2*m) (m-1) 0 (m+1) m = 2*m+1 := by
  unfold v5 rise
  omega

theorem overlap_high_m (m r : Int) (hm : 1 ≤ m) (hr : 0 ≤ r) (hr' : r ≤ 2*m) :
    v5 (digit m (m+r)) r (digit m (m+r+1)) (digit m (r+1)) r > 2*m := by
  unfold v5 rise digit
  omega

theorem overlap_high_m_plus (m r : Int) (hm : 1 ≤ m) (hr : 0 ≤ r) (hr' : r ≤ 2*m) :
    v5 (digit m (m+1+r)) r (digit m (m+r+1)) (digit m (r+1)) r > 2*m := by
  unfold v5 rise digit
  omega

-- Base-q carries for overlap, where q=2S+1 and p=2m+1.
theorem overlap_first_carry (S m k s : Int) (hm : 1 ≤ m) (hS : m ≤ S)
    (hk : k = m ∨ k = m+1) (hs : 1 ≤ s) (hs' : s ≤ 2*S-1) :
    carry S (2*S-2*m+k+s) = (if 2*m+1-k ≤ s then 1 else 0) := by
  unfold carry
  omega

theorem overlap_plateau_carry (S s a : Int) (hS : 1 ≤ S) (hs : 1 ≤ s)
    (ha : a = 0 ∨ a = 1) : carry S (2*S+s+a) = 1 := by
  unfold carry
  omega

theorem overlap_last_carry (S m s : Int) (hm : 1 ≤ m) (hS : m ≤ S)
    (hs : 1 ≤ s) (hs' : s ≤ 2*S-1) :
    carry S (2*S-m+s+1) = (if m ≤ s then 1 else 0) := by
  unfold carry
  omega

theorem zero_carry (S s a : Int) (hS : 1 ≤ S) (hs : 0 ≤ s) (hs' : s ≤ 2*S-1)
    (ha : a = 0 ∨ a = 1) : carry S (s+a) = 0 := by
  unfold carry
  omega

-- For a middle-length constant witness, the repeated plateau and zero
-- entries can be compressed to these five or six positions.
theorem middle_small (m r : Int) (hm : 1 ≤ m) (hr : 0 ≤ r) (hr' : r ≤ 2*m) :
    v5 (digit m (m+r)) (digit m (2*m+r)) r (digit m (m+r+1)) r > 2*m := by
  unfold v5 rise digit
  omega

theorem middle_boundary (m : Int) (hm : 1 ≤ m) :
    v6 (2*m) (m-1) m 0 (m+1) m > 2*m := by
  unfold v6 rise
  omega

theorem middle_first_carry (S s : Int) (hS : 1 ≤ S) (hs : 1 ≤ s) (hs' : s ≤ 2*S-1) :
    carry S (S+s) = (if S < s then 1 else 0) := by
  unfold carry
  omega

theorem middle_last_carry (S s : Int) (hS : 1 ≤ S) (hs : 1 ≤ s) (hs' : s ≤ 2*S-1) :
    carry S (S+s+1) = (if S ≤ s then 1 else 0) := by
  unfold carry
  omega

-- Singleton witness, zero incoming carries.
theorem singleton_zero_carry_small_variation (m r : Int) (hm : 1 ≤ m) (hr : 0 ≤ r) (hr' : r ≤ m) :
    v5 (digit m (m+r)) r (digit m (m+r)) r r = 2*m := by
  unfold v5 rise digit
  omega

theorem singleton_zero_carry_large_variation (m r : Int) (hm : 1 ≤ m) (hr : m < r) (hr' : r ≤ 2*m) :
    v5 (digit m (m+r)) r (digit m (m+r)) r r = 2*m+2 := by
  unfold v5 rise digit
  omega

theorem singleton_reset (m r : Int) (hm : 1 ≤ m) (hr : 0 ≤ r) (hr' : r ≤ m) :
    carry m (m+r) = 0 ∧ carry m (r+1) = 0 ∧ carry m r = 0 := by
  unfold carry
  omega

theorem singleton_high (m r : Int) (hm : 1 ≤ m) (hr : m+1 ≤ r) (hr' : r ≤ 2*m-1) :
    v5 (digit m (m+r)) (digit m (r+1)) (digit m (m+r)) (digit m (r+1)) r = 2*m+4 := by
  unfold v5 rise digit
  omega

theorem singleton_high_last (m : Int) (hm : 2 ≤ m) :
    v5 (digit m (3*m)) (digit m (2*m+1)) (digit m (3*m)) (digit m (2*m+1)) (2*m) > 2*m := by
  unfold v5 rise digit
  omega

theorem singleton_ternary_first :
    carry 1 (1+2) = 1 ∧ carry 1 (2+1) = 1 ∧ carry 1 2 = 0 := by decide

theorem singleton_ternary_continuation (r : Int) (hr : 0 ≤ r) (hr' : r ≤ 2) :
    v5 (digit 1 (2+r)) (digit 1 (1+r)) (digit 1 (2+r)) (digit 1 (1+r)) r > 2 := by
  unfold v5 rise digit
  omega

-- The degree-two-length witness in all n>=5; local saturation cases.
theorem length_two_small (m r : Int) (hm : 1 ≤ m) (hr : 1 ≤ r) (hr' : r < m) :
    v4 (digit m (m+r)) (digit m (2*m+r)) (digit m (m+r+1)) r = 2*m+2 := by
  unfold v4 rise digit
  omega

theorem length_two_zero_shoulder (m : Int) (hm : 1 ≤ m) : m+(m+1)>2*m := by omega

theorem length_two_middle_neighbors (m : Int) (hm : 1 ≤ m) : m+(m-1)<2*m := by omega

theorem length_two_high_jumps (m r : Int) (hm : 1 ≤ m) (hr : m < r) (hr' : r ≤ 2*m) :
    (r-1)-(r-m-1)=m ∧ (r-m)-(r-1)=-(m-1) ∧ r-(r-m)=m ∧ (r-m-1)-r=-(m+1) ∧
    v4 (r-m-1) (r-1) (r-m) r = 2*m := by
  unfold v4 rise
  omega

-- At n=5 the only possible first plane has digit r=2m, then the carry
-- vector (1,1,1,0,0) is either preserved or an impossible plane appears.
theorem five_forced_digit (m r : Int) (h : r-m-1=m-1) : r=2*m := by omega

theorem five_first_carries (m : Int) (hm : 1 ≤ m) :
    carry m (m+2*m)=1 ∧ carry m (2*m+2*m)=1 ∧
    carry m (m+2*m+1)=1 ∧ carry m (2*m)=0 := by
  unfold carry
  omega

theorem five_low_continuation (m r : Int) (hm : 1 ≤ m) (hr : 0 ≤ r) (hr' : r < m) :
    v5 (digit m (m+r+1)) (digit m (2*m+r+1)) (digit m (m+r+1)) r r = 2*m+2 := by
  unfold v5 rise digit
  omega

theorem five_high_continuation (m r : Int) (hm : 1 ≤ m) (hr : m ≤ r) (hr' : r ≤ 2*m) :
    carry m (m+r+1)=1 ∧ carry m (2*m+r+1)=1 ∧ carry m r=0 ∧
    digit m (m+r+1)=r-m ∧ digit m (2*m+r+1)=r := by
  unfold carry digit
  omega

#print axioms digit_division
#print axioms variation_saturated_no_cancel
#print axioms overlap_high_m
#print axioms overlap_high_m_plus
#print axioms middle_small
#print axioms singleton_high
#print axioms five_high_continuation
end TraceIntervalArithmetic
