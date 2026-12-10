import Std

namespace NBCubicSharp47

-- Fundamental cuts at a tree vertex have total size d + 2a.
-- Thus an odd-degree graph vertex sees at least one odd incident cut.
theorem odd_sum_has_odd (xs : List Nat) (h : xs.sum % 2 = 1) :
    ∃ x ∈ xs, x % 2 = 1 := by
  induction xs with
  | nil => simp at h
  | cons a xs ih =>
    by_cases ha : a % 2 = 1
    · exact ⟨a, by simp, ha⟩
    · have htail : xs.sum % 2 = 1 := by simp only [List.sum_cons] at h; omega
      obtain ⟨x, hx, ho⟩ := ih htail
      exact ⟨x, by simp [hx], ho⟩

theorem odd_cut_incident (xs : List Nat) (d a : Nat)
    (h : xs.sum = d+2*a) (hd : d % 2 = 1) :
    ∃ x ∈ xs, x % 2 = 1 := by
  apply odd_sum_has_odd
  omega

-- Scalar two-star leverage bound for max degree 3, with the network
-- energy inequality supplied by two disjoint residual endpoint stars.
theorem leverage_half (w : Rat) (hw : w ≤ 1)
    (he : w ≥ w*w+(1-w)*(1-w)) : (1:Rat)/2 ≤ w := by
  by_cases h : w = 1
  · subst w; grind
  · have hp : 0 < 1-w := by grind
    have hh : (1-w)*(1-w) ≤ (1-w)*w := by grind
    have h' := Rat.le_of_mul_le_mul_left hh hp
    grind

theorem leverage_square (w : Rat) (hl : (1:Rat)/2 ≤ w) (hu : w ≤ 1) :
    w*w ≤ 3*w/2-1/2 := by
  have h := Rat.mul_nonneg (by grind : 0 ≤ w-1/2) (by grind : 0 ≤ 1-w)
  grind

-- At least half the odd vertices require a cut of size >= 3.
-- Odd-cut count o is an integer in the graph argument, but the
-- following algebra even holds for rational counts.
theorem forest_budget (s k o f : Rat)
    (hcover : s-k ≤ 2*o)
    (hcuts : f ≤ (s-1-o)/2+o/3) :
    f ≤ (s-1)/2-(s-k)/12 := by grind

theorem base_port_budget (s k z f j : Rat)
    (hlev : z ≤ (3*s+k-6)/4)
    (hforest : f ≤ (s-1)/2-(s-k)/12)
    (hid : 3*j = z+2*f) :
    j ≤ (19*s+5*k-30)/36 := by grind

def c : Rat := 395/1512
def ell : Rat := 613/1512
def affine (s k : Rat) : Rat := (c+1/3)*s+ell*(k-2)-1

theorem cap_value : 2*(19/56 : Rat)+2*(4/9 : Rat) = 395/252 := by grind

theorem tight_types : affine 1 3 = 0 ∧ affine 5 1 = 395/252 := by unfold affine c ell; grind

theorem slack_large_one (s : Rat) (hs : 11 ≤ s) :
    (19*s+5-30)/36 ≤ affine s 1-s/500 := by
  unfold affine c ell; grind

theorem slack_large_two (s : Rat) (hs : 8 ≤ s) :
    (19*s+10-30)/36 ≤ affine s 2-s/500 := by
  unfold affine c ell; grind

theorem slack_large_many (s k : Rat) (hk : 3 ≤ k) (hs : k ≤ s) :
    (19*s+5*k-30)/36 ≤ affine s k-s/500 := by
  unfold affine c ell; grind

-- The exhaustive graph checker supplies the five finite port maxima;
-- this theorem checks only their scalar margins.
theorem finite_margins :
    (113/84 : Rat) ≤ affine 4 2-4/500 ∧
    (4817/2190 : Rat) ≤ affine 6 2-6/500 ∧
    (300611/124124 : Rat) ≤ affine 7 1-7/500 ∧
    (2853437/871332 : Rat) ≤ affine 9 1-9/500 ∧
    (407/252 : Rat) ≤ affine 5 1+1/21 ∧
    (39/28 : Rat) ≤ affine 4 2+1/21 ∧
    (1/21 : Rat)+9/500 ≤ 1/10 := by unfold affine c ell; grind

-- Actual conclusion without an assumed desired inequality.
theorem global_bound (n b h j S d : Rat)
    (hs : S ≤ h-1-d)
    (hj : j ≤ (c+1/3)*n-2*ell-h-b/500+1/10) :
    S+j-n/3+2/3 ≤ c*n-b/500-d := by
  unfold c ell at *; grind

theorem bridgeless_slack (n : Rat) (hn : 0 ≤ n) :
    (19*n-30)/36-n/3+2/3 ≤ c*n-n/500 := by
  unfold c; grind

#print axioms odd_sum_has_odd
#print axioms odd_cut_incident
#print axioms leverage_half
#print axioms leverage_square
#print axioms forest_budget
#print axioms base_port_budget
#print axioms cap_value
#print axioms tight_types
#print axioms slack_large_one
#print axioms slack_large_two
#print axioms slack_large_many
#print axioms finite_margins
#print axioms global_bound
#print axioms bridgeless_slack
end NBCubicSharp47
