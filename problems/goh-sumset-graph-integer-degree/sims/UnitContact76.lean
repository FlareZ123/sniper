import Std

namespace UnitContact76

-- Local set-membership bridges for the terminal and gap argument.
theorem terminal_second_hole (A S : Int → Prop) (p y : Int)
    (translate : ∀ a, A a → S (a + (p-1)))
    (good : ¬ S (y + (p+1))) : ¬ A (y+2) := by
  intro h
  apply good
  have h' := translate (y+2) h
  have eq : y + 2 + (p-1) = y+(p+1) := by omega
  exact eq ▸ h'

theorem right_internal_hole (A S : Int → Prop) (q y k : Int)
    (translate : ∀ a, A a → S (a + (q+1+k)))
    (hole : ¬ S (y+q+2)) : ¬ A (y-(k-1)) := by
  intro h
  apply hole
  have h' := translate (y-(k-1)) h
  have eq : y-(k-1)+(q+1+k) = y+q+2 := by omega
  exact eq ▸ h'

theorem left_internal_hole (A S : Int → Prop) (q z k : Int)
    (translate : ∀ a, A a → S (a + (q-k)))
    (hole : ¬ S (z+q-1)) : ¬ A (z+k-1) := by
  intro h
  apply hole
  have h' := translate (z+k-1) h
  have eq : z+k-1+(q-k) = z+q-1 := by omega
  exact eq ▸ h'

theorem right_exterior_not_allowed (q k : Int) (hk : k ≥ 2)
    (b : Int) (hb : b = q+1+k-1) : q+1 < b ∧ b < q+1+k := by omega

theorem left_exterior_not_allowed (q k : Int) (hk : k ≥ 2)
    (b : Int) (hb : b = q-k+1) : q-k < b ∧ b < q := by omega

-- A gap word with positive gaps; a unit gap requires each adjacent gap ≥4.
def GoodPair (a b : Nat) : Prop := (a = 1 → 4 ≤ b) ∧ (b = 1 → 4 ≤ a)

def GoodWord : List Nat → Prop
  | [] => True
  | [a] => 0 < a
  | a :: b :: xs => 0 < a ∧ GoodPair a b ∧ GoodWord (b :: xs)

def ones : List Nat → Nat
  | [] => 0
  | a :: xs => (if a = 1 then 1 else 0) + ones xs

def large : List Nat → Nat
  | [] => 0
  | a :: xs => (if 4 ≤ a then 1 else 0) + large xs

def lastOne : List Nat → Nat
  | [] => 0
  | [a] => if a = 1 then 1 else 0
  | _ :: b :: xs => lastOne (b :: xs)

def firstOne : List Nat → Nat
  | [] => 0
  | a :: _ => if a = 1 then 1 else 0

def firstLarge : List Nat → Nat
  | [] => 0
  | a :: _ => if 4 ≤ a then 1 else 0

theorem countRight (xs : List Nat) (h : GoodWord xs) :
    ones xs + firstLarge xs ≤ large xs + lastOne xs := by
  induction xs with
  | nil => simp [ones, large, firstLarge, lastOne] <;> omega
  | cons a xs ih =>
    cases xs with
    | nil => simp [ones, large, firstLarge, lastOne] <;> omega
    | cons b ys =>
      change 0 < a ∧ GoodPair a b ∧ GoodWord (b :: ys) at h
      have H := ih h.2.2
      change ones (a :: b :: ys) + firstLarge (a :: b :: ys) ≤ large (a :: b :: ys) + lastOne (b :: ys)
      simp only [ones, large, firstLarge] at H ⊢
      by_cases ha : a = 1
      · have hb := h.2.1.1 ha
        simp [ha, hb, Nat.ne_of_gt (by omega : 1 < b)] at H ⊢
        omega
      · simp [ha] at ⊢
        omega

theorem countLeft (xs : List Nat) (h : GoodWord xs) :
    ones xs ≤ large xs + firstOne xs := by
  induction xs with
  | nil => simp [ones, large, firstOne]
  | cons a xs ih =>
    cases xs with
    | nil => simp [ones, large, firstOne]
    | cons b ys =>
      change 0 < a ∧ GoodPair a b ∧ GoodWord (b :: ys) at h
      have H := ih h.2.2
      simp only [ones, large, firstOne] at H ⊢
      by_cases hb : b = 1
      · have ha := h.2.1.2 hb
        simp [hb, ha, Nat.ne_of_gt (by omega : 1 < a)] at H ⊢
        omega
      · simp [hb] at H
        by_cases ha : a = 1 <;> simp [ha, hb] <;> omega

theorem weighted (xs : List Nat) (h : GoodWord xs) :
    2 * xs.length + 2 * large xs ≤ xs.sum + ones xs := by
  induction xs with
  | nil => simp [large, ones]
  | cons a xs ih =>
    have hp : 0 < a := by
      cases xs with
      | nil => exact h
      | cons b ys => exact h.1
    have Htail : GoodWord xs := by
      cases xs with
      | nil => trivial
      | cons b ys => exact h.2.2
    have H := ih Htail
    simp only [List.length_cons, List.sum_cons, large, ones]
    split <;> split <;> omega

theorem firstOne_bound (xs : List Nat) : firstOne xs ≤ 1 := by
  cases xs <;> simp [firstOne] <;> split <;> omega

theorem lastOne_bound (xs : List Nat) : lastOne xs ≤ 1 := by
  induction xs with
  | nil => simp [lastOne]
  | cons a xs ih =>
    cases xs with
    | nil => simp [lastOne] <;> split <;> omega
    | cons b ys => exact ih

theorem density_obstruction (xs : List Nat) (h : GoodWord xs)
    (n : 4 ≤ xs.length) (p : 0 < ones xs) : 2 * xs.length < xs.sum := by
  by_cases hh : 2 * xs.length < xs.sum
  · exact hh
  have hn : xs.sum ≤ 2 * xs.length := by omega
  have W := weighted xs h
  have L := countLeft xs h
  have R := countRight xs h
  have F := firstOne_bound xs
  have E := lastOne_bound xs
  have lk : large xs ≤ 1 := by omega
  have first : firstOne xs = 1 := by omega
  cases xs with
  | nil => simp at n
  | cons a xs =>
    cases xs with
    | nil => simp at n
    | cons b ys =>
      have ha : a = 1 := by
        simp [firstOne] at first
        exact first
      have hb : 4 ≤ b := h.2.1.1 ha
      have tailGood : GoodWord ys := by
        cases ys with
        | nil => trivial
        | cons c zs => exact h.2.2.2.2
      have tailLarge : large ys = 0 := by
        simp [large, ha, hb] at lk
        omega
      have tailOne : 0 < ones ys := by
        simp [large, ones, ha, hb, Nat.ne_of_gt (by omega : 1 < b)] at W lk hn
        omega
      have tailLeft := countLeft ys tailGood
      have tailFirstBound := firstOne_bound ys
      have tailFirst : firstOne ys = 1 := by omega
      cases ys with
      | nil => simp at n
      | cons c zs =>
        cases zs with
        | nil => simp at n
        | cons d ws =>
          have hc : c = 1 := by
            simp [firstOne] at tailFirst
            exact tailFirst
          have hd : 4 ≤ d := tailGood.2.1.1 hc
          simp [large, hc, hd] at tailLarge

#print axioms terminal_second_hole
#print axioms right_internal_hole
#print axioms left_internal_hole
#print axioms right_exterior_not_allowed
#print axioms left_exterior_not_allowed
#print axioms density_obstruction

end UnitContact76
