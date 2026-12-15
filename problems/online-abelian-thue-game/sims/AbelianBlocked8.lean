import Std

namespace AbelianBlocked8

variable {α : Type} [BEq α]

def segment (w : List α) (s e : Nat) : List α := (w.drop s).take (e - s)

def prefixCount (w : List α) (i : Nat) (a : α) : Int :=
  Int.ofNat ((w.take i).count a)

def intervalCount (w : List α) (s e : Nat) (a : α) : Int :=
  prefixCount w e a - prefixCount w s a

def indicator (x a : α) : Int := if x == a then 1 else 0

theorem count_segment_eq (w : List α) (s e : Nat) (a : α)
    (hs : s ≤ e) (hw : s ≤ w.length) :
    (w.take e).count a = (w.take s).count a + (segment w s e).count a := by
  have hlen : (w.take s).length = s := by simp [Nat.min_eq_left hw]
  have htake : (w.take s).take e = w.take s := by
    apply List.take_of_length_le
    omega
  calc
    (w.take e).count a = ((w.take s) ++ (w.drop s).take (e - s)).count a := by
      rw [← List.take_append_drop s w, List.take_append, htake, hlen]
      simp
    _ = (w.take s).count a + ((w.drop s).take (e - s)).count a := List.count_append

/-- If the inserted point lies in the first half, equality of the two
    Parikh vectors is exactly this unit-vector prefix equation. -/
theorem first_half_blocked (w : List α) (s m e : Nat) (x a : α) :
    intervalCount w s m a + indicator x a = intervalCount w m e a ↔
    prefixCount w e a + prefixCount w s a - 2 * prefixCount w m a = indicator x a := by
  unfold intervalCount
  omega

/-- If the inserted point lies in the second half, equality of the two
    Parikh vectors is exactly this unit-vector prefix equation. -/
theorem second_half_blocked (w : List α) (s m e : Nat) (x a : α) :
    intervalCount w s m a = intervalCount w m e a + indicator x a ↔
    2 * prefixCount w m a - prefixCount w e a - prefixCount w s a = indicator x a := by
  unfold intervalCount
  omega

theorem first_half_vector_blocked (w : List α) (s m e : Nat) (x : α) :
    (∀ a, intervalCount w s m a + indicator x a = intervalCount w m e a) ↔
    (∀ a, prefixCount w e a + prefixCount w s a - 2 * prefixCount w m a = indicator x a) := by
  constructor
  · intro h a
    exact (first_half_blocked w s m e x a).mp (h a)
  · intro h a
    exact (first_half_blocked w s m e x a).mpr (h a)

theorem second_half_vector_blocked (w : List α) (s m e : Nat) (x : α) :
    (∀ a, intervalCount w s m a = intervalCount w m e a + indicator x a) ↔
    (∀ a, 2 * prefixCount w m a - prefixCount w e a - prefixCount w s a = indicator x a) := by
  constructor
  · intro h a
    exact (second_half_blocked w s m e x a).mp (h a)
  · intro h a
    exact (second_half_blocked w s m e x a).mpr (h a)

theorem indicator_eq_one_iff [LawfulBEq α] (x a : α) : indicator x a = 1 ↔ x = a := by
  simp [indicator]

theorem indicator_eq_zero_of_ne [LawfulBEq α] (x a : α) (h : x ≠ a) : indicator x a = 0 := by
  simp [indicator, h]

theorem count_le_length (w : List α) (a : α) : w.count a ≤ w.length := by
  induction w with
  | nil => simp
  | cons x xs ih =>
      simp only [List.count_cons, List.length_cons]
      split <;> omega

theorem first_half_coeff_bounded (w : List α) (s m e : Nat) (a : α)
    (hsm : s ≤ m) (hme : m ≤ e) (hwe : e ≤ w.length) (hmax : w.length ≤ 21) :
    -21 ≤ prefixCount w e a + prefixCount w s a - 2 * prefixCount w m a ∧
    prefixCount w e a + prefixCount w s a - 2 * prefixCount w m a ≤ 21 := by
  have hseg1 := count_segment_eq w s m a hsm (Nat.le_trans hsm hwe)
  have hseg2 := count_segment_eq w m e a hme hwe
  have h1 : prefixCount w m a = prefixCount w s a + Int.ofNat ((segment w s m).count a) := by
    unfold prefixCount
    have hc := congrArg Int.ofNat hseg1
    simpa [Int.ofNat_add] using hc
  have h2 : prefixCount w e a = prefixCount w m a + Int.ofNat ((segment w m e).count a) := by
    unfold prefixCount
    have hc := congrArg Int.ofNat hseg2
    simpa [Int.ofNat_add] using hc
  have hlen1 : (segment w s m).length ≤ w.length := by simp [segment]
  have hlen2 : (segment w m e).length ≤ w.length := by simp [segment]
  have hc1 : (segment w s m).count a ≤ 21 := by
    exact Nat.le_trans (Nat.le_trans (count_le_length _ _) hlen1) hmax
  have hc2 : (segment w m e).count a ≤ 21 := by
    exact Nat.le_trans (Nat.le_trans (count_le_length _ _) hlen2) hmax
  rw [h2, h1]
  omega

theorem second_half_coeff_bounded (w : List α) (s m e : Nat) (a : α)
    (hsm : s ≤ m) (hme : m ≤ e) (hwe : e ≤ w.length) (hmax : w.length ≤ 21) :
    -21 ≤ 2 * prefixCount w m a - prefixCount w e a - prefixCount w s a ∧
    2 * prefixCount w m a - prefixCount w e a - prefixCount w s a ≤ 21 := by
  have h := first_half_coeff_bounded w s m e a hsm hme hwe hmax
  omega

end AbelianBlocked8
