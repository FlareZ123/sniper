import Std

namespace GolombCompare80

/-- A rational interval cannot lie strictly below c all the way to its
    right endpoint unless that endpoint is <= c. Used to retain the finer
    output grid in generalized-inverse comparison. -/
theorem right_endpoint (a b c : Rat) (hab : a < b)
    (h : ∀ z : Rat, a ≤ z → z < b → z < c) : b ≤ c := by
  by_cases hc : b ≤ c
  · exact hc
  · by_cases hca : c ≤ a
    · have ha := h a (by grind) hab
      grind
    · let z := (b+c)/2
      have hz1 : a ≤ z := by dsimp [z]; grind
      have hz2 : z < b := by dsimp [z]; grind
      have hz3 := h z hz1 hz2
      dsimp [z] at hz3
      grind

/-- The actual local comparison on a full constant cell of the r-grid:
    no first-inversion rounding loss, since ds <= dr. -/
theorem inverse_cell (Wr Ws gs : Rat → Rat)
    (w h dr ds y d : Rat) (drpos : 0 < dr) (fine : ds ≤ dr)
    (cell : ∀ z, w ≤ z → z < w+dr → Wr z = Wr w)
    (start : Wr w ≤ y)
    (compare : ∀ z, w-h ≤ z → z < w-h+dr → Ws z ≤ Wr (z+h)-d)
    (inverse : ∀ z, w-h ≤ z → z < w-h+dr → Ws z ≤ y-d → z < gs (y-d)+ds) :
    w-h ≤ gs (y-d) := by
  have endpoint : w-h+dr ≤ gs (y-d)+ds := by
    apply right_endpoint (w-h) (w-h+dr) (gs (y-d)+ds) (by grind)
    intro z zlo zhi
    have hc := cell (z+h) (by grind) (by grind)
    have hp := compare z zlo zhi
    rw [hc] at hp
    exact inverse z zlo zhi (by grind)
  grind

/-- Finite coupled averages are represented by a common list of samples;
    their multiplicities need not be distinct. -/
def average {α : Type} (L : List α) (f : α → Rat) : Rat :=
  (L.map f).sum / (L.length : Rat)

theorem sum_shift {α : Type} (L : List α) (f g : α → Rat) (h : Rat)
    (cmp : ∀ i ∈ L, g i - h ≤ f i) :
    (L.map g).sum ≤ (L.map f).sum + (L.length : Rat)*h := by
  induction L with
  | nil => simp; grind
  | cons a L ih =>
    have ha := cmp a (by simp)
    have ht := ih (fun i hi => cmp i (by simp [hi]))
    simp only [List.map_cons, List.sum_cons, List.length_cons, Rat.natCast_add,
      Rat.add_mul]
    grind

theorem average_shift {α : Type} (L : List α) (f g : α → Rat) (h : Rat)
    (nonempty : L ≠ []) (cmp : ∀ i ∈ L, g i - h ≤ f i) :
    average L g - h ≤ average L f := by
  have hn : 0 < (L.length : Rat) := Rat.natCast_pos.mpr (by cases L <;> simp_all)
  have hs := sum_shift L f g h cmp
  have hi : 0 ≤ (L.length : Rat)⁻¹ := Rat.le_of_lt (Rat.inv_pos.mpr hn)
  have hm := Rat.mul_le_mul_of_nonneg_left hs hi
  have hc : (L.length : Rat)⁻¹ * ((L.length : Rat) * h) = h := by
    rw [← Rat.mul_assoc, Rat.inv_mul_cancel _ (by grind), Rat.one_mul]
  rw [Rat.mul_add, hc] at hm
  unfold average
  rw [Rat.div_def, Rat.div_def, Rat.mul_comm (L.map g).sum, Rat.mul_comm (L.map f).sum]
  grind

/-- The exact r-cell value range needed to justify the first inverse's
    local domain. Here g is monotone, the test's right-endpoint is u, and
    its full backward window is covered by [u-dr,u]. -/
theorem local_range (g : Rat → Rat) (u dr x h B : Rat)
    (mono : ∀ a b, a ≤ b → g a ≤ g b)
    (top : x+h < g u) (bottom : g (u-dr) ≤ x+h)
    (window : g u ≤ g (u-dr)+B)
    (t : Rat) (tlo : u-dr ≤ t) (thi : t ≤ u) :
    x-B ≤ g t-h ∧ g t-h ≤ x+B := by
  have hl := mono (u-dr) t tlo
  have hu := mono t u thi
  grind

/-- The second inverse step, with the two different grids coupled by a
    common finite list. It proves the actual transfer inequality once the
    local first-inverse cell comparison has been established. -/
theorem second_inverse (L : List (Rat × Rat)) (nonempty : L ≠ [])
    (gr gs : Rat → Rat) (u d h eps x vs : Rat)
    (mono : ∀ a b, a ≤ b → gs a ≤ gs b)
    (couple : ∀ p ∈ L, p.2-p.1 ≤ eps)
    (first : ∀ p ∈ L, gr (u-p.1)-h ≤ gs (u-p.1-d))
    (test : x+h < average L (fun p => gr (u-p.1)))
    (start : average L (fun p => gs (vs-p.2)) ≤ x) :
    vs < u-d+eps := by
  have hh : ∀ p ∈ L, gr (u-p.1)-h ≤ gs (u-d+eps-p.2) := by
    intro p hp
    have h1 := first p hp
    have h2 := couple p hp
    have hm := mono (u-p.1-d) (u-d+eps-p.2) (by grind)
    exact Rat.le_trans h1 hm
  have av := average_shift L (fun p => gs (u-d+eps-p.2))
    (fun p => gr (u-p.1)) h nonempty hh
  by_cases hv : vs < u-d+eps
  · exact hv
  · have hb : ∀ p ∈ L, gs (u-d+eps-p.2)-0 ≤ gs (vs-p.2) := by
      intro p hp
      have hm := mono (u-d+eps-p.2) (vs-p.2) (by grind)
      grind
    have aa := average_shift L (fun p => gs (vs-p.2))
      (fun p => gs (u-d+eps-p.2)) 0 nonempty hb
    grind

/-- The coupling's one-sided shifts from the two floor errors, given the
    exact upper bound on the difference of the two reciprocal powers.
    l = r^(-k), m = s^(-k), A = r^(1-k)*U, B = s^(1-k)*U. -/
theorem coupling_bounds (a b A B l m K : Rat)
    (af : A-l ≤ a ∧ a ≤ A) (bf : B-m ≤ b ∧ b ≤ B)
    (amp : B ≤ A ∧ A-B ≤ K) (finer : m ≤ l) :
    a-b ≤ K+l ∧ b-a ≤ l := by grind

/-- Entire local two-inverse transfer, using the exact domain shrink and
    one-sided quantile coupling. The run rule supplies `startR`, `cellR`,
    and `inverseS`; no analytic limit is assumed by this declaration. -/
theorem local_two_inverse (L : List (Rat × Rat)) (nonempty : L ≠ [])
    (Wr Ws gr gs : Rat → Rat) (u d h eps x vs dr ds B lo hi : Rat)
    (drpos : 0 < dr) (fine : ds ≤ dr)
    (domain : lo ≤ x-B ∧ x+B+dr ≤ hi)
    (monoR : ∀ a b, a ≤ b → gr a ≤ gr b)
    (monoS : ∀ a b, a ≤ b → gs a ≤ gs b)
    (top : x+h < gr u) (bottom : gr (u-dr) ≤ x+h)
    (window : gr u ≤ gr (u-dr)+B)
    (shifts : ∀ p ∈ L, 0 ≤ p.1 ∧ p.1 ≤ dr ∧ p.2-p.1 ≤ eps)
    (startR : ∀ y, lo ≤ gr y-h → gr y-h+dr ≤ hi → Wr (gr y) ≤ y)
    (cellR : ∀ y z, gr y ≤ z → z < gr y+dr → Wr z = Wr (gr y))
    (compare : ∀ z, lo ≤ z → z ≤ hi → Ws z ≤ Wr (z+h)-d)
    (inverseS : ∀ z y, lo ≤ z → z ≤ hi → Ws z ≤ y → z < gs y+ds)
    (test : x+h < average L (fun p => gr (u-p.1)))
    (startS : average L (fun p => gs (vs-p.2)) ≤ x) :
    vs < u-d+eps := by
  apply second_inverse L nonempty gr gs u d h eps x vs monoS
  · intro p hp
    exact (shifts p hp).2.2
  · intro p hp
    let y := u-p.1
    have hs := shifts p hp
    have hr := local_range gr u dr x h B monoR top bottom window y (by dsimp [y]; grind) (by dsimp [y]; grind)
    have hl : lo ≤ gr y-h := by grind
    have hu : gr y-h+dr ≤ hi := by grind
    exact inverse_cell Wr Ws gs (gr y) h dr ds y d drpos fine
      (cellR y) (startR y hl hu)
      (fun z hz hzz => compare z (by grind) (by grind))
      (fun z hz hzz hle => inverseS z (y-d) (by grind) (by grind) hle)
  · exact test
  · exact startS

/-- The strict positive numerator of the final shift loss, for every r>=9. -/
theorem gap_numerator (r : Nat) (hr : 9 ≤ r) :
    9*r < r*r+6 := by
  have hh := Nat.mul_le_mul_right r hr
  omega

#print axioms right_endpoint
#print axioms inverse_cell
#print axioms sum_shift
#print axioms average_shift
#print axioms local_range
#print axioms second_inverse
#print axioms coupling_bounds
#print axioms local_two_inverse
#print axioms gap_numerator
end GolombCompare80
