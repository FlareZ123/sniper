import Std

namespace ReciprocalCoeff9

/-- Coefficient for exactly `a` first-coordinate and `b` second-coordinate
selections, one coordinate from every pair. -/
def mixCount : List (Nat × Nat) → Nat → Nat → Nat
  | [], 0, 0 => 1
  | [], _, _ => 0
  | _::_, 0, 0 => 0
  | (x,_)::xs, a+1, 0 => x * mixCount xs a 0
  | (_,y)::xs, 0, b+1 => y * mixCount xs 0 b
  | (x,y)::xs, a+1, b+1 => x * mixCount xs a (b+1) + y * mixCount xs (a+1) b

def swapPair (p : Nat × Nat) : Nat × Nat := (p.2,p.1)

theorem swap_count (xs : List (Nat × Nat)) (a b : Nat) :
    mixCount (xs.map swapPair) b a = mixCount xs a b := by
  induction xs generalizing a b with
  | nil => cases a <;> cases b <;> rfl
  | cons p xs ih =>
    obtain ⟨x,y⟩ := p
    cases a <;> cases b <;> simp [mixCount, swapPair, ih, Nat.add_comm]

/-- The ordinary elementary symmetric coefficient, computed by Pascal recurrence. -/
def elemCoeff : List Nat → Nat → Nat
  | [], 0 => 1
  | [], _+1 => 0
  | _::_, 0 => 1
  | x::xs, k+1 => elemCoeff xs (k+1) + x * elemCoeff xs k

theorem elem_zero_above (xs : List Nat) (k : Nat) (h : xs.length < k) :
    elemCoeff xs k = 0 := by
  induction xs generalizing k with
  | nil => cases k <;> simp_all [elemCoeff]
  | cons x xs ih =>
    cases k with
    | zero => simp at h
    | succ k =>
      simp only [List.length_cons] at h
      simp [elemCoeff, ih (k+1) (by omega), ih k (by omega)]

theorem elem_zero_rank (xs : List Nat) : elemCoeff xs 0 = 1 := by
  cases xs <;> rfl

theorem mix_unit_first (xs : List Nat) (a b : Nat) (h : a+b=xs.length) :
    mixCount (xs.map (fun x => (1,x))) a b = elemCoeff xs b := by
  induction xs generalizing a b with
  | nil =>
    have ha : a=0 := by simp at h; omega
    have hb : b=0 := by simp at h; omega
    subst a; subst b; rfl
  | cons x xs ih =>
    simp only [List.length_cons] at h
    cases a with
    | zero =>
      cases b with
      | zero => omega
      | succ b =>
        have hz : elemCoeff xs (b+1)=0 := elem_zero_above xs (b+1) (by omega)
        have hb : 0+b=xs.length := by omega
        simp [mixCount, elemCoeff, ih 0 b hb, hz]
    | succ a =>
      cases b with
      | zero =>
        have ha : a+0=xs.length := by omega
        simp only [List.map_cons, mixCount, Nat.one_mul]
        rw [ih a 0 ha, elem_zero_rank, elem_zero_rank]
      | succ b =>
        have ha : a+(b+1)=xs.length := by omega
        have hb : (a+1)+b=xs.length := by omega
        simp [mixCount, elemCoeff, ih a (b+1) ha, ih (a+1) b hb]

/-- Integer numerator of the inverse-root elementary coefficient: the
coefficient of T^k in the product of (x_i+T). -/
def invNumerator (xs : List Nat) (k : Nat) : Nat :=
  mixCount (xs.map (fun x => (x,1))) (xs.length-k) k

theorem complement_coefficient (xs : List Nat) (k : Nat) (h : k≤xs.length) :
    invNumerator xs k = elemCoeff xs (xs.length-k) := by
  have hw := swap_count (xs.map (fun x => (1,x))) k (xs.length-k)
  have hm : (xs.map (fun x => (1,x))).map swapPair = xs.map (fun x => (x,1)) := by
    simp [List.map_map, Function.comp_def, swapPair]
  rw [hm] at hw
  unfold invNumerator
  rw [hw]
  exact mix_unit_first xs k (xs.length-k) (by omega)

#print axioms swap_count
#print axioms elem_zero_above
#print axioms mix_unit_first
#print axioms complement_coefficient
end ReciprocalCoeff9
