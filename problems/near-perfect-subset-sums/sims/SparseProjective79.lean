import Std

namespace SparseProjective79

def diff (h : Nat) (f : Nat → Int) (i : Nat) : Int := f (i+h) - f i

def diffs (hs : List Nat) (f : Nat → Int) : Nat → Int :=
  match hs with
  | [] => f
  | h::ts => diff h (diffs ts f)

def killed (M : Int) (f : Nat → Int) : Prop := ∀ i, M ∣ f i

def periodic (M : Int) (h : Nat) (f : Nat → Int) : Prop := killed M (diff h f)

theorem diff_comm (a b : Nat) (f : Nat → Int) : diff a (diff b f) = diff b (diff a f) := by
  funext i
  unfold diff
  rw [show i+a+b = i+b+a by omega]
  omega

theorem diff_diffs_comm (h : Nat) (hs : List Nat) (f : Nat → Int) :
    diff h (diffs hs f) = diffs hs (diff h f) := by
  induction hs with
  | nil => rfl
  | cons a ts ih =>
    change diff h (diff a (diffs ts f)) = diff a (diffs ts (diff h f))
    rw [diff_comm h a, ih]

theorem diff_preserves_killed (M : Int) (h : Nat) (f : Nat → Int)
    (hf : killed M f) : killed M (diff h f) := by
  intro i
  exact Int.dvd_sub (hf (i+h)) (hf i)

theorem diffs_preserve_killed (M : Int) (hs : List Nat) (f : Nat → Int)
    (hf : killed M f) : killed M (diffs hs f) := by
  induction hs with
  | nil => exact hf
  | cons a ts ih => exact diff_preserves_killed M a _ ih

theorem period_factor_kills (M : Int) (h : Nat) (hs : List Nat) (f : Nat → Int)
    (hm : h ∈ hs) (hp : periodic M h f) : killed M (diffs hs f) := by
  induction hs with
  | nil => simp at hm
  | cons a ts ih =>
    rcases List.mem_cons.mp hm with ha | ht
    · subst a
      change killed M (diff h (diffs ts f))
      rw [diff_diffs_comm]
      exact diffs_preserve_killed M ts _ hp
    · exact diff_preserves_killed M a _ (ih ht)

-- A difference sequence of period h makes the h-shift difference constant modulo M.
theorem adjacent_killed_constant (M : Int) (f : Nat → Int)
    (hf : killed M (diff 1 f)) : ∀ i, M ∣ f i - f 0 := by
  intro i
  induction i with
  | zero => simp
  | succ i ih =>
    have hd := Int.dvd_add (hf i) ih
    unfold diff at hd
    rw [show f (i+1) - f i + (f i - f 0) = f (i+1) - f 0 by omega] at hd
    exact hd

theorem constant_difference_killed (M : Int) (f : Nat → Int)
    (hf : killed M (diff 1 f)) (h : Nat) : killed M (diff h f) := by
  intro i
  have ha := adjacent_killed_constant M f hf (i+h)
  have hb := adjacent_killed_constant M f hf i
  have hd := Int.dvd_sub ha hb
  unfold diff
  rw [show f (i+h) - f 0 - (f i - f 0) = f (i+h) - f i by omega] at hd
  exact hd

theorem adjacent_period_filter (M : Int) (hs : List Nat) (f : Nat → Int)
    (h : Nat) (hm : h ∈ hs) (hp : periodic M h (diff 1 f)) (shift : Nat) :
    killed M (diff shift (diffs hs f)) := by
  apply constant_difference_killed
  rw [diff_diffs_comm]
  exact period_factor_kills M h hs _ hm hp

-- The exact geometric recurrence of adjacent differences implies the period test.
theorem geometric_shift (f : Nat → Int) (hrec : ∀ i, f (i+1) = -2 * f i) :
    ∀ i h, f (i+h) = (-2 : Int)^h * f i := by
  intro i h
  induction h with
  | zero => simp
  | succ h ih =>
    rw [show i+(h+1) = (i+h)+1 by omega, hrec, ih, Int.pow_succ]
    rw [Int.mul_comm ((-2 : Int)^h) (-2), Int.mul_assoc]

theorem geometric_period (M : Int) (f : Nat → Int)
    (hrec : ∀ i, f (i+1) = -2 * f i) (h : Nat)
    (hp : M ∣ (-2 : Int)^h - 1) : periodic M h f := by
  intro i
  unfold diff
  rw [geometric_shift f hrec]
  have he : (-2 : Int)^h * f i - f i = ((-2 : Int)^h - 1) * f i := by
    rw [Int.sub_mul, Int.one_mul]
  rw [he]
  exact Int.dvd_mul_of_dvd_left hp

#print axioms diff_comm
#print axioms period_factor_kills
#print axioms adjacent_period_filter
#print axioms geometric_period

end SparseProjective79
