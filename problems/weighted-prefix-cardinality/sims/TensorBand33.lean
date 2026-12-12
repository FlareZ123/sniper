import Std

namespace TensorBand33

-- All weights are powers of two.  Tails are measured by mass, not by count.
def mass (xs : List Nat) : Nat := (xs.map (fun r => 2^r)).sum
def tailMass (xs : List Nat) (t : Nat) : Nat :=
  (xs.map (fun r => if t <= r then 2^r else 0)).sum
def tailCredit (xs : List Nat) (t : Nat) : Nat :=
  (xs.map (fun r => if t <= r then 2^(r-t) else 0)).sum

theorem tail_mass_factor (xs : List Nat) (t : Nat) :
    tailMass xs t = 2^t * tailCredit xs t := by
  induction xs with
  | nil => simp [tailMass, tailCredit]
  | cons r rs ih =>
    simp only [tailMass, tailCredit, List.map_cons, List.sum_cons] at *
    by_cases h : t <= r
    · simp only [h, ite_true]
      have hr : r = t + (r-t) := by omega
      have hp : 2^r = 2^t * 2^(r-t) := by
        calc
          2^r = 2^(t+(r-t)) := congrArg (fun n : Nat => 2^n) hr
          _ = 2^t * 2^(r-t) := Nat.pow_add 2 t (r-t)
      rw [hp, ih, Nat.mul_add]
    · simp only [h, ite_false, Nat.zero_add]
      exact ih

def credit : Nat -> Nat -> Nat
  | 0, _ => 0
  | m+1, a => credit m a + if m+1 <= a then 2^(a-(m+1)) else 0

theorem credit_exact (m a : Nat) : credit m a + 2^(a-m) = 2^a := by
  induction m with
  | zero => simp [credit]
  | succ m ih =>
    simp only [credit]
    by_cases h : m+1 <= a
    · simp only [h, ite_true]
      have he : a-m = (a-(m+1))+1 := by omega
      have hp : 2^(a-m) = 2^(a-(m+1)) * 2 := by rw [he, Nat.pow_succ]
      omega
    · simp only [h, ite_false, Nat.add_zero]
      have he : a-m = 0 := by omega
      have he' : a-(m+1) = 0 := by omega
      rw [he']
      rw [he] at ih
      exact ih

def totalCredit (m : Nat) (xs : List Nat) : Nat := (xs.map (credit m)).sum

theorem credit_step (m : Nat) (xs : List Nat) :
    totalCredit (m+1) xs = totalCredit m xs + tailCredit xs (m+1) := by
  induction xs with
  | nil => simp [totalCredit, tailCredit]
  | cons a xs ih =>
    simp only [totalCredit, tailCredit, List.map_cons, List.sum_cons] at *
    rw [credit, ih]
    omega

theorem credit_monotone (m : Nat) (xs ys : List Nat)
    (h : forall t, tailMass ys t <= tailMass xs t) :
    totalCredit m ys <= totalCredit m xs := by
  induction m with
  | zero =>
    have hz (zs : List Nat) : totalCredit 0 zs = 0 := by
      induction zs with
      | nil => rfl
      | cons a zs hi => simpa [totalCredit, credit] using hi
    rw [hz xs, hz ys]
    exact Nat.le_refl _
  | succ m ih =>
    rw [credit_step, credit_step]
    have hh := h (m+1)
    rw [tail_mass_factor, tail_mass_factor] at hh
    have hp : 0 < 2^(m+1) := Nat.pow_pos (by decide)
    have hc := Nat.le_of_mul_le_mul_left hh hp
    omega

theorem mass_credit (m : Nat) (xs : List Nat)
    (h : forall a, a ∈ xs -> a <= m) :
    mass xs = xs.length + totalCredit m xs := by
  induction xs with
  | nil => simp [mass, totalCredit]
  | cons a xs ih =>
    have ha := h a (by simp)
    have hs : forall r, r ∈ xs -> r <= m := by
      intro r hr
      exact h r (by simp [hr])
    have eq := credit_exact m a
    have hz : a-m = 0 := by omega
    rw [hz] at eq
    simp only [Nat.pow_zero] at eq
    simp only [mass, totalCredit, List.map_cons, List.sum_cons, List.length_cons] at *
    have hi := ih hs
    omega

-- Equal total mass and greater upper tails imply no more actual leaves.
theorem mass_tail_count (m : Nat) (xs ys : List Nat)
    (hx : forall a, a ∈ xs -> a <= m)
    (hy : forall a, a ∈ ys -> a <= m)
    (eq : mass xs = mass ys)
    (h : forall t, tailMass ys t <= tailMass xs t) :
    xs.length <= ys.length := by
  have h1 := mass_credit m xs hx
  have h2 := mass_credit m ys hy
  have h3 := credit_monotone m xs ys h
  omega

-- One greedy denomination after a higher denomination was not exhausted.
theorem greedy_small_remainder (t d c : Nat)
    (hd : 0 < d) (hc : 0 < c) (ht : t < 2*d) :
    t - min c (t/d) * d < d := by
  by_cases h : t < d
  · simp [Nat.div_eq_of_lt h, h]
  · have hlo : 1 <= t/d := (Nat.le_div_iff_mul_le hd).2 (by simpa using Nat.le_of_not_gt h)
    have hhi : t/d < 2 := (Nat.div_lt_iff_lt_mul hd).2 ht
    have hq : t/d = 1 := by omega
    rw [hq, Nat.min_eq_right (by omega : 1 <= c), Nat.one_mul]
    omega

-- All selected mass of ranks >= r is divisible by 2^r. If the greedy
-- remainder is below that denomination, the selected mass dominates
-- every other divisible candidate no larger than the original target.
theorem quotient_tail_dominates (t d g v : Nat)
    (_hd : 0 < d) (hg : g <= t) (hr : t-g < d)
    (gd : d ∣ g) (vd : d ∣ v) (hv : v <= t) : v <= g := by
  obtain ⟨x, hx⟩ := gd
  obtain ⟨y, hy⟩ := vd
  by_cases hn : v <= g
  · exact hn
  · have hxy : x < y := by
      by_cases hh : y <= x
      · have hm := Nat.mul_le_mul_left d hh
        omega
      · omega
    have hm := Nat.mul_le_mul_left d (show x+1 <= y by omega)
    rw [Nat.mul_add, Nat.mul_one] at hm
    omega

-- Whole-prefix assignments preserve the normalized mass and never use
-- more leaves than the virtual source units when their rank is >= A.
theorem descendant_count_le_virtual (r A b : Nat) (_h : A <= r) :
    2^b <= 3^b * 2^(r-A) := by
  have h1 : 2^b <= 3^b := Nat.pow_le_pow_left (by decide) b
  have h2 : 1 <= 2^(r-A) := Nat.one_le_pow _ _ (by decide)
  have hm := Nat.mul_le_mul_left (3^b) h2
  simp at hm
  exact Nat.le_trans h1 hm

theorem descendant_mass_divisible (r A b : Nat) (h : A <= r) :
    2^A ∣ 3^b * 2^r := by
  refine ⟨3^b * 2^(r-A), ?_⟩
  have hr : r = A+(r-A) := by omega
  have hp : 2^r = 2^A*2^(r-A) := by
    calc
      2^r = 2^(A+(r-A)) := congrArg (fun n : Nat => 2^n) hr
      _ = 2^A * 2^(r-A) := Nat.pow_add 2 A (r-A)
  rw [hp]
  ac_rfl

theorem partial_rounding_bound (d whole left right atom : Nat)
    (h : d = whole+left+right) (hl : left <= atom) (hr : right <= atom) :
    d-whole <= 2*atom := by omega

-- The integer score 3 A - 2 k changes by at most 2 per added/deleted bit.
def score (w : List Bool) : Int :=
  (w.map (fun a => if a then (1 : Int) else -2)).sum

theorem score_append (x y : List Bool) : score (x++y) = score x + score y := by
  simp [score, List.sum_append]

theorem score_bound (w : List Bool) :
    -2 * (w.length : Int) <= score w /\ score w <= 2 * (w.length : Int) := by
  induction w with
  | nil => simp [score]
  | cons a w ih =>
    cases a <;> simp [score] at * <;> omega

theorem common_middle_score (l1 l2 mid r1 r2 : List Bool) :
    score (l1++mid++r1) - score (l2++mid++r2) <=
      2 * ((l1.length+l2.length+r1.length+r2.length : Nat) : Int) := by
  have h1 := score_bound l1
  have h2 := score_bound l2
  have h3 := score_bound r1
  have h4 := score_bound r2
  simp only [score_append]
  omega

#print axioms tail_mass_factor
#print axioms credit_exact
#print axioms mass_tail_count
#print axioms greedy_small_remainder
#print axioms quotient_tail_dominates
#print axioms descendant_count_le_virtual
#print axioms descendant_mass_divisible
#print axioms partial_rounding_bound
#print axioms common_middle_score
end TensorBand33
