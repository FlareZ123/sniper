import Std

def mod2 (n : Nat) : Nat := n % 2

def coeffTuple2 (r s t u : Nat) : Nat × Nat × Nat × Nat :=
  (mod2 (r+s+t+u),
   mod2 (r*s+r*t+r*u+s*t+s*u+t*u),
   mod2 (r*s*t+r*s*u+r*t*u+s*t*u),
   mod2 (r*s*t*u))

def splitTuple2 (e1 e2 e3 e4 : Nat) : Bool :=
  (List.range 2).any fun r =>
  (List.range 2).any fun s =>
  (List.range 2).any fun t =>
  (List.range 2).any fun u =>
    decide (coeffTuple2 r s t u = (mod2 e1, mod2 e2, mod2 e3, mod2 e4))

def allowedOddPattern (k ell m q : Nat) : Bool :=
  decide (
    (q % 2 = 1 ∧ m % 2 = 0 ∧ ell % 2 = 1 ∧ k % 2 = 0) ∨
    (q % 2 = 0 ∧ m % 2 = 0 ∧ ell % 2 = 1 ∧ k % 2 = 0) ∨
    (q % 2 = 1 ∧ m % 2 = 1 ∧ ell % 2 = 1 ∧ k % 2 = 0) ∨
    (q % 2 = 0 ∧ m % 2 = 1 ∧ ell % 2 = 0 ∧ k % 2 = 0) ∨
    (q % 2 = 1 ∧ m % 2 = 0 ∧ ell % 2 = 1 ∧ k % 2 = 1))

/-- The rescaled quartic's coefficient vector has exactly five possible
    parity patterns if it splits into four linear factors over F_2. -/
theorem odd_four_block_rescaled_mod2_filter :
  ∀ k ell m q : Fin 2,
    splitTuple2 (q.val+1) m.val (ell.val+1) k.val = true →
      allowedOddPattern k.val ell.val m.val q.val = true := by
  decide

#print axioms odd_four_block_rescaled_mod2_filter
