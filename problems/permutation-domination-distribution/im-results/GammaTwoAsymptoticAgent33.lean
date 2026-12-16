import Std

namespace GammaTwoAsymptotic

inductive Mode where
  | BT | TT
  deriving DecidableEq, Repr

open Mode

def sh (k x : Nat) : Nat := if k ≤ x then x + 1 else x

structure State where
  j : Nat
  m : Mode
  b : Nat
  t : Nat
  p : Nat -- position of original bottom label
  q : Nat -- position of original top label
  deriving Repr

def Invariant (s : State) : Prop :=
  1 ≤ s.p ∧ s.p < s.q ∧ s.q ≤ s.j ∧
  s.b ≤ s.p ∧ (s.t = 0 ∨ s.q ≤ s.t ∧ s.t ≤ s.j) ∧
  (s.m = BT → 0 < s.b) ∧ (s.m = TT → 2 ≤ s.p)

def nextMode (m : Mode) (k : Nat) : Mode :=
  if k = 1 then (if m = BT then TT else BT) else m

def nextB (m : Mode) (k b : Nat) : Nat :=
  if m = BT then sh k b
  else if k ≤ b then sh k b
  else if k = 1 ∨ k = 2 then k else 0

def nextT (m : Mode) (j k t : Nat) : Nat :=
  if m = BT then
    if k = 1 then sh k t
    else if k = j + 1 then (if t = 0 then k else sh k t)
    else if 0 < t ∧ t < k then t else 0
  else if k = 1 then 0 else sh k t

def step (s : State) (k : Nat) : State :=
  ⟨s.j + 1, nextMode s.m k, nextB s.m k s.b,
    nextT s.m s.j k s.t, sh k s.p, sh k s.q⟩

-- Monotonicity and strict-order preservation by rank insertion.
theorem sh_mono {k x y : Nat} (h : x ≤ y) : sh k x ≤ sh k y := by
  unfold sh
  split <;> split <;> omega

theorem sh_strict {k x y : Nat} (h : x < y) : sh k x < sh k y := by
  unfold sh
  split <;> split <;> omega

theorem sh_bounds {k x j : Nat} (h : x ≤ j) : sh k x ≤ j + 1 := by
  unfold sh
  split <;> omega

theorem sh_ge {k x : Nat} : x ≤ sh k x := by
  unfold sh
  split <;> omega

theorem sh_zero {k : Nat} (hk : 1 ≤ k) : sh k 0 = 0 := by
  unfold sh
  split <;> omega

theorem sh_t_invariant {k q t j : Nat} (hk : 1 ≤ k)
    (ht : t = 0 ∨ q ≤ t ∧ t ≤ j) :
    sh k t = 0 ∨ sh k q ≤ sh k t ∧ sh k t ≤ j + 1 := by
  rcases ht with h | ⟨h₁,h₂⟩
  · subst t
    exact Or.inl (sh_zero hk)
  · exact Or.inr ⟨sh_mono h₁, sh_bounds h₂⟩

theorem step_preserves (s : State) (k : Nat) (hs : Invariant s)
    (hk : 1 ≤ k) (hkj : k ≤ s.j + 1) : Invariant (step s k) := by
  rcases s with ⟨j,m,b,t,p,q⟩
  simp only [Invariant] at hs
  rcases hs with ⟨hp,hpq,hq,hb,ht,hBT,hTT⟩
  simp only [step, Invariant]
  refine ⟨by have := @sh_ge k p; omega, sh_strict hpq, sh_bounds hq, ?_, ?_, ?_, ?_⟩
  · cases m with
    | BT => simp [nextB]; exact sh_mono hb
    | TT =>
      have hp2 := hTT rfl
      simp only [nextB, reduceCtorEq, ↓reduceIte]
      split
      · exact sh_mono hb
      · split
        · have := @sh_ge k p; omega
        · omega
  · cases m with
    | BT =>
      simp only [nextT, ↓reduceIte]
      split
      · exact sh_t_invariant hk ht
      · split
        · split
          · have := sh_bounds (k := k) hq
            exact Or.inr ⟨by omega, by omega⟩
          · exact sh_t_invariant hk ht
        · split
          · rcases ht with h | ⟨h₁,h₂⟩
            · omega
            · right
              unfold sh
              split <;> omega
          · exact Or.inl rfl
    | TT =>
      simp only [nextT, reduceCtorEq, ↓reduceIte]
      split
      · exact Or.inl rfl
      · exact sh_t_invariant hk ht
  · intro hm
    cases m with
    | BT =>
      simp only [nextB, ↓reduceIte]
      have := hBT rfl
      have := @sh_ge k b
      omega
    | TT =>
      have h1 : k = 1 := by
        simp [nextMode] at hm
        exact hm
      subst k
      simp only [nextB, reduceCtorEq, ↓reduceIte]
      split
      · have := @sh_ge 1 b; omega
      · simp
  · intro hm
    cases m with
    | BT =>
      have h1 : k = 1 := by simpa [nextMode] using hm
      subst k
      unfold sh
      simp [hp]
    | TT =>
      have := hTT rfl
      have := @sh_ge k p
      omega

def init : State := ⟨2,BT,1,2,1,2⟩

theorem init_invariant : Invariant init := by simp [Invariant, init]

-- A positive bottom marker cannot be later than the penultimate rank;
-- a positive top marker cannot be earlier than rank two.
theorem marker_end_bounds (s : State) (hs : Invariant s) :
    s.b < s.j ∧ (0 < s.t → 2 ≤ s.t) := by
  rcases hs with ⟨hp,hpq,hq,hb,ht,_,_⟩
  constructor
  · omega
  · intro h
    rcases ht with h0 | ⟨h₁,h₂⟩ <;> omega

-- Deficiency c = j-b remains constant throughout a positive TT stay.
theorem tt_positive_deficiency {j k b : Nat} (hk : 2 ≤ k) (hkb : k ≤ b)
    (hb : b ≤ j) : j + 1 - nextB TT k b = j - b := by
  simp [nextB, sh, hkb]

-- The permissible interior slots in a positive TT episode are exactly
-- 2,...,b (there are b-1 of them); no additional branch preserves positivity.
theorem tt_positive_slots {k b : Nat} (hk : 2 ≤ k) (hb : 2 ≤ b) :
    (0 < nextB TT k b) ↔ k ≤ b := by
  simp only [nextB, reduceCtorEq, ↓reduceIte]
  split
  · unfold sh
    split <;> omega
  · split <;> omega

-- Given the geometric no-cover boundary exclusions, every new gap >= 3.
theorem birth_gap_lower {j b t : Nat} (hb : b + 2 ≤ j) (ht : 4 ≤ t) :
    3 ≤ j + 1 - b ∧ 3 ≤ t - 1 := by omega

#print axioms sh_mono
#print axioms sh_strict
#print axioms step_preserves
#print axioms init_invariant
#print axioms marker_end_bounds
#print axioms tt_positive_deficiency
#print axioms tt_positive_slots
#print axioms birth_gap_lower

end GammaTwoAsymptotic
