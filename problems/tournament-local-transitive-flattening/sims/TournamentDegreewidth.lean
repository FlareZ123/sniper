import Std

/- Arithmetic cores of the sharp degreewidth proof and the cyclic-block formula.
   These do not formalize the full tournament theory or compactness argument. -/

theorem strict_path_zero (p z : Nat) (h : p + 2 ≤ z)
    (avoid : p = 0 ∨ z ≤ 2) : p = 0 := by omega

theorem tied_path_small (p z : Nat) (h : z = p + 1)
    (avoid : p = 0 ∨ z ≤ 2) : p ≤ 1 := by omega

theorem sharp_three_arithmetic (m earlier later a b si so : Nat)
    (hm : 1 ≤ m ∧ m ≤ 7) (hs : earlier + later + 1 = m)
    (ha : 2*a ≤ earlier) (hb : 2*b ≤ later)
    (hi : si ≤ 1) (ho : so ≤ 1)
    (hBoth : m ≥ 4 → si + so ≤ 1)
    (hSeven : m = 7 → si + so = 0) :
    a + b + si + so ≤ 3 := by omega

-- The first small-block occurrence must lie after a medium-block prefix;
-- a later medium-block occurrence forces the large-block prefix at most D.
theorem cyclic_block_lower (b c D j k : Nat)
    (hC : b ≤ j + D) (hA : j + c ≤ k + D) (hB : k ≤ D) :
    b + c ≤ 3*D := by omega

theorem cyclic_block_upper (a b c D : Nat) (ha : a ≤ D)
    (hb : D < b) (hc : D < c) (hs : b+c ≤ 3*D) :
    let j := b-D
    let k := b+c-2*D
    j ≤ b ∧ k ≤ c ∧ k ≤ D ∧ b-j ≤ D ∧ j+c-k ≤ D ∧ a ≤ D := by
  dsimp
  omega

def paley (x y : Fin 7) : Bool :=
  let r := (y.val + 7 - x.val) % 7
  r == 1 || r == 2 || r == 4

def tstarWitness (x a b c d : Fin 7) : Prop :=
  x ≠ a ∧ x ≠ b ∧ x ≠ c ∧ x ≠ d ∧ a ≠ b ∧ a ≠ c ∧ a ≠ d ∧
  b ≠ c ∧ b ≠ d ∧ c ≠ d ∧
  paley x a = true ∧ paley x b = true ∧ paley a c = true ∧
  paley a d = true ∧ paley b c = true ∧ paley b d = true ∧
  paley c x = true ∧ paley d x = true

theorem paley_tournament : ∀ x y : Fin 7, x ≠ y → paley x y = !paley y x := by decide

theorem paley_regular : ∀ x : Fin 7,
    ((List.finRange 7).filter (paley x)).length = 3 := by decide

theorem paley_avoids_tstar : ∀ x a b c d : Fin 7,
    ¬ tstarWitness x a b c d := by unfold tstarWitness; decide

#print axioms strict_path_zero
#print axioms tied_path_small
#print axioms sharp_three_arithmetic
#print axioms cyclic_block_lower
#print axioms cyclic_block_upper
#print axioms paley_tournament
#print axioms paley_regular
#print axioms paley_avoids_tstar
