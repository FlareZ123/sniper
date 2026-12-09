import Std

namespace NaplesRobust12

abbrev Bits (n : Nat) := Fin n → Bool

def setBit {n : Nat} (x : Bits n) (i : Fin n) (b : Bool) : Bits n :=
  fun j => if j = i then b else x j

def EssentialAt {n : Nat} (f : Bits n → Bool) (i : Fin n) (x : Bits n) : Prop :=
  f (setBit x i false) ≠ f (setBit x i true)

def Robust {n : Nat} (f : Bits n → Bool) : Prop :=
  ∀ i j : Fin n, i ≠ j → ∀ b : Bool, ∃ x : Bits n, x j = b ∧ EssentialAt f i x

theorem setBit_other {n : Nat} (x : Bits n) (i j : Fin n) (b : Bool)
    (h : j ≠ i) : setBit x i b j = x j := by simp [setBit, h]

theorem setBit_self {n : Nat} (x : Bits n) (i : Fin n) (b : Bool) :
    setBit x i b i = b := by simp [setBit]

-- If i is essential on both j-cofactors, each j-bit occurs in an
-- assignment where varying i is a genuine distinction.
theorem genuine_projects {n : Nat} {f : Bits n → Bool} (hr : Robust f)
    (i j : Fin n) (h : i ≠ j) (b : Bool) :
    ∃ x : Bits n, x j = b ∧ EssentialAt f i x := hr i j h b

-- The winning assignments project onto both values of every bit.
theorem successful_projects {n : Nat} {f : Bits n → Bool} (hr : Robust f)
    (i j : Fin n) (h : i ≠ j) (b : Bool) : ∃ x : Bits n, x j = b ∧ f x = true := by
  obtain ⟨x, hx, he⟩ := hr i j h b
  unfold EssentialAt at he
  have hj : j ≠ i := Ne.symm h
  cases h0 : f (setBit x i false)
  · cases h1 : f (setBit x i true)
    · exact False.elim (he (h0.trans h1.symm))
    · exact ⟨setBit x i true, by rw [setBit_other x i j true hj, hx], h1⟩
  · exact ⟨setBit x i false, by rw [setBit_other x i j false hj, hx], h0⟩

-- A collapse propagated along all variables other than a fixed
-- pair contradicts robust essentiality of the changed variable.
theorem no_pair_local_collapse {n : Nat} {f : Bits n → Bool} (hr : Robust f)
    (i j : Fin n) (h : i ≠ j) (b : Bool) :
    ¬ (∀ x : Bits n, x j = b → f (setBit x i false) = f (setBit x i true)) := by
  intro hc
  obtain ⟨x, hx, he⟩ := hr i j h b
  exact he (hc x hx)

-- The rightmost-block survival predicate cannot kill any setting.
theorem survival_projects {n : Nat} {f : Bits n → Bool} (hr : Robust f)
    (i j : Fin n) (h : i ≠ j) (s : Bool → Bool)
    (hs : ∀ x : Bits n, f x = true → s (x j) = true) : ∀ b, s b = true := by
  intro b
  obtain ⟨x,hx,hf⟩ := successful_projects hr i j h b
  rw [← hx]
  exact hs x hf

-- The weighted threshold 2*d+a+b+c >= 3 is majority-minor-free
-- but robust.
def four (a b c d : Bool) : Bool :=
  (a && b && c) || (d && (a || b || c))

def maj (a b c : Bool) : Bool := (a && b) || (a && c) || (b && c)

def f4 (x : Bits 4) : Bool := four (x 0) (x 1) (x 2) (x 3)

def bits4 (k : Nat) : Bits 4 := fun i => k.testBit i.val

theorem f4_robust : Robust f4 := by
  intro i j h b
  have hi : i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 := by omega
  have hj : j = 0 ∨ j = 1 ∨ j = 2 ∨ j = 3 := by omega
  rcases hi with rfl | rfl | rfl | rfl <;>
    rcases hj with rfl | rfl | rfl | rfl <;> try contradiction
  all_goals cases b
  · exact ⟨bits4 8, by decide, by unfold EssentialAt; decide⟩
  · exact ⟨bits4 6, by decide, by unfold EssentialAt; decide⟩
  · exact ⟨bits4 8, by decide, by unfold EssentialAt; decide⟩
  · exact ⟨bits4 6, by decide, by unfold EssentialAt; decide⟩
  · exact ⟨bits4 6, by decide, by unfold EssentialAt; decide⟩
  · exact ⟨bits4 8, by decide, by unfold EssentialAt; decide⟩
  · exact ⟨bits4 8, by decide, by unfold EssentialAt; decide⟩
  · exact ⟨bits4 5, by decide, by unfold EssentialAt; decide⟩
  · exact ⟨bits4 8, by decide, by unfold EssentialAt; decide⟩
  · exact ⟨bits4 5, by decide, by unfold EssentialAt; decide⟩
  · exact ⟨bits4 5, by decide, by unfold EssentialAt; decide⟩
  · exact ⟨bits4 8, by decide, by unfold EssentialAt; decide⟩
  · exact ⟨bits4 8, by decide, by unfold EssentialAt; decide⟩
  · exact ⟨bits4 3, by decide, by unfold EssentialAt; decide⟩
  · exact ⟨bits4 8, by decide, by unfold EssentialAt; decide⟩
  · exact ⟨bits4 3, by decide, by unfold EssentialAt; decide⟩
  · exact ⟨bits4 3, by decide, by unfold EssentialAt; decide⟩
  · exact ⟨bits4 8, by decide, by unfold EssentialAt; decide⟩
  · exact ⟨bits4 2, by decide, by unfold EssentialAt; decide⟩
  · exact ⟨bits4 1, by decide, by unfold EssentialAt; decide⟩
  · exact ⟨bits4 1, by decide, by unfold EssentialAt; decide⟩
  · exact ⟨bits4 2, by decide, by unfold EssentialAt; decide⟩
  · exact ⟨bits4 1, by decide, by unfold EssentialAt; decide⟩
  · exact ⟨bits4 4, by decide, by unfold EssentialAt; decide⟩

#print axioms setBit_other
#print axioms setBit_self
#print axioms genuine_projects
#print axioms successful_projects
#print axioms no_pair_local_collapse
#print axioms survival_projects
#print axioms f4_robust
end NaplesRobust12
