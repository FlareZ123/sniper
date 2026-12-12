import Std

/- Finite prefix identities underlying a partition of an unconditional series. -/
def psum (xs : List (Int × Nat)) (p : Nat → Bool) : Int :=
  (xs.map (fun x => if p x.2 then x.1 else 0)).sum

theorem complement_sum (xs : List (Int × Nat)) (p : Nat → Bool) :
    psum xs p + psum xs (fun c => !p c) = (xs.map Prod.fst).sum := by
  induction xs with
  | nil => simp [psum]
  | cons x xs ih =>
    rcases x with ⟨v,c⟩
    cases h : p c <;> simp [psum,h] at ih ⊢ <;> omega

theorem omitted_block (xs : List (Int × Nat)) (c : Nat)
    (h : ∀ x ∈ xs, x.2 = c) : psum xs (fun k => k != c) = 0 := by
  induction xs with
  | nil => simp [psum]
  | cons x xs ih =>
    have hx : x.2 = c := h x (by simp)
    have ht : ∀ y ∈ xs, y.2 = c := fun y hy => h y (by simp [hy])
    have hi := ih ht
    simp [psum, hx] at hi ⊢
    exact hi

theorem psum_append (xs ys : List (Int × Nat)) (p : Nat → Bool) :
    psum (xs ++ ys) p = psum xs p + psum ys p := by
  simp [psum, List.sum_append]

def masks : Nat → List (List Bool)
  | 0 => [[]]
  | n+1 => (masks n).map (false :: ·) ++ (masks n).map (true :: ·)

theorem masks_card (n : Nat) : (masks n).length = 2^n := by
  induction n with
  | zero => rfl
  | succ n ih => simp [masks, ih, Nat.pow_succ]; omega

theorem masks_complete (xs : List Bool) : xs ∈ masks xs.length := by
  induction xs with
  | nil => simp [masks]
  | cons x xs ih => cases x <;> simp [masks, ih]

def productMasks (n k : Nat) : List (List (List Bool)) :=
  match k with
  | 0 => [[]]
  | k+1 => (masks n).flatMap (fun x => (productMasks n k).map (x :: ·))

theorem flatMap_uniform_length {α β : Type} (xs : List α) (f : α → List β)
    (m : Nat) (h : ∀ x ∈ xs, (f x).length = m) :
    (xs.flatMap f).length = xs.length*m := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht := ih (fun y hy => h y (by simp [hy]))
    simp [List.flatMap_cons, hx, ht, Nat.add_mul, Nat.add_comm]

theorem product_masks_card (n k : Nat) : (productMasks n k).length = 2^(n*k) := by
  induction k with
  | zero => simp [productMasks]
  | succ k ih =>
    simp only [productMasks]
    rw [flatMap_uniform_length _ _ ((productMasks n k).length)]
    · rw [masks_card, ih, Nat.mul_succ, Nat.pow_add, Nat.mul_comm]
    · intro x hx
      simp

#print axioms complement_sum
#print axioms omitted_block
#print axioms psum_append
#print axioms masks_card
#print axioms masks_complete
#print axioms product_masks_card
