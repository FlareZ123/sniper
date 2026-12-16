import Std

/-! Exact integer certificate of the prefix-deviation LP construction.
The LP weights are scaled by three. The probabilistic counting proof
is in the companion manuscript, not asserted as a Lean theorem here. -/

namespace PrefixDeviation
abbrev Schedule := List (Nat × Nat) -- prefix length, nonnegative weight

def pos (a t : Nat) : Nat := 3 * a - t
def neg (a t : Nat) : Nat := t - 3 * a

def P (ts : Schedule) (c : Nat → Nat) : Nat :=
  (ts.map fun (t,w) => w * (pos (c t) t)^2).sum
def N (ts : Schedule) (c : Nat → Nat) : Nat :=
  (ts.map fun (t,w) => w * (neg (c t) t)^2).sum

theorem point_pair (a b t : Nat) (h : 2*a+b ≤ t) :
    2 * pos a t ≤ neg b t := by
  unfold pos neg
  omega

theorem point_square (a b t w : Nat) (h : 2*a+b ≤ t) :
    4 * (w * (pos a t)^2) ≤ w * (neg b t)^2 := by
  have hp := point_pair a b t h
  have hsq := Nat.mul_le_mul hp hp
  have hw := Nat.mul_le_mul_left w hsq
  simp only [Nat.pow_two] at *
  have he : 4 * (w * (pos a t * pos a t)) = w * ((2 * pos a t) * (2 * pos a t)) := by
    calc
      _ = (2*2) * (w * (pos a t * pos a t)) := by rfl
      _ = _ := by ac_rfl
  rw [he]
  exact hw

theorem score_pair (ts : Schedule) (c d : Nat → Nat)
    (h : ∀ t w, (t,w) ∈ ts → 2*c t+d t ≤ t) :
    4 * P ts c ≤ N ts d := by
  induction ts with
  | nil => simp [P,N]
  | cons tw ts ih =>
    obtain ⟨t,w⟩ := tw
    have h1 := point_square (c t) (d t) t w (h t w (by simp))
    have h2 := ih (fun u v hv => h u v (by simp [hv]))
    simp only [P,N,List.map_cons,List.sum_cons] at *
    rw [Nat.mul_add]
    omega

theorem pos_mono (ts : Schedule) (c d : Nat → Nat)
    (h : ∀ t, c t ≤ d t) : P ts c ≤ P ts d := by
  induction ts with
  | nil => simp [P]
  | cons tw ts ih =>
    obtain ⟨t,w⟩ := tw
    have hl : pos (c t) t ≤ pos (d t) t := by
      unfold pos
      have := h t
      omega
    have hh := Nat.mul_le_mul_left w (Nat.mul_le_mul hl hl)
    simp only [P,List.map_cons,List.sum_cons,Nat.pow_two] at *
    omega

theorem neg_anti (ts : Schedule) (c d : Nat → Nat)
    (h : ∀ t, c t ≤ d t) : N ts d ≤ N ts c := by
  induction ts with
  | nil => simp [N]
  | cons tw ts ih =>
    obtain ⟨t,w⟩ := tw
    have hl : neg (d t) t ≤ neg (c t) t := by
      unfold neg
      have := h t
      omega
    have hh := Nat.mul_le_mul_left w (Nat.mul_le_mul hl hl)
    simp only [N,List.map_cons,List.sum_cons,Nat.pow_two] at *
    omega

theorem threshold_zero (ts : Schedule) (c : Nat → Nat)
    (h : ∀ t w, (t,w) ∈ ts → 3*c t ≤ t) : P ts c = 0 := by
  induction ts with
  | nil => simp [P]
  | cons tw ts ih =>
    obtain ⟨t,w⟩ := tw
    have hz : pos (c t) t = 0 := by
      unfold pos
      have := h t w (by simp)
      omega
    have hr := ih (fun u v hv => h u v (by simp [hv]))
    unfold P at hr ⊢
    simp [hz,hr]

def high (ts : Schedule) (K : Nat) (c : Nat → Nat) : Prop :=
  41*K ≤ 100 * P ts c ∧ 50 * N ts c ≤ 81*K

instance (ts : Schedule) (K : Nat) (c : Nat → Nat) : Decidable (high ts K c) :=
  inferInstanceAs (Decidable (_ ∧ _))

def weight (ts : Schedule) (K : Nat) (c : Nat → Nat) : Nat :=
  if high ts K c then 2 else 0

theorem weight_bound (ts : Schedule) (K : Nat) (c : Nat → Nat) :
    weight ts K c ≤ 2 := by
  unfold weight
  split <;> omega

theorem weight_shift (ts : Schedule) (K : Nat) (c d : Nat → Nat)
    (h : ∀ t, c t ≤ d t) : weight ts K c ≤ weight ts K d := by
  by_cases hc : high ts K c
  · have hp := pos_mono ts c d h
    have hn := neg_anti ts c d h
    have hd : high ts K d := by
      unfold high at *
      omega
    simp [weight,hc,hd]
  · simp [weight,hc]

theorem weight_threshold (ts : Schedule) (K : Nat) (c : Nat → Nat)
    (hK : 0 < K) (h : ∀ t w, (t,w) ∈ ts → 3*c t ≤ t) :
    weight ts K c = 0 := by
  have hz := threshold_zero ts c h
  have hn : ¬high ts K c := by
    unfold high
    omega
  simp [weight,hn]

theorem weight_pair (ts : Schedule) (K : Nat) (c d : Nat → Nat)
    (hK : 0 < K)
    (h : ∀ t w, (t,w) ∈ ts → 2*c t+d t ≤ t) :
    weight ts K c + weight ts K d ≤ 3 := by
  have hs := score_pair ts c d h
  by_cases hc : high ts K c
  · have hd : ¬high ts K d := by
      unfold high at *
      omega
    simp [weight,hc,hd]
  · have hb := weight_bound ts K d
    have hzero : weight ts K c = 0 := by simp [weight,hc]
    rw [hzero]
    omega

theorem weight_matching (ts : Schedule) (K : Nat) (a b c : Nat → Nat) :
    weight ts K a + weight ts K b + weight ts K c ≤ 6 := by
  have h1 := weight_bound ts K a
  have h2 := weight_bound ts K b
  have h3 := weight_bound ts K c
  omega

-- Rational constant checks used by the elementary probability proof:
example : 6*21*79 < 100*100 := by decide
example : 454*454 < 207*1000 := by decide
example : 453*453 ≥ 205*1000 := by decide
example : 895*895 > 800*1000 := by decide
example : 896*896 ≤ 810*1000 := by decide
example : 109 + 6 + 30 = 145 := by decide -- common denominator 3000
example : 571*9 > 5*900 := by decide

end PrefixDeviation

#print axioms PrefixDeviation.weight_shift
#print axioms PrefixDeviation.weight_threshold
#print axioms PrefixDeviation.weight_pair
#print axioms PrefixDeviation.weight_matching
