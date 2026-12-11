import Std

/-!
# Visibility for weighted slots

For a descending list of positive slot weights, `Visible k ws` says that
each weight has enough total mass among the remaining (hence no larger)
weights to be placed without leaving a composition of the total mass
unrealizable. The last occurrence of each repeated weight gives precisely
the usual strict-smaller-mass visibility bound.

The theorem below formalizes the constructive sufficiency direction: every
weak composition of the total mass into `k` letters is obtained by assigning
each slot to one letter.
-/

set_option autoImplicit false

namespace VisibilityFour53

def getAt : Nat -> List Nat -> Nat
  | 0, x :: _ => x
  | n + 1, _ :: xs => getAt n xs
  | _, [] => 0

def addAt : Nat -> Nat -> List Nat -> List Nat
  | _, _, [] => []
  | 0, w, x :: xs => (x + w) :: xs
  | n + 1, w, x :: xs => x :: addAt n w xs

def subAt : Nat -> Nat -> List Nat -> List Nat
  | _, _, [] => []
  | 0, w, x :: xs => (x - w) :: xs
  | n + 1, w, x :: xs => x :: subAt n w xs

theorem addAt_length (i w : Nat) (xs : List Nat) :
    (addAt i w xs).length = xs.length := by
  induction xs generalizing i with
  | nil => simp [addAt]
  | cons x xs ih =>
    cases i with
    | zero => simp [addAt]
    | succ i => simp [addAt, ih]

theorem subAt_length (i w : Nat) (xs : List Nat) :
    (subAt i w xs).length = xs.length := by
  induction xs generalizing i with
  | nil => simp [subAt]
  | cons x xs ih =>
    cases i with
    | zero => simp [subAt]
    | succ i => simp [subAt, ih]

theorem addAt_sum (i w : Nat) (xs : List Nat) (hi : i < xs.length) :
    (addAt i w xs).sum = xs.sum + w := by
  induction xs generalizing i with
  | nil => simp at hi
  | cons x xs ih =>
    cases i with
    | zero => simp [addAt]
    | succ i =>
      simp only [addAt, List.sum_cons, List.length_cons] at *
      rw [ih (by omega)]
      omega

theorem subAt_sum (i w : Nat) (xs : List Nat) (hi : i < xs.length)
    (hw : w <= getAt i xs) :
    (subAt i w xs).sum + w = xs.sum := by
  induction xs generalizing i with
  | nil => simp at hi
  | cons x xs ih =>
    cases i with
    | zero =>
      simp [subAt, getAt]
      omega
    | succ i =>
      simp only [subAt, getAt, List.sum_cons, List.length_cons] at *
      have h := ih i (by omega) (by simpa [getAt] using hw)
      omega

theorem addAt_subAt (i w : Nat) (xs : List Nat) (hi : i < xs.length)
    (hw : w <= getAt i xs) :
    addAt i w (subAt i w xs) = xs := by
  induction xs generalizing i with
  | nil => simp at hi
  | cons x xs ih =>
    cases i with
    | zero =>
      simp [addAt, subAt, getAt]
      omega
    | succ i =>
      simp only [addAt, subAt, getAt, List.length_cons] at *
      have h := ih i (by omega) (by simpa [getAt] using hw)
      simp [h]

theorem exists_index_ge (xs : List Nat) (w : Nat)
    (h : xs.sum > xs.length * (w - 1)) :
    exists i, i < xs.length and w <= getAt i xs := by
  induction xs with
  | nil => simp at h
  | cons a xs ih =>
    by_cases ha : w <= a
    · exact ⟨0, by simp, by simpa [getAt] using ha⟩
    · have ha' : a <= w - 1 := by omega
      have h' : xs.sum > xs.length * (w - 1) := by
        simp only [List.sum_cons, List.length_cons] at h
        rw [Nat.add_mul, one_mul] at h
        omega
      obtain ⟨i, hi, hw⟩ := ih h'
      exact ⟨i + 1, by simp; omega, by simpa [getAt] using hw⟩

def Visible (k : Nat) : List Nat -> Prop
  | [] => True
  | w :: ws => 0 < w and ws.sum >= (k - 1) * (w - 1) and Visible k ws

def content (k : Nat) : List Nat -> List Nat -> List Nat
  | [], _ => List.replicate k 0
  | _ :: _, [] => List.replicate k 0
  | w :: ws, i :: is => addAt i w (content k ws is)

theorem list_eq_replicate_zero (xs : List Nat) (h : xs.sum = 0) :
    xs = List.replicate xs.length 0 := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    simp only [List.sum_cons] at h
    have hx : x = 0 := by omega
    have hs : xs.sum = 0 := by omega
    simp [hx, ih hs]

theorem visible_realizable (k : Nat) (hk : 0 < k) :
    forall ws, Visible k ws ->
      forall x, x.length = k -> x.sum = ws.sum ->
        exists labels, labels.length = ws.length and
          (forall i, i ∈ labels -> i < k) and content k ws labels = x := by
  intro ws
  induction ws with
  | nil =>
    intro hvis x hxlen hxsum
    refine ⟨[], by simp, ?_, ?_⟩
    · simp
    · have hz := list_eq_replicate_zero x hxsum
      simpa [hz, hxlen, content]
  | cons w ws ih =>
    intro hvis x hxlen hxsum
    rcases hvis with ⟨hwpos, hsmall, htail⟩
    have hw : w - 1 + 1 = w :=
      Nat.sub_add_cancel (Nat.one_le_iff_ne_zero.mpr (by omega))
    have hk' : k - 1 + 1 = k :=
      Nat.sub_add_cancel (Nat.one_le_iff_ne_zero.mpr (by omega))
    have hprod : (k - 1) * (w - 1) + w = k * (w - 1) + 1 := by
      calc
        (k - 1) * (w - 1) + w = (k - 1) * (w - 1) + ((w - 1) + 1) := by rw [hw]
        _ = ((k - 1) + 1) * (w - 1) + 1 := by rw [Nat.add_mul, one_mul]; omega
        _ = k * (w - 1) + 1 := by rw [hk']
    have hsumlower : x.sum > k * (w - 1) := by
      rw [hxsum]
      have hle : k * (w - 1) + 1 <= ws.sum + w := by
        calc
          k * (w - 1) + 1 = (k - 1) * (w - 1) + w := hprod.symm
          _ <= ws.sum + w := Nat.add_le_add_right hsmall w
      omega
    obtain ⟨i, hi, hwi⟩ := exists_index_ge x w (by simpa [hxlen] using hsumlower)
    let x' := subAt i w x
    have hx'len : x'.length = k := by simp [x', subAt_length, hxlen]
    have hx'sum : x'.sum = ws.sum := by
      have h := subAt_sum i w x hi hwi
      dsimp [x'] at h
      rw [hxsum] at h
      omega
    obtain ⟨labels, hlabels, hvalid, hcontent⟩ := ih htail x' hx'len hx'sum
    refine ⟨i :: labels, by simp [hlabels], ?_, ?_⟩
    · intro a ha
      simp only [List.mem_cons] at ha
      rcases ha with rfl | ha
      · omega
      · exact hvalid a ha
    · change addAt i w (content k ws labels) = x
      rw [hcontent]
      exact addAt_subAt i w x hi hwi

#print axioms visible_realizable

end VisibilityFour53
