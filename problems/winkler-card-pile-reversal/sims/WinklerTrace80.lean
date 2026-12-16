import Lean

namespace WinklerTrace80

def Touch (i s : Nat) : Prop := s = i ∨ s = i+1
instance (i s : Nat) : Decidable (Touch i s) := inferInstanceAs (Decidable (s = i ∨ s = i+1))

def swapAt {α : Type} (i : Nat) (p : Nat → α) : Nat → α :=
  fun s => if s = i then p (i+1) else if s = i+1 then p i else p s

theorem disjoint_commute {α : Type} (p : Nat → α) (i j : Nat)
    (h : i+1 < j ∨ j+1 < i) :
    swapAt i (swapAt j p) = swapAt j (swapAt i p) := by
  funext s
  unfold swapAt
  by_cases hi : s = i
  · subst s
    have h1 : i ≠ j := by omega
    have h2 : i ≠ j+1 := by omega
    have h3 : i+1 ≠ j := by omega
    have h4 : i+1 ≠ j+1 := by omega
    simp [h1,h2,h3,h4]
  · by_cases hi' : s = i+1
    · subst s
      have h1 : i ≠ j := by omega
      have h2 : i ≠ j+1 := by omega
      have h3 : i+1 ≠ j := by omega
      have h4 : i+1 ≠ j+1 := by omega
      simp [hi,h1,h2,h3,h4]
    · by_cases hj : s = j
      · subst s
        have h1 : j+1 ≠ i := by omega
        have h2 : j+1 ≠ i+1 := by omega
        simp [hi,hi',h1,h2]
      · by_cases hj' : s = j+1
        · subst s
          have h1 : j ≠ i := by omega
          have h2 : j ≠ i+1 := by omega
          simp [hi,hi',hj,h1,h2]
        · simp [hi,hi',hj,hj']

theorem touch_other_right {i s : Nat} (h : Touch i (s+1))
    (hn : ¬ Touch i s) : i = s+1 := by
  unfold Touch at *
  omega

theorem touch_other_left {i s : Nat} (h : Touch i s)
    (hn : ¬ Touch i (s+1)) : i+1 = s := by
  unfold Touch at *
  omega

def FirstAt (slot boundary : Nat) : List Nat → Nat → Prop
  | [], _ => False
  | a :: _, 0 => a = boundary ∧ Touch a slot
  | a :: as, k+1 => ¬ Touch a slot ∧ FirstAt slot boundary as k

theorem pending_collision (s : Nat) (xs : List Nat) (u v : Nat)
    (hu : FirstAt s s xs u) (hv : FirstAt (s+1) s xs v) : u = v := by
  induction xs generalizing u v with
  | nil => cases u <;> simp [FirstAt] at hu
  | cons a xs ih =>
    cases u with
    | zero =>
      cases v with
      | zero => rfl
      | succ v =>
        simp [FirstAt] at hu hv
        rcases hu with ⟨rfl, _⟩
        exact False.elim (hv.1 (Or.inr rfl))
    | succ u =>
      cases v with
      | zero =>
        simp [FirstAt] at hu hv
        rcases hv with ⟨rfl, _⟩
        exact False.elim (hu.1 (Or.inl rfl))
      | succ v =>
        simp [FirstAt] at hu hv
        exact congrArg Nat.succ (ih u v hu.2 hv.2)

theorem defect_identity (E C M U D : Int)
    (h : 2*C-M = E-C-U+D) : 3*C-E = M-U+D := by omega

theorem defect_lower (E C M U D : Int)
    (h : 2*C-M = E-C-U+D) (hm : 0 ≤ M) (hu : 0 ≤ U) (hd : 0 ≤ D) :
    -(M+U+D) ≤ 3*C-E ∧ 3*C-E ≤ M+U+D := by omega

theorem defect_parity (E C M U D : Int)
    (h : 2*C-M = E-C-U+D) : (M+U+D)-(3*C-E) = 2*U := by omega

theorem tight_count (E M : Nat) (h : E = 3*M) : M = E/3 := by omega

#print axioms disjoint_commute
#print axioms touch_other_right
#print axioms touch_other_left
#print axioms pending_collision
#print axioms defect_identity
#print axioms defect_lower
#print axioms defect_parity
#print axioms tight_count
end WinklerTrace80
