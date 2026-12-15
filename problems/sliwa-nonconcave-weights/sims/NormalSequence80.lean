import Std

/-! Exact rational certificates for the finite arithmetic in Agent 80's
    independent review and spike-penalty obstruction. The Banach-space limits,
    separation and real/complex arguments are analytic in the manuscript. -/
namespace NormalSequence80

-- A record-low step: a constant extension cannot cross the near cap.
theorem near_cap (S a d M cap : Rat)
    (ha : 0 ≤ a) (hd : d ≤ M) (h : S + a*M < cap) :
    S + a*d < cap := by
  have hmul := Rat.mul_le_mul_of_nonneg_left hd ha
  grind

-- Far cap: previous mass is at most eta of the cap and the new
-- record-slope contribution is at most (1-2 eta) of the cap.
theorem far_cap (S a d m eta cap : Rat)
    (ha : 0 ≤ a) (hd : d ≤ m) (he : 0 < eta) (hc : 0 < cap)
    (hS : S ≤ eta*cap) (hrec : a*m ≤ (1-2*eta)*cap) :
    S + a*d < cap := by
  have hm := Rat.mul_le_mul_of_nonneg_left hd ha
  have hep := Rat.mul_pos he hc
  have heq : (1-2*eta)*cap = cap - 2*(eta*cap) := by grind
  grind

-- Endpoint contact, in cross-multiplied form, avoiding division.
theorem contact (S a L N eta cap : Rat)
    (hS : 0 ≤ S) (ha : 0 ≤ a) (hL : L ≤ eta*N)
    (hrec : a*N = (1-2*eta)*cap) :
    (1-eta)*(1-2*eta)*cap ≤ S + a*(N-L) := by
  have hd : (1-eta)*N ≤ N-L := by
    have heq : (1-eta)*N = N-eta*N := by grind
    grind
  have hm := Rat.mul_le_mul_of_nonneg_left hd ha
  have heq : a*((1-eta)*N) = (1-eta)*(1-2*eta)*cap := by
    calc
      a*((1-eta)*N) = (1-eta)*(a*N) := by grind
      _ = (1-eta)*((1-2*eta)*cap) := by rw [hrec]
      _ = (1-eta)*(1-2*eta)*cap := by grind
  grind

-- The rational amplitude k/n is in [0,1] for 0 <= k <= n, n>0.
theorem ratio_unit (k n : Rat) (hk : 0 ≤ k) (hkn : k ≤ n) (hn : 0 < n) :
    0 ≤ k/n ∧ k/n ≤ 1 := by
  constructor
  · by_cases h : 0 ≤ k/n
    · exact h
    · have hlt : k/n < 0 := by grind
      have hh := (Rat.div_lt_iff hn).mp hlt
      grind
  · by_cases h : k/n ≤ 1
    · exact h
    · have hlt : 1 < k/n := by grind
      have hh := (Rat.lt_div_iff hn).mp hlt
      grind

-- Absolute value of a rational is bounded by an upper bound on both signs.
theorem abs_bound (x b : Rat) (hp : x ≤ b) (hm : -x ≤ b) : x.abs ≤ b := by
  by_cases hx : 0 ≤ x
  · rw [Rat.abs_of_nonneg hx]; exact hp
  · have hn : x ≤ 0 := by grind
    rw [Rat.abs_of_nonpos hn]; exact hm

theorem abs_ge (x : Rat) : x ≤ x.abs ∧ -x ≤ x.abs := by
  by_cases hx : 0 ≤ x
  · rw [Rat.abs_of_nonneg hx]; grind
  · have hn : x ≤ 0 := by grind
    rw [Rat.abs_of_nonpos hn]; grind

theorem abs_triangle (x y : Rat) : (x+y).abs ≤ x.abs + y.abs := by
  obtain ⟨hx1,hx2⟩ := abs_ge x
  obtain ⟨hy1,hy2⟩ := abs_ge y
  apply abs_bound <;> grind

theorem abs_scale_nonneg (k x : Rat) (hk : 0 ≤ k) : (k*x).abs = k*x.abs := by
  by_cases hx : 0 ≤ x
  · rw [Rat.abs_of_nonneg hx, Rat.abs_of_nonneg (Rat.mul_nonneg hk hx)]
  · have hn : x ≤ 0 := by grind
    have hm := Rat.mul_le_mul_of_nonneg_left hn hk
    have hz : k*x ≤ 0 := by grind
    rw [Rat.abs_of_nonpos hn, Rat.abs_of_nonpos hz]
    grind

-- A finite column of n amplitudes in [0,1] has l1 mass at most n.
-- Thus n private unit spikes suffice to charge every column's main mass.
theorem column_mass (xs : List Rat) (h : ∀ x ∈ xs, 0 ≤ x ∧ x ≤ 1) :
    xs.sum ≤ (xs.length : Rat) := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht : ∀ y ∈ xs, 0 ≤ y ∧ y ≤ 1 := by
      intro y hy
      exact h y (by simp [hy])
    have hh := ih ht
    simp only [List.sum_cons, List.length_cons, Rat.natCast_add, Rat.natCast_ofNat]
    grind

-- All-order finite triangle inequality for the row sums.
theorem sum_abs_le (xs : List Rat) : xs.sum.abs ≤ (xs.map Rat.abs).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    simp only [List.sum_cons, List.map_cons]
    have h := abs_triangle x xs.sum
    grind

-- From an escaping column with exact k-fold tail, a norm bound implies
-- the corresponding tail bound; adding a fixed finite head gives the
-- finite inequality used in the witness-free argument.
theorem amplification_bound (head tail norm k : Rat)
    (hk : 0 < k) (hcolumn : (k*tail).abs ≤ norm) :
    (head+tail).abs ≤ head.abs + norm/k := by
  have hnon : 0 ≤ k := by grind
  rw [abs_scale_nonneg k tail hnon] at hcolumn
  have htail : tail.abs ≤ norm/k := by
    by_cases h : tail.abs ≤ norm/k
    · exact h
    · have hl : norm/k < tail.abs := by grind
      have hh := (Rat.div_lt_iff hk).mp hl
      have heq : tail.abs*k = k*tail.abs := by grind
      grind
  have htri := abs_triangle head tail
  grind

-- Finite multicover necessity (arbitrary rational weights, repeated rows).
def sumOn (xs : List α) (f : α → Rat) : Rat := (xs.map f).sum

theorem sumOn_mono (xs : List α) (f g : α → Rat)
    (h : ∀ x ∈ xs, f x ≤ g x) : sumOn xs f ≤ sumOn xs g := by
  induction xs with
  | nil => simp [sumOn]
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht := ih (fun y hy => h y (by simp [hy]))
    simp only [sumOn, List.map_cons, List.sum_cons] at *
    grind

theorem sumOn_add (xs : List α) (f g : α → Rat) :
    sumOn xs (fun x => f x + g x) = sumOn xs f + sumOn xs g := by
  induction xs with
  | nil => simp [sumOn] <;> grind
  | cons x xs ih =>
    simp only [sumOn, List.map_cons, List.sum_cons] at *
    grind

theorem sumOn_scale (xs : List α) (f : α → Rat) (k : Rat) :
    sumOn xs (fun x => k*f x) = k*sumOn xs f := by
  induction xs with
  | nil => simp [sumOn]
  | cons x xs ih =>
    simp only [sumOn, List.map_cons, List.sum_cons] at *
    grind

theorem sumOn_one (xs : List α) : sumOn xs (fun _ => 1) = (xs.length : Rat) := by
  induction xs with
  | nil => simp [sumOn]
  | cons x xs ih =>
    simp only [sumOn, List.map_cons, List.sum_cons, List.length_cons,
      Rat.natCast_add, Rat.natCast_ofNat] at *
    grind

theorem sumOn_append (xs ys : List α) (f : α → Rat) :
    sumOn (xs++ys) f = sumOn xs f + sumOn ys f := by
  simp [sumOn, List.sum_append]

theorem sumOn_flatten (bs : List (List α)) (f : α → Rat) :
    sumOn bs.flatten f = sumOn bs (fun b => sumOn b f) := by
  induction bs with
  | nil => simp [sumOn]
  | cons b bs ih =>
    simp only [List.flatten_cons, sumOn_append, ih]
    rfl

theorem sumOn_swap (xs : List α) (ys : List β) (f : α → β → Rat) :
    sumOn xs (fun x => sumOn ys (f x)) =
      sumOn ys (fun y => sumOn xs (fun x => f x y)) := by
  induction xs with
  | nil =>
    induction ys with
    | nil => simp [sumOn]
    | cons y ys ih => simp [sumOn] at * <;> grind
  | cons x xs ih =>
    have hcons : ∀ y, sumOn (x::xs) (fun u => f u y) =
        f x y + sumOn xs (fun u => f u y) := by intro y; rfl
    simp only [hcons, sumOn_add]
    have lhs : sumOn (x::xs) (fun u => sumOn ys (f u)) =
        sumOn ys (f x) + sumOn xs (fun u => sumOn ys (f u)) := rfl
    rw [lhs, ih]

theorem multicover_necessary (rows : List β) (blocks : List (List α))
    (q : α → Rat) (req target : List α → Rat) (inc : β → α → Rat)
    (hq : ∀ b ∈ blocks, ∀ x ∈ b, 0 ≤ q x)
    (hr : ∀ b ∈ blocks, 0 ≤ req b)
    (hcover : ∀ b ∈ blocks, ∀ x ∈ b, req b ≤ sumOn rows (fun r => inc r x))
    (htarget : ∀ b ∈ blocks, target b ≤ sumOn b q)
    (hcap : ∀ r ∈ rows, sumOn blocks.flatten (fun x => inc r x*q x) ≤ 1) :
    sumOn blocks (fun b => req b * target b) ≤ (rows.length : Rat) := by
  have hfirst : sumOn blocks (fun b => req b * target b) ≤
      sumOn blocks (fun b => req b * sumOn b q) := by
    apply sumOn_mono
    intro b hb
    exact Rat.mul_le_mul_of_nonneg_left (htarget b hb) (hr b hb)
  have hsecond : sumOn blocks (fun b => req b * sumOn b q) ≤
      sumOn blocks (fun b => sumOn b (fun x => sumOn rows (fun r => inc r x)*q x)) := by
    apply sumOn_mono
    intro b hb
    rw [← sumOn_scale]
    apply sumOn_mono
    intro x hx
    exact Rat.mul_le_mul_of_nonneg_right (hcover b hb x hx) (hq b hb x hx)
  have hswap : sumOn blocks (fun b => sumOn b (fun x => sumOn rows (fun r => inc r x)*q x)) =
      sumOn rows (fun r => sumOn blocks.flatten (fun x => inc r x*q x)) := by
    rw [← sumOn_flatten]
    have he : ∀ x, sumOn rows (fun r => inc r x)*q x =
        sumOn rows (fun r => inc r x*q x) := by
      intro x
      rw [Rat.mul_comm, ← sumOn_scale]
      apply congrArg (sumOn rows)
      funext r
      exact Rat.mul_comm _ _
    simp only [he]
    exact sumOn_swap blocks.flatten rows (fun x r => inc r x*q x)
  have hlast : sumOn rows (fun r => sumOn blocks.flatten (fun x => inc r x*q x)) ≤
      (rows.length : Rat) := by
    rw [← sumOn_one rows]
    exact sumOn_mono rows _ _ hcap
  rw [hswap] at hsecond
  exact Rat.le_trans hfirst (Rat.le_trans hsecond hlast)

#print axioms near_cap
#print axioms far_cap
#print axioms contact
#print axioms ratio_unit
#print axioms abs_bound
#print axioms abs_ge
#print axioms abs_triangle
#print axioms abs_scale_nonneg
#print axioms column_mass
#print axioms sum_abs_le
#print axioms amplification_bound
#print axioms multicover_necessary
end NormalSequence80
