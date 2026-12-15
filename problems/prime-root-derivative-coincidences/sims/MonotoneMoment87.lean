import Std

namespace MonotoneMoment87

-- The integer coefficient numerators obey F(n+1)=D(n)F(n)+G(n).
-- Positive denominators preserve signs, so the following arithmetic lemmas
-- justify certifying a whole run by its endpoints and binary-search brackets.
theorem step_positive (a f g : Int) (ha : 0 < a) (hf : 0 ≤ f) (hg : 0 < g) :
    0 < a*f+g := by
  have hm := Int.mul_nonneg (Int.le_of_lt ha) hf
  omega

theorem step_negative (a f g : Int) (ha : 0 < a) (hf : f ≤ 0) (hg : g < 0) :
    a*f+g < 0 := by
  have hm := Int.mul_nonpos_of_nonneg_of_nonpos (Int.le_of_lt ha) hf
  omega

theorem backward_negative_step (a f g : Int) (ha : 0 < a) (hg : 0 < g)
    (h : a*f+g < 0) : f < 0 := by
  by_cases hn : f < 0
  · exact hn
  · have hpos := step_positive a f g ha (by omega) hg
    omega

theorem backward_positive_step (a f g : Int) (ha : 0 < a) (hg : g < 0)
    (h : 0 < a*f+g) : 0 < f := by
  by_cases hn : 0 < f
  · exact hn
  · have hneg := step_negative a f g ha (by omega) hg
    omega

theorem forward_positive (f d g : Nat → Int) (l u : Nat)
    (rec : ∀ n, f (n+1) = d n * f n + g n)
    (hd : ∀ n, 0 < d n) (hg : ∀ n, l ≤ n → n < u → 0 < g n)
    (hl : 0 < f l) : ∀ n, l ≤ n → n ≤ u → 0 < f n := by
  intro n
  induction n with
  | zero =>
    intro hl0 _
    have he : l = 0 := by omega
    simpa [he] using hl
  | succ n ih =>
    intro hln hnu
    by_cases he : n+1 = l
    · simpa [← he] using hl
    · rw [rec n]
      exact step_positive (d n) (f n) (g n) (hd n) (Int.le_of_lt (ih (by omega) (by omega))) (hg n (by omega) (by omega))

theorem forward_negative (f d g : Nat → Int) (l u : Nat)
    (rec : ∀ n, f (n+1) = d n * f n + g n)
    (hd : ∀ n, 0 < d n) (hg : ∀ n, l ≤ n → n < u → g n < 0)
    (hl : f l < 0) : ∀ n, l ≤ n → n ≤ u → f n < 0 := by
  intro n
  induction n with
  | zero =>
    intro hl0 _
    have he : l = 0 := by omega
    simpa [he] using hl
  | succ n ih =>
    intro hln hnu
    by_cases he : n+1 = l
    · simpa [← he] using hl
    · rw [rec n]
      exact step_negative (d n) (f n) (g n) (hd n) (Int.le_of_lt (ih (by omega) (by omega))) (hg n (by omega) (by omega))

theorem backward_negative_length (f d g : Nat → Int) (l len : Nat)
    (rec : ∀ n, f (n+1) = d n * f n + g n)
    (hd : ∀ n, 0 < d n) (hg : ∀ n, l ≤ n → n < l+len → 0 < g n)
    (hu : f (l+len) < 0) : f l < 0 := by
  induction len generalizing l with
  | zero => simpa using hu
  | succ len ih =>
    have hp : f (l+1) < 0 := ih (l+1) (by
      intro n hn hnu
      exact hg n (by omega) (by omega)) (by
      have he : l+1+len = l+(len+1) := by omega
      rw [he]
      exact hu)
    rw [rec l] at hp
    exact backward_negative_step (d l) (f l) (g l) (hd l) (hg l (by omega) (by omega)) hp

theorem backward_positive_length (f d g : Nat → Int) (l len : Nat)
    (rec : ∀ n, f (n+1) = d n * f n + g n)
    (hd : ∀ n, 0 < d n) (hg : ∀ n, l ≤ n → n < l+len → g n < 0)
    (hu : 0 < f (l+len)) : 0 < f l := by
  induction len generalizing l with
  | zero => simpa using hu
  | succ len ih =>
    have hp : 0 < f (l+1) := ih (l+1) (by
      intro n hn hnu
      exact hg n (by omega) (by omega)) (by
      have he : l+1+len = l+(len+1) := by omega
      rw [he]
      exact hu)
    rw [rec l] at hp
    exact backward_positive_step (d l) (f l) (g l) (hd l) (hg l (by omega) (by omega)) hp

-- Adjacent strict opposite signs prove that the monotone block skips zero.
theorem positive_increment_crossing (f d g : Nat → Int) (l u a : Nat)
    (rec : ∀ n, f (n+1) = d n * f n + g n)
    (hd : ∀ n, 0 < d n) (hg : ∀ n, l ≤ n → n < u → 0 < g n)
    (hla : l ≤ a) (hau : a < u) (ha : f a < 0) (ha' : 0 < f (a+1)) :
    ∀ n, l ≤ n → n ≤ u → f n ≠ 0 := by
  intro n hnl hnu
  by_cases hn : n ≤ a
  · have hneg : f n < 0 := backward_negative_length f d g n (a-n) rec hd (by
      intro m hm hma
      exact hg m (by omega) (by omega)) (by
      have he : n+(a-n) = a := by omega
      simpa [he] using ha)
    omega
  · have hpos := forward_positive f d g (a+1) u rec hd (by
      intro m hm hmu
      exact hg m (by omega) hmu) ha' n (by omega) hnu
    omega

theorem negative_increment_crossing (f d g : Nat → Int) (l u a : Nat)
    (rec : ∀ n, f (n+1) = d n * f n + g n)
    (hd : ∀ n, 0 < d n) (hg : ∀ n, l ≤ n → n < u → g n < 0)
    (hla : l ≤ a) (hau : a < u) (ha : 0 < f a) (ha' : f (a+1) < 0) :
    ∀ n, l ≤ n → n ≤ u → f n ≠ 0 := by
  intro n hnl hnu
  by_cases hn : n ≤ a
  · have hpos : 0 < f n := backward_positive_length f d g n (a-n) rec hd (by
      intro m hm hma
      exact hg m (by omega) (by omega)) (by
      have he : n+(a-n) = a := by omega
      simpa [he] using ha)
    omega
  · have hneg := forward_negative f d g (a+1) u rec hd (by
      intro m hm hmu
      exact hg m (by omega) hmu) ha' n (by omega) hnu
    omega

-- The negative-binomial expansion tail has ratio <= 2/3 for x/L<=1/2,
-- order s<=6 and omitted term index m>=64. The linear part is exact.
theorem binomial_ratio_bound (s m : Nat) (hs : s ≤ 6) (hm : 64 ≤ m) :
    3*(s+m) ≤ 4*(m+1) := by omega

theorem scaled_ratio_bound (x L s m : Nat) (hx : 2*x ≤ L) (hs : s ≤ 6) (hm : 64 ≤ m) :
    3*x*(s+m) ≤ 2*L*(m+1) := by
  have h := Nat.mul_le_mul_left x (binomial_ratio_bound s m hs hm)
  have h' := Nat.mul_le_mul_right (2*(m+1)) hx
  calc
    3*x*(s+m) = x*(3*(s+m)) := by ac_rfl
    _ ≤ x*(4*(m+1)) := h
    _ = (2*x)*(2*(m+1)) := by rw [show (4 : Nat) = 2*2 by decide]; ac_rfl
    _ ≤ L*(2*(m+1)) := h'
    _ = 2*L*(m+1) := by ac_rfl

-- Finite geometric tail bound, after clearing any common denominator.
def prefixSum (a : Nat → Nat) : Nat → Nat
  | 0 => 0
  | n+1 => prefixSum a n + a n

theorem geometric_tail (a : Nat → Nat) (h : ∀ n, 3*a (n+1) ≤ 2*a n) (N : Nat) :
    prefixSum a N + 3*a N ≤ 3*a 0 := by
  induction N with
  | zero => simp [prefixSum]
  | succ N ih =>
    have hh := h N
    simp only [prefixSum]
    omega

#print axioms positive_increment_crossing
#print axioms negative_increment_crossing
#print axioms scaled_ratio_bound
#print axioms geometric_tail

end MonotoneMoment87
