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

end AbelianBlocked8
