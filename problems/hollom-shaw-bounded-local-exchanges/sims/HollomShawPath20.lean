import Std

namespace HollomShawPath20

def bit : Bool -> Nat
  | false => 0
  | true => 1

def ones : List Bool -> Nat
  | [] => 0
  | a :: xs => bit a + ones xs

def independent : List Bool -> Prop
  | [] => True
  | [_] => True
  | a :: b :: xs => (a = false ∨ b = false) ∧ independent (b :: xs)

def outerPattern : Nat -> List Bool
  | 0 => [true]
  | n+1 => true :: false :: outerPattern n

theorem outer_head (n : Nat) : ∃ xs, outerPattern n = true :: xs := by
  cases n <;> simp [outerPattern]

theorem odd_path_bound_unique (n : Nat) (xs : List Bool)
    (hl : xs.length = 2*n+1) (hi : independent xs) :
    ones xs ≤ n+1 ∧ (ones xs = n+1 → xs = outerPattern n) := by
  induction n generalizing xs with
  | zero =>
    cases xs with
    | nil => simp at hl
    | cons a xs =>
      cases xs with
      | nil => cases a <;> simp [ones, bit, outerPattern]
      | cons b ys => simp at hl
  | succ n ih =>
    cases xs with
    | nil => simp at hl
    | cons a xs =>
      cases xs with
      | nil => simp at hl
      | cons b ys =>
        have hyl : ys.length = 2*n+1 := by simp at hl; omega
        have hyn : ys ≠ [] := by intro h; simp [h] at hyl
        cases ys with
        | nil => exact False.elim (hyn rfl)
        | cons d zs =>
          simp only [independent] at hi
          obtain ⟨hb, he⟩ := ih (d::zs) hyl hi.2.2
          have hp : bit a + bit b ≤ 1 := by
            rcases hi.1 with h|h <;> simp [h,bit] <;> cases a <;> cases b <;> decide
          constructor
          · simp only [ones] at hb ⊢; omega
          · intro h
            have hr : ones (d::zs) = n+1 := by simp only [ones] at h hb ⊢; omega
            have hh : d::zs = outerPattern n := he hr
            obtain ⟨tail, ht⟩ := outer_head n
            have hd : d = true := by rw [ht] at hh; exact (List.cons.inj hh).1
            have hf : b = false := by rcases hi.2.1 with h|h; exact h; rw [hd] at h; contradiction
            have ha : a = true := by
              cases a with
              | true => rfl
              | false => simp [ones,bit,hf] at h hr; omega
            simp [ha,hf,outerPattern,hh]

def covers : List Bool -> Prop
  | [] => True
  | [_] => True
  | a :: b :: xs => (a = true ∨ b = true) ∧ covers (b :: xs)

theorem complement_independent (xs : List Bool) (hc : covers xs) :
    independent (xs.map not) := by
  induction xs with
  | nil => trivial
  | cons a xs ih =>
    cases xs with
    | nil => trivial
    | cons b ys =>
      simp only [covers] at hc
      simp only [List.map_cons, independent]
      constructor
      · rcases hc.1 with h|h <;> simp [h]
      · exact ih hc.2

theorem ones_complement (xs : List Bool) : ones xs + ones (xs.map not) = xs.length := by
  induction xs with
  | nil => rfl
  | cons a xs ih => cases a <;> simp [ones,bit] at * <;> omega

theorem odd_path_cover_bound_unique (n : Nat) (xs : List Bool)
    (hl : xs.length = 2*n+1) (hc : covers xs) :
    n ≤ ones xs ∧ (ones xs = n → xs.map not = outerPattern n) := by
  have hm := odd_path_bound_unique n (xs.map not) (by simpa using hl) (complement_independent xs hc)
  have hs := ones_complement xs
  exact ⟨by omega, fun h => hm.2 (by omega)⟩

def both : List Bool -> Nat
  | [] => 0
  | [_] => 0
  | a :: b :: xs => bit (a && b) + both (b :: xs)

def either : List Bool -> Nat
  | [] => 0
  | [_] => 0
  | a :: b :: xs => bit (a || b) + either (b :: xs)

def runs : List Bool -> Nat
  | [] => 0
  | [a] => bit a
  | a :: b :: xs => bit (a && !b) + runs (b :: xs)

def firstBit : List Bool -> Nat
  | [] => 0
  | a :: _ => bit a

def lastBit : List Bool -> Nat
  | [] => 0
  | [a] => bit a
  | _ :: b :: xs => lastBit (b :: xs)

theorem both_runs (xs : List Bool) : both xs + runs xs = ones xs := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    cases xs with
    | nil => cases a <;> rfl
    | cons b ys =>
      cases a <;> cases b <;> simp [both,runs,ones,bit] at * <;> omega

theorem either_endpoints (xs : List Bool) :
    either xs + firstBit xs + lastBit xs = ones xs + runs xs := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    cases xs with
    | nil => cases a <;> rfl
    | cons b ys =>
      cases a <;> cases b <;> simp [either,firstBit,lastBit,ones,runs,bit] at * <;> omega

#print axioms odd_path_bound_unique
#print axioms odd_path_cover_bound_unique
#print axioms both_runs
#print axioms either_endpoints

end HollomShawPath20
