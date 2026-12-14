import Std

namespace TailDominance32

-- Histograms are listed from least to greatest dyadic denomination.
def mass : List Nat → Nat
  | [] => 0
  | a :: xs => a + 2 * mass xs

def count : List Nat → Nat
  | [] => 0
  | a :: xs => a + count xs

def tailSum : List Nat → Nat
  | [] => 0
  | _ :: xs => mass xs + tailSum xs

-- Every proper suffix of x has at least as much relative dyadic mass as y.
def Dom : List Nat → List Nat → Prop
  | [], [] => True
  | _ :: xs, _ :: ys => mass ys ≤ mass xs ∧ Dom xs ys
  | _, _ => False

-- Ignore the first k ranks; compare every proper suffix thereafter.
def Above : Nat → List Nat → List Nat → Prop
  | 0, xs, ys => Dom xs ys
  | k+1, _ :: xs, _ :: ys => Above k xs ys
  | _+1, [], [] => True
  | _+1, _, _ => False

def Bits : Nat → List Nat → Prop
  | 0, _ => True
  | _+1, [] => True
  | k+1, a :: xs => a ≤ 1 ∧ Bits k xs

def addHead (c : Nat) : List Nat → List Nat
  | [] => []
  | a :: xs => (a+c) :: xs

theorem mass_decompose (xs : List Nat) : mass xs = count xs + tailSum xs := by
  induction xs with
  | nil => rfl
  | cons a xs ih => simp only [mass, count, tailSum]; omega

theorem tailSum_mono (xs ys : List Nat) (h : Dom xs ys) : tailSum ys ≤ tailSum xs := by
  induction xs generalizing ys with
  | nil => cases ys <;> simp [Dom, tailSum] at h ⊢
  | cons a xs ih =>
    cases ys with
    | nil => simp [Dom] at h
    | cons b ys =>
      have hh : mass ys ≤ mass xs ∧ Dom xs ys := h
      have hh' := ih ys hh.2
      simp only [tailSum]
      omega

theorem count_of_dom (xs ys : List Nat) (he : mass xs = mass ys) (hd : Dom xs ys) :
    count xs ≤ count ys := by
  have h1 := mass_decompose xs
  have h2 := mass_decompose ys
  have h3 := tailSum_mono xs ys hd
  omega

theorem above_addHead (k c : Nat) (xs ys : List Nat) :
    Above k xs (addHead c ys) ↔ Above k xs ys := by
  cases k <;> cases xs <;> cases ys <;> rfl

-- This is the noninflation arithmetic: match exact mass, have at most one
-- output coin at every rank below k, and dominate source proper suffixes
-- above rank k. Then the output has no more coins than the source.
theorem count_of_cut (k : Nat) (xs ys : List Nat) (he : mass xs = mass ys)
    (hb : Bits k xs) (hd : Above k xs ys) : count xs ≤ count ys := by
  induction k generalizing xs ys with
  | zero => exact count_of_dom xs ys he hd
  | succ k ih =>
    cases xs with
    | nil => cases ys <;> simp [count, Above] at hd ⊢
    | cons a xs =>
      cases ys with
      | nil => simp [Above] at hd
      | cons b ys =>
        have ha : a ≤ 1 ∧ Bits k xs := hb
        have ht : Above k xs ys := hd
        simp only [mass] at he
        have hab : a = b % 2 := by omega
        cases ys with
        | nil =>
          cases xs with
          | nil => simp [count, mass] at he ⊢; omega
          | cons x xs =>
            -- With an empty source tail, Above k does not necessarily force
            -- equal lengths if k is large, but in fact its mismatch is false.
            cases k <;> simp [Above, Dom] at ht
        | cons b' ys =>
          let ys' := addHead (b/2) (b'::ys)
          have he' : mass xs = mass ys' := by
            dsimp [ys', addHead]
            simp only [mass] at he ⊢
            omega
          have ht' : Above k xs ys' := (above_addHead k (b/2) xs (b'::ys)).2 ht
          have hh := ih xs ys' he' ha.2 ht'
          dsimp [ys', addHead] at hh
          simp only [count] at hh ⊢
          omega

#print axioms mass_decompose
#print axioms tailSum_mono
#print axioms count_of_dom
#print axioms above_addHead
#print axioms count_of_cut

end TailDominance32
